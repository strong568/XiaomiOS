#!/usr/bin/env python3
"""Universal China MIUI / HyperOS PowerKeeper.apk Notification & GMS Control Patcher (A13-A17+).

Combines surgical DEX-only patching (preserves AndroidManifest.xml, resources.arsc,
res/, lib/, META-INF/ signature & alignment) with runtime-toggleable SystemProperties:
  - persist.sys.notiffix.enable    (default true)
  - persist.sys.notiffix.keep_gms  (default true)
  - persist.sys.notiffix.bypass_bg (default true)

Hook points:
  - GmsObserver.updateFrameworkGmsNetStatus(Z)Z  [HyperOS 4 / A17]
      Credit: Jefino9488/FrameworkForgePatcher (https://github.com/Jefino9488/FrameworkForgePatcher)
  - CloudUpdateHideMode (gms_control default)    [HyperOS 4 / A17]
      Credit: Jefino9488/FrameworkForgePatcher
  - GmsObserver.isGmsControlEnabled()Z           [MIUI/HyperOS 1-3 / A14-A16]
      Credit: lth1503ahihi/PenguinOS (NOTIFICATION_FIX) — patched right before `return`
      so mGmsUserConfigure stays initialized (prevents NPEs).
  - MilletConfig.smali (IS_INTERNATIONAL_BUILD)  [HyperOS 2-3 / A15-A16]
      Credit: lth1503ahihi/PenguinOS (NOTIFICATION_FIX) — gated by PowerKeeperNotifHook.bypassBg().
"""

from __future__ import annotations

import argparse
import re
import shutil
import subprocess
import sys
import tempfile
import zipfile
from pathlib import Path
from typing import List

from cn_notification_fix import _find_method_header_insert_pos, _is_low_reg
from smali_utils import _is_abstract_or_native, _iter_method_spans, _method_matches, find_smali_file

PK_HOOK_CLASS = "Lcom/miui/powerkeeper/notiffix/PowerKeeperNotifHook;"
PK_HOOK_REL = Path("com/miui/powerkeeper/notiffix/PowerKeeperNotifHook.smali")

PK_HOOK_SMALI = """.class public final Lcom/miui/powerkeeper/notiffix/PowerKeeperNotifHook;
.super Ljava/lang/Object;
.source "PowerKeeperNotifHook.java"


.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static isEnabled()Z
    .locals 2

    const-string v0, "persist.sys.notiffix.enable"

    const/4 v1, 0x1

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public static keepGms()Z
    .locals 2

    invoke-static {}, Lcom/miui/powerkeeper/notiffix/PowerKeeperNotifHook;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "persist.sys.notiffix.keep_gms"

    const/4 v1, 0x1

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public static bypassBg()Z
    .locals 2

    invoke-static {}, Lcom/miui/powerkeeper/notiffix/PowerKeeperNotifHook;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "persist.sys.notiffix.bypass_bg"

    const/4 v1, 0x1

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method
"""

_PK_LABEL_SEQ = 0


def _next_pk_label(prefix: str) -> str:
    global _PK_LABEL_SEQ
    _PK_LABEL_SEQ += 1
    return f":cond_pk_{prefix}_{_PK_LABEL_SEQ}"


def _write_aligned_stored(
    zout: zipfile.ZipFile, src_info: zipfile.ZipInfo, data: bytes, align: int = 4
) -> None:
    """Write a STORED zip entry whose data payload starts on an `align`-byte boundary."""
    zinfo = zipfile.ZipInfo(filename=src_info.filename, date_time=src_info.date_time)
    zinfo.compress_type = zipfile.ZIP_STORED
    zinfo.external_attr = src_info.external_attr
    header_offset = zout.fp.tell()
    fname_len = len(zinfo.filename.encode("utf-8"))
    base_data_offset = header_offset + 30 + fname_len
    pad = (align - (base_data_offset % align)) % align
    if pad:
        zinfo.extra = b"\x00" * pad
    zout.writestr(zinfo, data, compress_type=zipfile.ZIP_STORED)


def _inject_pk_hook_class(dec_dir: Path, anchor_file: Path) -> int:
    existing = find_smali_file(dec_dir, str(PK_HOOK_REL))
    if existing and existing.is_file():
        return 0
    # Place PowerKeeperNotifHook inside the same smali* root as anchor_file
    dex_root = dec_dir / "smali"
    for parent in anchor_file.parents:
        if parent.parent == dec_dir and parent.name.startswith("smali"):
            dex_root = parent
            break
    dst = dex_root / PK_HOOK_REL
    dst.parent.mkdir(parents=True, exist_ok=True)
    dst.write_text(PK_HOOK_SMALI, encoding="utf-8")
    print(f"[INFO]   ✓ Injected {PK_HOOK_REL} into {dex_root.name}")
    return 1


def _patch_gms_observer(file_path: Path) -> int:
    """Patch GmsObserver.updateFrameworkGmsNetStatus (A17) and isGmsControlEnabled (A14-A16)."""
    text = file_path.read_text(encoding="utf-8", errors="ignore")
    lines = text.splitlines()
    changed = 0

    for s, e, h in reversed(list(_iter_method_spans(lines))):
        if _is_abstract_or_native(h):
            continue

        # 1) HyperOS 4 / A17: updateFrameworkGmsNetStatus(Z)Z
        if _method_matches(h, "updateFrameworkGmsNetStatus(Z)Z"):
            body = "\n".join(lines[s : e + 1])
            if "cond_xiaomios_pk_net" in body or "PowerKeeperNotifHook;->keepGms" in body:
                continue
            pos_info = _find_method_header_insert_pos(lines, s, e, h, min_locals=1)
            if pos_info is None:
                continue
            insert_at, cur_locals = pos_info
            if _is_low_reg("p1", cur_locals):
                snippet = [
                    "    if-eqz p1, :cond_xiaomios_pk_net",
                    f"    invoke-static {{}}, {PK_HOOK_CLASS}->keepGms()Z",
                    "    move-result v0",
                    "    if-eqz v0, :cond_xiaomios_pk_net",
                    "    const/4 p1, 0x0",
                    "    :cond_xiaomios_pk_net",
                ]
            else:
                snippet = [
                    "    move/from16 v0, p1",
                    "    if-eqz v0, :cond_xiaomios_pk_net",
                    f"    invoke-static {{}}, {PK_HOOK_CLASS}->keepGms()Z",
                    "    move-result v0",
                    "    if-eqz v0, :cond_xiaomios_pk_net",
                    "    const/4 v0, 0x0",
                    "    move/from16 p1, v0",
                    "    :cond_xiaomios_pk_net",
                ]
            lines[insert_at:insert_at] = snippet
            changed += 1

        # 2) HyperOS 1-3 / A14-A16: isGmsControlEnabled()Z — patch right before `return`
        #    so mGmsUserConfigure initialization runs intact before overriding result.
        elif _method_matches(h, "isGmsControlEnabled()Z"):
            body = "\n".join(lines[s : e + 1])
            if "cond_xiaomios_pk_ctrl" in body:
                continue
            ret_idx = None
            ret_reg = None
            for idx in range(e - 1, s, -1):
                m = re.match(r"^\s*return\s+([vp]\d+)\s*$", lines[idx])
                if m:
                    ret_idx = idx
                    ret_reg = m.group(1)
                    break
            if ret_idx is None or ret_reg is None:
                continue
            indent = re.match(r"^\s*", lines[ret_idx]).group(0)
            # Zero extra registers: if ret_reg is already 0, return 0; otherwise check keepGms()
            snippet = [
                f"{indent}if-eqz {ret_reg}, :cond_xiaomios_pk_ctrl",
                f"{indent}invoke-static {{}}, {PK_HOOK_CLASS}->keepGms()Z",
                f"{indent}move-result {ret_reg}",
                f"{indent}xor-int/lit8 {ret_reg}, {ret_reg}, 0x1",
                f"{indent}:cond_xiaomios_pk_ctrl",
            ]
            lines[ret_idx:ret_idx] = snippet
            changed += 1

    if changed:
        file_path.write_text("\n".join(lines) + "\n", encoding="utf-8")
    return changed


def _patch_cloud_update_hide_mode(file_path: Path) -> int:
    """Gate CloudUpdateHideMode IS_INTERNATIONAL_BUILD read before xor-int (gms_control default)."""
    text = file_path.read_text(encoding="utf-8", errors="ignore")
    if "cond_xiaomios_hide_gms" in text:
        return 0

    lines = text.splitlines()
    changed = 0
    sget_pat = re.compile(
        r"^(\s*)sget-boolean\s+([vp]\d+),\s*L(?:miui|com/miui)/os/Build;->IS_INTERNATIONAL_BUILD:Z\s*$"
    )
    i = 0
    while i < len(lines):
        m = sget_pat.match(lines[i])
        if m:
            indent, reg = m.group(1), m.group(2)
            # Look ahead for xor-int/2addr vX, vY or xor-int/lit8 vX, vX, 0x1
            matched_xor = False
            for k in range(i + 1, min(i + 6, len(lines))):
                st = lines[k].strip()
                if re.match(rf"^xor-int/2addr\s+{re.escape(reg)},\s*[vp]\d+$", st) or re.match(
                    rf"^xor-int/lit8\s+{re.escape(reg)},\s*{re.escape(reg)},\s*0x1$", st
                ):
                    matched_xor = True
                    break
                if st and not st.startswith(("#", ".")):
                    break
            if matched_xor:
                lbl = ":cond_xiaomios_hide_gms" if changed == 0 else _next_pk_label("hide_gms")
                block = [
                    lines[i],
                    f"{indent}if-nez {reg}, {lbl}",
                    f"{indent}invoke-static {{}}, {PK_HOOK_CLASS}->keepGms()Z",
                    f"{indent}move-result {reg}",
                    f"{indent}{lbl}",
                ]
                lines[i : i + 1] = block
                changed += 1
                i += len(block)
                continue
        i += 1

    if changed:
        file_path.write_text("\n".join(lines) + "\n", encoding="utf-8")
    return changed


def _patch_millet_config(file_path: Path) -> int:
    """Gate MilletConfig.smali IS_INTERNATIONAL_BUILD checks via PowerKeeperNotifHook.bypassBg()."""
    text = file_path.read_text(encoding="utf-8", errors="ignore")
    if "PowerKeeperNotifHook;->bypassBg" in text:
        return 0

    lines = text.splitlines()
    changed = 0
    sget_pat = re.compile(
        r"^(\s*)sget-boolean\s+([vp]\d+),\s*L(?:miui|com/miui)/os/Build;->IS_INTERNATIONAL_BUILD:Z\s*$"
    )
    i = 0
    while i < len(lines):
        m = sget_pat.match(lines[i])
        if m:
            indent, reg = m.group(1), m.group(2)
            lbl = _next_pk_label("millet")
            block = [
                lines[i],
                f"{indent}if-nez {reg}, {lbl}",
                f"{indent}invoke-static {{}}, {PK_HOOK_CLASS}->bypassBg()Z",
                f"{indent}move-result {reg}",
                f"{indent}{lbl}",
            ]
            lines[i : i + 1] = block
            changed += 1
            i += len(block)
            continue
        i += 1

    if changed:
        file_path.write_text("\n".join(lines) + "\n", encoding="utf-8")
    return changed


def patch_powerkeeper_smali(dec_dir: Path) -> int:
    """Patch decompiled PowerKeeper.apk smali tree in-place (A13-A17+)."""
    total = 0
    print("[INFO] [PowerKeeperNotifFix] Patching decompiled PowerKeeper.apk...")

    gms_obs = find_smali_file(dec_dir, "com/miui/powerkeeper/utils/GmsObserver.smali")
    cloud_hide = find_smali_file(dec_dir, "com/miui/powerkeeper/cloudcontrol/CloudUpdateHideMode.smali")
    millet = find_smali_file(dec_dir, "com/miui/powerkeeper/millet/MilletConfig.smali")
    if millet is None:
        # Fallback locate by filename (package may vary slightly across HyperOS versions)
        matches = list(dec_dir.rglob("MilletConfig.smali"))
        millet = matches[0] if matches else None

    anchor = gms_obs or cloud_hide or millet
    if anchor is None:
        print("[WARN] [PowerKeeperNotifFix] No supported PowerKeeper classes found; skipping.")
        return 0

    total += _inject_pk_hook_class(dec_dir, anchor)

    if gms_obs:
        n = _patch_gms_observer(gms_obs)
        if n:
            print(f"[INFO]   ✓ GmsObserver.smali: GMS network/control bypass patched ({n})")
            total += n

    if cloud_hide:
        n = _patch_cloud_update_hide_mode(cloud_hide)
        if n:
            print(f"[INFO]   ✓ CloudUpdateHideMode.smali: gms_control cloud default gated ({n})")
            total += n

    if millet:
        n = _patch_millet_config(millet)
        if n:
            print(f"[INFO]   ✓ {millet.name}: IS_INTERNATIONAL_BUILD gated via bypassBg() ({n})")
            total += n

    print(f"[INFO] [PowerKeeperNotifFix] Complete ({total} edits)")
    return total


def patch_powerkeeper_apk(apk_in: Path, apk_out: Path, apktool_jar: Path) -> int:
    """DEX-only surgical patching of PowerKeeper.apk (preserves resources.arsc & alignment)."""
    if not apk_in.is_file():
        raise FileNotFoundError(f"PowerKeeper.apk not found: {apk_in}")
    if not apktool_jar.is_file():
        raise FileNotFoundError(f"apktool.jar not found: {apktool_jar}")

    with tempfile.TemporaryDirectory(prefix="xiaomios_pk_") as tmp:
        tmp_dir = Path(tmp)
        dex_jar = tmp_dir / "pk_dex.jar"
        dec_dir = tmp_dir / "pk_dec"
        built_jar = tmp_dir / "pk_dex_built.jar"

        orig_dex_names: List[str] = []
        with zipfile.ZipFile(apk_in, "r") as zin, zipfile.ZipFile(
            dex_jar, "w", compression=zipfile.ZIP_STORED
        ) as zdex:
            for item in zin.infolist():
                if re.fullmatch(r"classes\d*\.dex", item.filename):
                    orig_dex_names.append(item.filename)
                    zdex.writestr(item.filename, zin.read(item.filename))

        if not orig_dex_names:
            raise RuntimeError(f"No classes*.dex found inside {apk_in}")

        print(
            f"[INFO] [PowerKeeperNotifFix] Decompiling {len(orig_dex_names)} DEX file(s) from {apk_in.name}..."
        )
        subprocess.run(
            ["java", "-Xmx1536m", "-jar", str(apktool_jar), "d", "-f", "-r", str(dex_jar), "-o", str(dec_dir)],
            check=True,
        )

        edits = patch_powerkeeper_smali(dec_dir)
        if edits == 0:
            shutil.copy2(apk_in, apk_out)
            return 0

        print(f"[INFO] [PowerKeeperNotifFix] Recompiling patched DEX files for {apk_in.name}...")
        subprocess.run(
            ["java", "-Xmx1536m", "-jar", str(apktool_jar), "b", str(dec_dir), "-o", str(built_jar)],
            check=True,
        )

        new_dex_map: dict[str, bytes] = {}
        with zipfile.ZipFile(built_jar, "r") as zb:
            for name in sorted(zb.namelist()):
                if re.fullmatch(r"classes\d*\.dex", name):
                    new_dex_map[name] = zb.read(name)

        apk_out.parent.mkdir(parents=True, exist_ok=True)
        written_dex: set[str] = set()
        with zipfile.ZipFile(apk_in, "r") as zin, zipfile.ZipFile(apk_out, "w") as zout:
            for item in zin.infolist():
                name = item.filename
                if name in new_dex_map:
                    data = new_dex_map[name]
                    written_dex.add(name)
                    if item.compress_type == zipfile.ZIP_STORED:
                        _write_aligned_stored(zout, item, data, align=4)
                    else:
                        zout.writestr(item, data)
                else:
                    data = zin.read(name)
                    if item.compress_type == zipfile.ZIP_STORED:
                        align = 16384 if name.endswith(".so") else 4
                        _write_aligned_stored(zout, item, data, align=align)
                    else:
                        out_info = zipfile.ZipInfo(filename=name, date_time=item.date_time)
                        out_info.compress_type = item.compress_type
                        out_info.external_attr = item.external_attr
                        zout.writestr(out_info, data, compress_type=item.compress_type)

            for name in sorted(new_dex_map.keys()):
                if name not in written_dex:
                    zinfo = zipfile.ZipInfo(filename=name, date_time=(2026, 1, 1, 0, 0, 0))
                    _write_aligned_stored(zout, zinfo, new_dex_map[name], align=4)

        print(
            f"[INFO] [PowerKeeperNotifFix] ✓ Built {apk_out.name} ({len(new_dex_map)} DEX files, resources & alignment preserved)"
        )
        return edits


def main() -> int:
    parser = argparse.ArgumentParser(description="MIUI/HyperOS A13-A17+ PowerKeeper.apk Notification Fix")
    parser.add_argument("--apk", type=Path, help="Input stock PowerKeeper.apk")
    parser.add_argument("--out", type=Path, help="Output patched PowerKeeper.apk")
    parser.add_argument("--apktool", type=Path, help="Path to apktool.jar")
    parser.add_argument("--dir", type=Path, help="Decompiled smali dir (in-place mode)")
    args = parser.parse_args()

    if args.dir:
        if not args.dir.is_dir():
            print(f"[ERROR] Decompile directory not found: {args.dir}", file=sys.stderr)
            return 1
        patch_powerkeeper_smali(args.dir)
        return 0

    if not args.apk or not args.out or not args.apktool:
        print("[ERROR] Pass either --dir OR (--apk, --out, --apktool)", file=sys.stderr)
        return 1
    patch_powerkeeper_apk(args.apk, args.out, args.apktool)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
