#!/usr/bin/env python3
"""Kaorios Toolbox 2.0.6.2 framework.jar & services.jar patcher (MIUI / HyperOS A12-A17+).

Based on the PenguinOS KouseiPatcher hook set, hardened to be register-agnostic,
idempotent, and ABI-verified against the official v2.0.6.2 classes.dex payload:
  framework.jar:
    1. Inject disassembled v2.0.6.2 payload (android/security/kaorios/* and
       com/kousei/framework/*) into a fresh smali_classes<N+1> directory.
    2. Relocate hooked classes (ApplicationPackageManager*, Instrumentation*,
       AndroidKeyStoreSpi*, AndroidKeyStoreKeyPairGeneratorSpi*) into that new
       smali_classes<N+1> directory to avoid 65,535-method DEX ceiling overflows.
    3. Instrumentation.newApplication (both overloads)
       -> KaoriosHook.initContext(Context)V
    4. ApplicationPackageManager.hasSystemFeature(String, int)Z
       -> KaoriosHook.hasSystemFeature(String, int)Boolean
    5. AndroidKeyStoreKeyPairGeneratorSpi.generateKeyPair()KeyPair
       -> KaoriosHook.initGenerateSoftwareKeyPair(Object)KeyPair
    6. AndroidKeyStoreSpi.engineGetCertificateChain(String)Certificate[]
       -> KaoriosHook.CertificateChainIfNeeded(Certificate[])Certificate[]
  services.jar:
    7. SystemServer.run()V -> KaoriosHook.initSystemServer()V before startOtherServices
"""

from __future__ import annotations

import argparse
import re
import shutil
import sys
from pathlib import Path

from smali_utils import find_smali_file

HOOK_OWNER = "Landroid/security/kaorios/KaoriosHook;"
HOOK_REL_PATH = "android/security/kaorios/KaoriosHook.smali"
GUARD_COMMENT = "# [kaorios-2062-patched]"

RELOCATE_TARGETS = (
    ("android/app/ApplicationPackageManager.smali", "ApplicationPackageManager*.smali"),
    ("android/app/Instrumentation.smali", "Instrumentation*.smali"),
    ("android/security/keystore2/AndroidKeyStoreSpi.smali", "AndroidKeyStoreSpi*.smali"),
    (
        "android/security/keystore2/AndroidKeyStoreKeyPairGeneratorSpi.smali",
        "AndroidKeyStoreKeyPairGeneratorSpi*.smali",
    ),
)

_METHOD_DECL_RE = re.compile(
    r"^\.method\s+(?P<flags>.*?)\s+(?P<signature>[^\s(]+\([^)]*\)\S+)\s*$"
)
_HOOK_CALL_RE = re.compile(
    r"\binvoke-static(?:/range)?\s+\{[^}]*\}\s*,\s*"
    + re.escape(HOOK_OWNER)
    + r"->([^\s(]+\([^)]*\)\S+)"
)


def _strip_code_line(line: str) -> str:
    return re.sub(r'"(?:\\.|[^"\\])*"|#.*', "", line).strip()


def _max_smali_index(decompile_dir: Path) -> int:
    best = 1
    for entry in decompile_dir.iterdir():
        if entry.is_dir() and entry.name.startswith("smali_classes"):
            suffix = entry.name[len("smali_classes") :]
            if suffix.isdigit() and int(suffix) > best:
                best = int(suffix)
    return best


def _next_smali_dir(decompile_dir: Path) -> Path:
    return decompile_dir / f"smali_classes{_max_smali_index(decompile_dir) + 1}"


def _find_payload_root(decompile_dir: Path) -> Path | None:
    existing = find_smali_file(decompile_dir, HOOK_REL_PATH)
    if not existing:
        return None
    # existing is <root>/android/security/kaorios/KaoriosHook.smali
    return existing.parents[3]


def _resolve_smali_source_root(payload_dir: Path) -> Path:
    """Accept either an apktool output dir (containing smali/) or a direct smali root."""
    if (payload_dir / HOOK_REL_PATH).is_file():
        return payload_dir
    for child in sorted(payload_dir.iterdir()):
        if child.is_dir() and (child / HOOK_REL_PATH).is_file():
            return child
    raise FileNotFoundError(f"Could not find {HOOK_REL_PATH} under {payload_dir}")


def _unique_label(base: str, method_body: str) -> str:
    if base not in method_body:
        return base
    idx = 1
    while f"{base}_{idx}" in method_body:
        idx += 1
    return f"{base}_{idx}"


def _find_method_span(lines: list[str], method_sig: str) -> tuple[int, int] | None:
    for i, line in enumerate(lines):
        st = line.strip()
        if st.startswith(".method ") and method_sig in st:
            for j in range(i + 1, len(lines)):
                if lines[j].strip().startswith(".end method"):
                    return i, j
    return None


def _parse_preamble(lines: list[str], start: int, end: int) -> tuple[int, bool, int, int] | None:
    """Return (reg_line_idx, is_registers, reg_count, insert_at) after method preamble."""
    reg_idx = None
    is_registers = False
    reg_count = 0
    for idx in range(start + 1, min(start + 15, end)):
        m = re.match(r"^\s*\.(locals|registers)\s+(\d+)\s*$", lines[idx])
        if m:
            reg_idx = idx
            is_registers = m.group(1) == "registers"
            reg_count = int(m.group(2))
            break
    if reg_idx is None:
        return None

    insert_at = reg_idx + 1
    in_ann = False
    while insert_at < end:
        cur = lines[insert_at].strip()
        if cur.startswith(".annotation "):
            in_ann = True
        elif in_ann:
            if cur.startswith(".end annotation"):
                in_ann = False
        elif (
            cur.startswith(".param ")
            or cur.startswith(".end param")
            or cur.startswith(".prologue")
            or cur == ""
        ):
            pass
        else:
            break
        insert_at += 1
    return reg_idx, is_registers, reg_count, insert_at


def _ensure_min_locals(
    lines: list[str],
    reg_idx: int,
    is_registers: bool,
    reg_count: int,
    param_regs: int,
    min_locals: int,
) -> int:
    """Ensure method has at least `min_locals` local registers; return resulting locals count."""
    locals_count = (reg_count - param_regs) if is_registers else reg_count
    if locals_count < min_locals:
        new_locals = min_locals
        indent = re.match(r"^\s*", lines[reg_idx]).group(0)
        if is_registers:
            lines[reg_idx] = f"{indent}.registers {new_locals + param_regs}"
        else:
            lines[reg_idx] = f"{indent}.locals {new_locals}"
        return new_locals
    return locals_count


def _format_invoke_static(regs: list[str], locals_count: int, target_ref: str) -> str:
    """Use invoke-static/range when any referenced parameter register exceeds v15."""
    max_v = 0
    for r in regs:
        if r.startswith("p"):
            idx = locals_count + int(r[1:])
        else:
            idx = int(r[1:])
        if idx > max_v:
            max_v = idx
    if max_v > 15:
        return f"invoke-static/range {{{regs[0]} .. {regs[-1]}}}, {target_ref}"
    return f"invoke-static {{{', '.join(regs)}}}, {target_ref}"


def _param_reg_for_method(lines: list[str], start: int, end: int, param_index: int) -> str:
    return f"p{param_index}"


def inject_payload(decompile_dir: Path, payload_dir: Path) -> tuple[Path, int]:
    """Inject Kaorios 2.0.6.2 payload smali into a fresh smali_classes<N+1> directory."""
    existing_root = _find_payload_root(decompile_dir)
    if existing_root is not None:
        return existing_root, 0

    src_root = _resolve_smali_source_root(payload_dir)
    target_root = _next_smali_dir(decompile_dir)
    target_root.mkdir(parents=True, exist_ok=True)

    copied = 0
    for src_file in sorted(src_root.rglob("*.smali")):
        rel = src_file.relative_to(src_root)
        dst_file = target_root / rel
        dst_file.parent.mkdir(parents=True, exist_ok=True)
        shutil.copy2(src_file, dst_file)
        copied += 1

    print(
        f"[INFO] [Kaorios 2.0.6.2] Injected {copied} payload smali file(s) into {target_root.name}/"
    )
    return target_root, copied


def relocate_hooked_classes(decompile_dir: Path, target_root: Path) -> int:
    """Relocate hooked framework classes into target_root to prevent DEX 65535 overflow."""
    moved = 0
    for rel_path, glob_pattern in RELOCATE_TARGETS:
        found = find_smali_file(decompile_dir, rel_path)
        if not found:
            continue
        rel_dir = Path(rel_path).parent
        dst_dir = target_root / rel_dir
        if found.parent.resolve() == dst_dir.resolve():
            continue
        dst_dir.mkdir(parents=True, exist_ok=True)
        for src in sorted(found.parent.glob(glob_pattern)):
            dst = dst_dir / src.name
            if src.resolve() != dst.resolve():
                shutil.move(str(src), str(dst))
                moved += 1
    if moved:
        print(
            f"[INFO] [Kaorios 2.0.6.2] Relocated {moved} hooked framework smali file(s) to {target_root.name}/"
        )
    return moved


def patch_instrumentation(decompile_dir: Path) -> int:
    target = find_smali_file(decompile_dir, "android/app/Instrumentation.smali")
    if not target:
        raise FileNotFoundError("Instrumentation.smali not found in framework.jar")

    lines = target.read_text(encoding="utf-8", errors="ignore").splitlines()
    changed = 0
    overloads = (
        ("newApplication(Ljava/lang/Class;Landroid/content/Context;)Landroid/app/Application;", "p1"),
        (
            "newApplication(Ljava/lang/ClassLoader;Ljava/lang/String;Landroid/content/Context;)Landroid/app/Application;",
            "p3",
        ),
    )
    for sig, ctx_param in overloads:
        span = _find_method_span(lines, sig)
        if not span:
            raise ValueError(f"Instrumentation method not found: {sig}")
        start, end = span
        body_text = "\n".join(lines[start : end + 1])
        if "KaoriosHook;->initContext(Landroid/content/Context;)V" in body_text:
            continue
        preamble = _parse_preamble(lines, start, end)
        param_regs = 2 if ctx_param == "p1" else 4
        if preamble is not None:
            _, is_regs, reg_cnt, _ = preamble
            locals_cnt = (reg_cnt - param_regs) if is_regs else reg_cnt
        else:
            locals_cnt = 0

        ret_idx = None
        for idx in range(start + 1, end):
            if lines[idx].strip().startswith("return-object "):
                ret_idx = idx
                break
        if ret_idx is None:
            raise ValueError(f"return-object anchor not found in {sig}")

        indent = re.match(r"^\s*", lines[ret_idx]).group(0)
        invoke_line = _format_invoke_static(
            [ctx_param],
            locals_cnt,
            f"{HOOK_OWNER}->initContext(Landroid/content/Context;)V",
        )
        lines.insert(ret_idx, f"{indent}{invoke_line}  {GUARD_COMMENT}")
        changed += 1

    if changed:
        target.write_text("\n".join(lines) + "\n", encoding="utf-8")
        print(f"[INFO] [Kaorios 2.0.6.2] ✓ Patched Instrumentation.newApplication ({changed} overload(s))")
    return changed


def patch_application_package_manager(decompile_dir: Path) -> int:
    target = find_smali_file(decompile_dir, "android/app/ApplicationPackageManager.smali")
    if not target:
        raise FileNotFoundError("ApplicationPackageManager.smali not found in framework.jar")

    lines = target.read_text(encoding="utf-8", errors="ignore").splitlines()
    sig = "hasSystemFeature(Ljava/lang/String;I)Z"
    span = _find_method_span(lines, sig)
    if not span:
        raise ValueError(f"ApplicationPackageManager method not found: {sig}")
    start, end = span
    body_text = "\n".join(lines[start : end + 1])
    if "KaoriosHook;->hasSystemFeature(Ljava/lang/String;I)Ljava/lang/Boolean;" in body_text:
        return 0

    preamble = _parse_preamble(lines, start, end)
    if preamble is None:
        raise ValueError(f"Could not locate .locals/.registers in {sig}")
    reg_idx, is_regs, reg_cnt, insert_at = preamble
    # Instance method params: p0=this, p1=String, p2=int (3 param regs)
    locals_cnt = _ensure_min_locals(lines, reg_idx, is_regs, reg_cnt, param_regs=3, min_locals=1)
    label = _unique_label(":cond_kaorios_2062", body_text)
    indent = re.match(r"^\s*", lines[reg_idx]).group(0)
    invoke_line = _format_invoke_static(
        ["p1", "p2"],
        locals_cnt,
        f"{HOOK_OWNER}->hasSystemFeature(Ljava/lang/String;I)Ljava/lang/Boolean;",
    )
    block = [
        f"{indent}{invoke_line}  {GUARD_COMMENT}",
        f"{indent}move-result-object v0",
        f"{indent}if-eqz v0, {label}",
        f"{indent}invoke-virtual {{v0}}, Ljava/lang/Boolean;->booleanValue()Z",
        f"{indent}move-result v0",
        f"{indent}return v0",
        f"{indent}{label}",
    ]
    for offset, blk in enumerate(block):
        lines.insert(insert_at + offset, blk)

    target.write_text("\n".join(lines) + "\n", encoding="utf-8")
    print("[INFO] [Kaorios 2.0.6.2] ✓ Patched ApplicationPackageManager.hasSystemFeature")
    return 1


def patch_keystore_generator(decompile_dir: Path) -> int:
    target = find_smali_file(
        decompile_dir, "android/security/keystore2/AndroidKeyStoreKeyPairGeneratorSpi.smali"
    )
    if not target:
        raise FileNotFoundError(
            "AndroidKeyStoreKeyPairGeneratorSpi.smali not found in framework.jar"
        )

    lines = target.read_text(encoding="utf-8", errors="ignore").splitlines()
    sig = "generateKeyPair()Ljava/security/KeyPair;"
    span = _find_method_span(lines, sig)
    if not span:
        raise ValueError(f"AndroidKeyStoreKeyPairGeneratorSpi method not found: {sig}")
    start, end = span
    body_text = "\n".join(lines[start : end + 1])
    if "KaoriosHook;->initGenerateSoftwareKeyPair(Ljava/lang/Object;)Ljava/security/KeyPair;" in body_text:
        return 0

    preamble = _parse_preamble(lines, start, end)
    if preamble is None:
        raise ValueError(f"Could not locate .locals/.registers in {sig}")
    reg_idx, is_regs, reg_cnt, insert_at = preamble
    # Preserve existing register count (fixes PenguinOS hardcoded .locals 15 bug);
    # bump only if the method has 0 locals.
    locals_cnt = _ensure_min_locals(lines, reg_idx, is_regs, reg_cnt, param_regs=1, min_locals=1)
    label = _unique_label(":cond_kaorios_2062", body_text)
    indent = re.match(r"^\s*", lines[reg_idx]).group(0)
    invoke_line = _format_invoke_static(
        ["p0"],
        locals_cnt,
        f"{HOOK_OWNER}->initGenerateSoftwareKeyPair(Ljava/lang/Object;)Ljava/security/KeyPair;",
    )
    block = [
        f"{indent}{invoke_line}  {GUARD_COMMENT}",
        f"{indent}move-result-object v0",
        f"{indent}if-eqz v0, {label}",
        f"{indent}return-object v0",
        f"{indent}{label}",
    ]
    for offset, blk in enumerate(block):
        lines.insert(insert_at + offset, blk)

    target.write_text("\n".join(lines) + "\n", encoding="utf-8")
    print("[INFO] [Kaorios 2.0.6.2] ✓ Patched AndroidKeyStoreKeyPairGeneratorSpi.generateKeyPair")
    return 1


def patch_keystore_spi(decompile_dir: Path) -> int:
    target = find_smali_file(decompile_dir, "android/security/keystore2/AndroidKeyStoreSpi.smali")
    if not target:
        raise FileNotFoundError("AndroidKeyStoreSpi.smali not found in framework.jar")

    lines = target.read_text(encoding="utf-8", errors="ignore").splitlines()
    sig = "engineGetCertificateChain(Ljava/lang/String;)[Ljava/security/cert/Certificate;"
    span = _find_method_span(lines, sig)
    if not span:
        raise ValueError(f"AndroidKeyStoreSpi method not found: {sig}")
    start, end = span
    body_text = "\n".join(lines[start : end + 1])
    if "KaoriosHook;->CertificateChainIfNeeded([Ljava/security/cert/Certificate;)[Ljava/security/cert/Certificate;" in body_text:
        return 0

    preamble = _parse_preamble(lines, start, end)
    locals_cnt = 0
    if preamble is not None:
        _, is_regs, reg_cnt, _ = preamble
        locals_cnt = (reg_cnt - 2) if is_regs else reg_cnt

    # Register-agnostic match for: const/4 <idx>, 0x0 ... aput-object <leaf>, <arr>, <idx>
    # (fixes PenguinOS hardcoded "aput-object v2, v3, v4" anchor)
    inserted = False
    for j in range(start + 1, end):
        m_zero = re.match(r"^\s*const/4\s+([vp]\d+),\s*0x0\s*$", lines[j])
        if not m_zero:
            continue
        idx_reg = m_zero.group(1)
        for k in range(j + 1, min(j + 15, end)):
            m_aput = re.match(
                rf"^(\s*)aput-object\s+[vp]\d+,\s*([vp]\d+),\s*{re.escape(idx_reg)}\s*$",
                lines[k],
            )
            if m_aput:
                indent, arr_reg = m_aput.group(1), m_aput.group(2)
                invoke_line = _format_invoke_static(
                    [arr_reg],
                    locals_cnt,
                    f"{HOOK_OWNER}->CertificateChainIfNeeded([Ljava/security/cert/Certificate;)[Ljava/security/cert/Certificate;",
                )
                lines.insert(k + 1, f"{indent}{invoke_line}  {GUARD_COMMENT}")
                lines.insert(k + 2, f"{indent}move-result-object {arr_reg}")
                inserted = True
                break
        if inserted:
            break

    if not inserted:
        raise ValueError(f"Certificate array aput-object anchor not found in {sig}")

    target.write_text("\n".join(lines) + "\n", encoding="utf-8")
    print("[INFO] [Kaorios 2.0.6.2] ✓ Patched AndroidKeyStoreSpi.engineGetCertificateChain")
    return 1


def patch_system_server(decompile_dir: Path) -> int:
    target = find_smali_file(decompile_dir, "com/android/server/SystemServer.smali")
    if not target:
        raise FileNotFoundError("SystemServer.smali not found in services.jar")

    lines = target.read_text(encoding="utf-8", errors="ignore").splitlines()
    sig = "run()V"
    span = _find_method_span(lines, sig)
    if not span:
        raise ValueError("SystemServer.run()V not found in services.jar")
    start, end = span
    body_text = "\n".join(lines[start : end + 1])
    if "KaoriosHook;->initSystemServer()V" in body_text:
        return 0

    anchor_idx = None
    exact_anchor = (
        "Lcom/android/server/SystemServer;->startOtherServices("
        "Lcom/android/server/utils/TimingsTraceAndSlog;)V"
    )
    for idx in range(start + 1, end):
        if exact_anchor in lines[idx]:
            anchor_idx = idx
            break
    if anchor_idx is None:
        for idx in range(start + 1, end):
            if "Lcom/android/server/SystemServer;->startOtherServices(" in lines[idx]:
                anchor_idx = idx
                break
    if anchor_idx is None:
        raise ValueError("startOtherServices anchor not found in SystemServer.run()V")

    indent = re.match(r"^\s*", lines[anchor_idx]).group(0)
    lines.insert(
        anchor_idx,
        f"{indent}invoke-static {{}}, {HOOK_OWNER}->initSystemServer()V  {GUARD_COMMENT}",
    )
    target.write_text("\n".join(lines) + "\n", encoding="utf-8")
    print("[INFO] [Kaorios 2.0.6.2] ✓ Patched SystemServer.run")
    return 1


def verify_payload_abi(target_dir: Path, payload_dir: Path) -> int:
    """Verify every KaoriosHook invoke-static call matches a public static method in payload."""
    src_root = _resolve_smali_source_root(payload_dir)
    facade_path = src_root / HOOK_REL_PATH
    methods: dict[str, set[str]] = {}
    for raw in facade_path.read_text(encoding="utf-8", errors="ignore").splitlines():
        line = _strip_code_line(raw)
        m = _METHOD_DECL_RE.fullmatch(line)
        if m:
            methods[m.group("signature")] = set(m.group("flags").split())

    checked = 0
    for path in sorted(target_dir.rglob("*.smali")):
        if path.resolve() == facade_path.resolve():
            continue
        if path.name == "KaoriosHook.smali" and HOOK_REL_PATH in str(path).replace("\\", "/"):
            continue
        for raw in path.read_text(encoding="utf-8", errors="ignore").splitlines():
            line = _strip_code_line(raw)
            for m in _HOOK_CALL_RE.finditer(line):
                sig = m.group(1)
                flags = methods.get(sig, set())
                if not {"public", "static"} <= flags or {"abstract", "native"} & flags:
                    raise ValueError(
                        f"ABI mismatch in {path}: payload KaoriosHook lacks public static {sig}"
                    )
                checked += 1

    print(f"[INFO] [Kaorios 2.0.6.2] ✓ ABI check passed ({checked} KaoriosHook call(s) verified)")
    return checked


def patch_framework(decompile_dir: Path, payload_dir: Path) -> int:
    print("[INFO] =========================================")
    print("[INFO] Applying Kaorios Toolbox 2.0.6.2 Patches (framework.jar)")
    print("[INFO] =========================================")

    target_root, injected = inject_payload(decompile_dir, payload_dir)
    relocate_hooked_classes(decompile_dir, target_root)

    edits = 0
    edits += patch_instrumentation(decompile_dir)
    edits += patch_application_package_manager(decompile_dir)
    edits += patch_keystore_generator(decompile_dir)
    edits += patch_keystore_spi(decompile_dir)
    verify_payload_abi(decompile_dir, payload_dir)
    print(f"[INFO] [Kaorios 2.0.6.2] framework.jar complete ({edits} hook edit(s), {injected} injected file(s))")
    return edits


def patch_services(decompile_dir: Path, payload_dir: Path | None = None) -> int:
    print("[INFO] =========================================")
    print("[INFO] Applying Kaorios Toolbox 2.0.6.2 Patches (services.jar)")
    print("[INFO] =========================================")

    edits = patch_system_server(decompile_dir)
    if payload_dir is not None:
        verify_payload_abi(decompile_dir, payload_dir)
    print(f"[INFO] [Kaorios 2.0.6.2] services.jar complete ({edits} hook edit(s))")
    return edits


def main() -> int:
    parser = argparse.ArgumentParser(
        description="Kaorios Toolbox 2.0.6.2 framework.jar / services.jar patcher"
    )
    parser.add_argument("--target", choices=("framework", "services"), required=True)
    parser.add_argument("--dir", required=True, type=Path, help="Decompiled JAR directory")
    parser.add_argument(
        "--payload-smali",
        type=Path,
        default=Path(__file__).resolve().parent.parent.parent / "kaorios_toolbox_2062" / "smali",
        help="Disassembled v2.0.6.2 classes.dex directory (default: kaorios_toolbox_2062/smali)",
    )
    args = parser.parse_args()

    if not args.dir.is_dir():
        print(f"[ERROR] Decompile directory not found: {args.dir}", file=sys.stderr)
        return 1

    if args.target == "framework":
        if not args.payload_smali or not args.payload_smali.is_dir():
            print(f"[ERROR] --payload-smali directory not found: {args.payload_smali}", file=sys.stderr)
            return 1
        patch_framework(args.dir, args.payload_smali)
    else:
        patch_services(args.dir, args.payload_smali if args.payload_smali and args.payload_smali.is_dir() else None)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
