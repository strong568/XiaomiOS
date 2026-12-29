#!/usr/bin/env python3
"""HyperHT extras found by diffing Framework_HyperHT_annibale (OS4.0.2.0)
against the matching STOCK framework package (2026-12-29).

Most HyperHT features already live elsewhere in this repo (signature
bypass, KaoriOS classes, fpsList 90/1, auto-brightness-min, fstab AVB
strip, IME bottom). This module covers the remaining tree-level deltas,
applied to an extracted partition tree (system/, system_ext/, product/,
vendor/):

  - build.prop additions (charge acceleration, background blur, IME
    bottom, system-app update, MiSans font theme)
  - cust_prop_white_keys_list: allow vbmeta/verified-boot props
  - drop stock lockscreen/wallpaper/POCO/QR overlays
  - fstab: full decrypt (drop fileencryption/metadata_encryption/
    inlinecrypt/quota, encryptable=footer) and drop mi_ext/pangu
    overlay mounts, on top of vendor_fstab's AVB strip
"""

from __future__ import annotations

import argparse
import re
import sys
from pathlib import Path

SYSTEM_PROPS = [
    "persist.vendor.accelerate.charge=1",
    "ro.miui.support_miui_ime_bottom=1",
    "persist.sys.background_blur_supported=true",
]
SYSTEM_EXT_PROPS = [
    "persist.sys.allow_sys_app_update=true",
    "persist.sys.allow_update_systemapp=true",
    "ro.miui.ui.font.theme_apply=true",
    "ro.miui.ui.font.animation=disable",
    "ro.miui.ui.font.version=3",
    "ro.miui.ui.fonttype=mipro",
    "ro.miui.ui.font.mi_font_path=/system/fonts/MiSansVF.ttf",
]
CUST_WHITE_KEYS = ["ro.boot.vbmeta.device_state", "ro.boot.verifiedbootstate"]
DROP_OVERLAYS = [
    "MiuiDefaultLockscreenOverlay.apk",
    "MiuiDefaultWallpaperOverlay.apk",
    "MiuiLundunLockscreenOverlay.apk",
    "MiuiLundunWallpaperOverlay.apk",
    "MiuiPOCOLockscreenOverlay.apk",
    "MiuiPOCOWallpaperOverlay.apk",
    "MiuiPocoLauncherResOverlay.apk",
    "MiuiQRLockscreenOverlay.apk",
    "MiuiQRWallpaperOverlay.apk",
    "MiuiThemeManagerGlobalOverlayTest.apk",
]
_FSTAB_DROP_TOKENS = ("fileencryption", "metadata_encryption", "inlinecrypt", "quota", "encryptable")


def _ensure_props(path: Path, props: list[str]) -> int:
    if not path.is_file():
        return 0
    text = path.read_text(encoding="utf-8", errors="ignore")
    added = [p for p in props if not re.search(rf"^{re.escape(p.split('=')[0])}=", text, re.M)]
    if added:
        if not text.endswith("\n"):
            text += "\n"
        text += "\n" + "\n".join(added) + "\n"
        path.write_text(text, encoding="utf-8")
    return len(added)


def _ensure_lines(path: Path, lines: list[str]) -> int:
    if not path.is_file():
        return 0
    text = path.read_text(encoding="utf-8", errors="ignore")
    have = {ln.strip() for ln in text.splitlines()}
    added = [ln for ln in lines if ln not in have]
    if added:
        if not text.endswith("\n"):
            text += "\n"
        text += "\n".join(added) + "\n"
        path.write_text(text, encoding="utf-8")
    return len(added)


def patch_fstab_full_decrypt(text: str) -> tuple[str, int]:
    out, changed = [], 0
    for line in text.splitlines():
        stripped = line.strip()
        if stripped.startswith("overlay ") and ("/mnt/vendor/mi_ext/" in line or "/product/pangu/" in line):
            changed += 1
            continue
        if stripped and not stripped.startswith("#"):
            parts = line.split()
            if len(parts) >= 5:
                for col in (3, 4):
                    toks = parts[col].split(",")
                    kept = [t for t in toks if t.split("=")[0] not in _FSTAB_DROP_TOKENS]
                    if len(kept) != len(toks):
                        changed += len(toks) - len(kept)
                        parts[col] = ",".join(kept) if kept else "defaults"
                line = " ".join(parts)
        out.append(line)
    return "\n".join(out) + ("\n" if text.endswith("\n") else ""), changed


def apply(root: Path) -> dict[str, int]:
    stats = {
        "system_props": _ensure_props(root / "system/build.prop", SYSTEM_PROPS),
        "system_ext_props": _ensure_props(root / "system_ext/etc/build.prop", SYSTEM_EXT_PROPS),
        "cust_white_keys": _ensure_lines(
            root / "system_ext/etc/cust_prop_white_keys_list", CUST_WHITE_KEYS
        ),
        "overlays_dropped": 0,
        "fstab_changes": 0,
    }
    for name in DROP_OVERLAYS:
        p = root / "product/overlay" / name
        if p.is_file():
            p.unlink()
            stats["overlays_dropped"] += 1
    for fstab in sorted((root / "vendor/etc").glob("fstab.*")) if (root / "vendor/etc").is_dir() else []:
        text = fstab.read_text(encoding="utf-8", errors="ignore")
        new, n = patch_fstab_full_decrypt(text)
        if n:
            fstab.write_text(new, encoding="utf-8")
            stats["fstab_changes"] += n
    return stats


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--root", required=True, help="Extracted partition tree root")
    args = ap.parse_args()
    stats = apply(Path(args.root))
    print("[hyperht-extras] " + " ".join(f"{k}={v}" for k, v in stats.items()))
    return 0


if __name__ == "__main__":
    sys.exit(main())
