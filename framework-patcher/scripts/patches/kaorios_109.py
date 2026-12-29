#!/usr/bin/env python3
"""Kaorios Toolbox 1.0.9 (Legacy) framework.jar patcher for MIUI / HyperOS Android 12-17+.

Applies the 4 core Kaorios Toolbox 1.0.9 framework hooks + utility class injection:
  1. Inject com/android/internal/util/kaorios/*.smali into the highest smali_classesN directory.
  2. ApplicationPackageManager.hasSystemFeature(String, int)Z -> KaoriFeatureOverrides.getOverride
     (relocates ApplicationPackageManager*.smali to highest smali_classesN to avoid DEX 65535 overflow).
  3. Instrumentation.newApplication (both overloads) -> KaoriPropsUtils.KaoriProps(Context).
  4. KeyStore2.getKeyEntry -> KaoriKeyboxHooks.KaoriGetKeyEntry(KeyEntryResponse).
  5. AndroidKeyStoreSpi.engineGetCertificateChain -> KaoriPropsUtils.KaoriGetCertificateChain()
     + KaoriKeyboxHooks.KaoriGetCertificateChain(Certificate[]).
"""

from __future__ import annotations

import argparse
import re
import shutil
import sys
from pathlib import Path

from smali_utils import find_smali_file


def _highest_smali_dir(decompile_dir: Path) -> Path:
    best_num = 0
    best_dir = decompile_dir / "smali"
    for entry in decompile_dir.iterdir():
        if entry.is_dir() and entry.name.startswith("smali_classes"):
            suffix = entry.name[len("smali_classes"):]
            if suffix.isdigit() and int(suffix) > best_num:
                best_num = int(suffix)
                best_dir = entry
    return best_dir


def inject_utility_classes(decompile_dir: Path, utils_src: Path) -> int:
    if not utils_src.is_dir():
        raise FileNotFoundError(f"Kaorios 1.0.9 utility classes not found at: {utils_src}")

    target_root = _highest_smali_dir(decompile_dir)
    target_dir = target_root / "com" / "android" / "internal" / "util" / "kaorios"
    target_dir.mkdir(parents=True, exist_ok=True)

    copied = 0
    for src_file in sorted(utils_src.rglob("*.smali")):
        rel = src_file.relative_to(utils_src)
        dst_file = target_dir / rel
        dst_file.parent.mkdir(parents=True, exist_ok=True)
        shutil.copy2(src_file, dst_file)
        copied += 1

    print(f"[INFO] [Kaorios 1.0.9] Injected {copied} utility classes into {target_root.name}/com/android/internal/util/kaorios/")
    return copied


def patch_application_package_manager(decompile_dir: Path) -> int:
    target = find_smali_file(decompile_dir, "android/app/ApplicationPackageManager.smali")
    if not target:
        print("[WARN] [Kaorios 1.0.9] ApplicationPackageManager.smali not found")
        return 0

    # Relocate ApplicationPackageManager*.smali to highest smali_classesN to prevent DEX overflow
    last_root = _highest_smali_dir(decompile_dir)
    new_dir = last_root / "android" / "app"
    if target.parent.resolve() != new_dir.resolve():
        new_dir.mkdir(parents=True, exist_ok=True)
        src_dir = target.parent
        moved = 0
        for f in sorted(src_dir.glob("ApplicationPackageManager*.smali")):
            shutil.move(str(f), str(new_dir / f.name))
            moved += 1
        target = new_dir / "ApplicationPackageManager.smali"
        print(f"[INFO] [Kaorios 1.0.9] Relocated {moved} ApplicationPackageManager*.smali file(s) to {last_root.name}")

    text = target.read_text(encoding="utf-8", errors="ignore")
    if "KaoriFeatureOverrides;->getOverride" in text:
        return 0

    lines = text.splitlines()
    method_start = None
    for idx, line in enumerate(lines):
        st = line.strip()
        if st.startswith(".method ") and "hasSystemFeature(Ljava/lang/String;I)Z" in st:
            method_start = idx
            break

    if method_start is None:
        print("[WARN] [Kaorios 1.0.9] hasSystemFeature(String, int)Z not found")
        return 0

    reg_idx = None
    is_registers = False
    reg_count = 0
    for idx in range(method_start + 1, min(method_start + 15, len(lines))):
        m = re.match(r"^\s*\.(locals|registers)\s+(\d+)\s*$", lines[idx])
        if m:
            reg_idx = idx
            is_registers = m.group(1) == "registers"
            reg_count = int(m.group(2))
            break
        if lines[idx].strip().startswith(".end method"):
            break

    if reg_idx is None:
        return 0

    # Ensure at least 2 local registers (v0, v1) are available (instance method has 3 params: p0..p2)
    if is_registers and reg_count < 5:
        lines[reg_idx] = "    .registers 5"
    elif not is_registers and reg_count < 2:
        lines[reg_idx] = "    .locals 2"

    # Insert after any .param / .annotation preamble
    insert_at = reg_idx + 1
    in_ann = False
    while insert_at < len(lines):
        cur = lines[insert_at].strip()
        if cur.startswith(".annotation "):
            in_ann = True
        elif in_ann:
            if cur.startswith(".end annotation"):
                in_ann = False
        elif cur.startswith(".param ") or cur.startswith(".end param") or cur.startswith(".prologue") or cur == "":
            pass
        else:
            break
        insert_at += 1

    kaorios_block = [
        "    invoke-static {}, Landroid/app/ActivityThread;->currentPackageName()Ljava/lang/String;",
        "    move-result-object v0",
        "    :try_start_kaori_override",
        "    iget-object v1, p0, Landroid/app/ApplicationPackageManager;->mContext:Landroid/app/ContextImpl;",
        "    invoke-static {v1, p1, v0}, Lcom/android/internal/util/kaorios/KaoriFeatureOverrides;->getOverride(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Boolean;",
        "    move-result-object v0",
        "    :try_end_kaori_override",
        "    .catchall {:try_start_kaori_override .. :try_end_kaori_override} :catchall_kaori_override",
        "    goto :goto_kaori_override",
        "    :catchall_kaori_override",
        "    const/4 v0, 0x0",
        "    :goto_kaori_override",
        "    if-eqz v0, :cond_kaori_override",
        "    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z",
        "    move-result v0",
        "    return v0",
        "    :cond_kaori_override",
    ]
    for offset, blk_line in enumerate(kaorios_block):
        lines.insert(insert_at + offset, blk_line)

    target.write_text("\n".join(lines) + "\n", encoding="utf-8")
    print("[INFO] [Kaorios 1.0.9] ✓ Patched ApplicationPackageManager.hasSystemFeature")
    return 1


def patch_instrumentation(decompile_dir: Path) -> int:
    target = find_smali_file(decompile_dir, "android/app/Instrumentation.smali")
    if not target:
        print("[WARN] [Kaorios 1.0.9] Instrumentation.smali not found")
        return 0

    lines = target.read_text(encoding="utf-8", errors="ignore").splitlines()
    changed = 0
    in_method = False
    ctx_param: str | None = None
    method_already_patched = False
    i = 0

    while i < len(lines):
        st = lines[i].strip()
        if st.startswith(".method ") and "newApplication(" in st:
            if "Ljava/lang/Class;Landroid/content/Context;)" in st:
                in_method = True
                ctx_param = "p1"
                method_already_patched = False
            elif "Ljava/lang/ClassLoader;Ljava/lang/String;Landroid/content/Context;)" in st:
                in_method = True
                ctx_param = "p3"
                method_already_patched = False
        elif in_method:
            if "KaoriPropsUtils;->KaoriProps" in st:
                method_already_patched = True
            elif st.startswith("return-object ") and not method_already_patched and ctx_param:
                indent = re.match(r"^\s*", lines[i]).group(0)
                lines.insert(i, f"{indent}invoke-static {{{ctx_param}}}, Lcom/android/internal/util/kaorios/KaoriPropsUtils;->KaoriProps(Landroid/content/Context;)V")
                changed += 1
                method_already_patched = True
                i += 1
            elif st.startswith(".end method"):
                in_method = False
                ctx_param = None
        i += 1

    if changed:
        target.write_text("\n".join(lines) + "\n", encoding="utf-8")
        print(f"[INFO] [Kaorios 1.0.9] ✓ Patched Instrumentation.newApplication ({changed} overload(s))")
    return changed


def patch_keystore2(decompile_dir: Path) -> int:
    target = find_smali_file(decompile_dir, "android/security/KeyStore2.smali")
    if not target:
        print("[WARN] [Kaorios 1.0.9] KeyStore2.smali not found")
        return 0

    lines = target.read_text(encoding="utf-8", errors="ignore").splitlines()
    changed = 0
    in_method = False
    method_already_patched = False
    i = 0

    while i < len(lines):
        st = lines[i].strip()
        if st.startswith(".method ") and "getKeyEntry(" in st and "KeyDescriptor" in st and "lambda" not in st:
            in_method = True
            method_already_patched = False
        elif in_method:
            if "KaoriKeyboxHooks;->KaoriGetKeyEntry" in st:
                method_already_patched = True
            else:
                m_ret = re.match(r"^(\s*)return-object\s+([vp]\d+)\s*$", lines[i])
                if m_ret and not method_already_patched:
                    indent, reg = m_ret.group(1), m_ret.group(2)
                    patch_lines = [
                        f"{indent}invoke-static {{{reg}}}, Lcom/android/internal/util/kaorios/KaoriKeyboxHooks;->KaoriGetKeyEntry(Landroid/system/keystore2/KeyEntryResponse;)Landroid/system/keystore2/KeyEntryResponse;",
                        f"{indent}move-result-object {reg}",
                    ]
                    for offset, pl in enumerate(patch_lines):
                        lines.insert(i + offset, pl)
                    changed += 1
                    method_already_patched = True
                    i += len(patch_lines)
            if st.startswith(".end method"):
                in_method = False
        i += 1

    if changed:
        target.write_text("\n".join(lines) + "\n", encoding="utf-8")
        print("[INFO] [Kaorios 1.0.9] ✓ Patched KeyStore2.getKeyEntry")
    return changed


def patch_android_keystore_spi(decompile_dir: Path) -> int:
    target = find_smali_file(decompile_dir, "android/security/keystore2/AndroidKeyStoreSpi.smali")
    if not target:
        print("[WARN] [Kaorios 1.0.9] AndroidKeyStoreSpi.smali not found")
        return 0

    lines = target.read_text(encoding="utf-8", errors="ignore").splitlines()
    changed = 0
    in_method = False
    i = 0

    while i < len(lines):
        st = lines[i].strip()
        if st.startswith(".method ") and "engineGetCertificateChain(" in st:
            in_method = True
            # Check ahead if both hooks already exist in this method
            method_end = i + 1
            while method_end < len(lines) and not lines[method_end].strip().startswith(".end method"):
                method_end += 1
            method_body = "\n".join(lines[i:method_end])
            has_props_hook = "KaoriPropsUtils;->KaoriGetCertificateChain()V" in method_body
            has_keybox_hook = "KaoriKeyboxHooks;->KaoriGetCertificateChain" in method_body

            # Hook 1: KaoriPropsUtils.KaoriGetCertificateChain() after .locals/.registers
            if not has_props_hook:
                for j in range(i + 1, min(i + 15, method_end)):
                    if re.match(r"^\s*\.(locals|registers)\s+\d+\s*$", lines[j]):
                        insert_at = j + 1
                        while insert_at < method_end and (
                            lines[insert_at].strip().startswith(".param ")
                            or lines[insert_at].strip().startswith(".end param")
                            or lines[insert_at].strip().startswith(".prologue")
                            or lines[insert_at].strip() == ""
                        ):
                            insert_at += 1
                        indent = re.match(r"^\s*", lines[j]).group(0)
                        lines.insert(
                            insert_at,
                            f"{indent}invoke-static {{}}, Lcom/android/internal/util/kaorios/KaoriPropsUtils;->KaoriGetCertificateChain()V",
                        )
                        changed += 1
                        method_end += 1
                        break

            # Hook 2: KaoriKeyboxHooks.KaoriGetCertificateChain([Certificate;)[Certificate;
            # Register-agnostic match for: const/4 <idx>, 0x0 ... aput-object <leaf>, <arr>, <idx>
            if not has_keybox_hook:
                j = i + 1
                while j < method_end:
                    m_zero = re.match(r"^\s*const/4\s+([vp]\d+),\s*0x0\s*$", lines[j])
                    if m_zero:
                        idx_reg = m_zero.group(1)
                        for k in range(j + 1, min(j + 12, method_end)):
                            m_aput = re.match(
                                rf"^(\s*)aput-object\s+[vp]\d+,\s*([vp]\d+),\s*{re.escape(idx_reg)}\s*$",
                                lines[k],
                            )
                            if m_aput:
                                indent, arr_reg = m_aput.group(1), m_aput.group(2)
                                patch_lines = [
                                    f"{indent}invoke-static {{{arr_reg}}}, Lcom/android/internal/util/kaorios/KaoriKeyboxHooks;->KaoriGetCertificateChain([Ljava/security/cert/Certificate;)[Ljava/security/cert/Certificate;",
                                    f"{indent}move-result-object {arr_reg}",
                                ]
                                for offset, pl in enumerate(patch_lines):
                                    lines.insert(k + 1 + offset, pl)
                                changed += 1
                                method_end += len(patch_lines)
                                j = method_end  # done in this method
                                break
                    j += 1

            i = method_end
            in_method = False
        i += 1

    if changed:
        target.write_text("\n".join(lines) + "\n", encoding="utf-8")
        print(f"[INFO] [Kaorios 1.0.9] ✓ Patched AndroidKeyStoreSpi.engineGetCertificateChain ({changed} hook(s))")
    return changed


def patch_framework(decompile_dir: Path, utils_src: Path) -> int:
    print("[INFO] =========================================")
    print("[INFO] Applying Kaorios Toolbox 1.0.9 (Legacy) Patches")
    print("[INFO] =========================================")

    inject_utility_classes(decompile_dir, utils_src)
    total = 0
    total += patch_application_package_manager(decompile_dir)
    total += patch_instrumentation(decompile_dir)
    total += patch_keystore2(decompile_dir)
    total += patch_android_keystore_spi(decompile_dir)
    print(f"[INFO] [Kaorios 1.0.9] Complete ({total} hook edit(s))")
    return total


def main() -> int:
    parser = argparse.ArgumentParser(description="Kaorios Toolbox 1.0.9 (Legacy) framework.jar patcher")
    parser.add_argument("--dir", required=True, type=Path, help="Decompiled framework.jar directory")
    parser.add_argument(
        "--utils-dir",
        type=Path,
        default=Path(__file__).resolve().parent.parent.parent / "kaorios_toolbox" / "utils" / "kaorios",
        help="Path to kaorios_toolbox/utils/kaorios smali directory",
    )
    args = parser.parse_args()

    if not args.dir.is_dir():
        print(f"[ERROR] Decompile directory not found: {args.dir}", file=sys.stderr)
        return 1

    patch_framework(args.dir, args.utils_dir)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
