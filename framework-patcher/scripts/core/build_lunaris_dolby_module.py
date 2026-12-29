#!/usr/bin/env python3
"""Build a deterministic standalone Magisk/KernelSU/SukiSU/APatch module ZIP
for LunarisDolby (ProjectZK, Android 13+ / API 33+) with the built-in
Dolby HAL compatibility check extracted from templates/universal-module/customize.sh.
"""

from __future__ import annotations

import argparse
import hashlib
import io
import re
import stat
import sys
import zipfile
from pathlib import Path

FIXED_ZIP_TIME = (2026, 1, 1, 0, 0, 0)

ENTRY_MAP = (
    ("product/priv-app/LunarisDolby/LunarisDolby.apk", "system/product/priv-app/LunarisDolby/LunarisDolby.apk"),
    ("product/etc/permissions/privapp-permissions-dolby.xml", "system/product/etc/permissions/privapp-permissions-dolby.xml"),
    ("product/etc/sysconfig/hiddenapi-whitelist-dolby.xml", "system/product/etc/sysconfig/hiddenapi-whitelist-dolby.xml"),
)

MODULE_PROP = """id=lunaris_dolby_projectzk
name=LunarisDolby (ProjectZK)
version=ProjectZK
versionCode=36
author=ProjectZK / strong568
description=LunarisDolby Atmos control app (A13+ / API 33+, org.lunaris.dolby). Includes automatic Dolby HAL UUID 9d4921da-8225-4f29-aefa-39537a04bcaa check.
minMagisk=20400
minApi=33
requireReboot=true
"""


def extract_dolby_check_fn(universal_customize: Path) -> str:
    txt = universal_customize.read_text(encoding="utf-8")
    m = re.search(r"(check_dolby_hal_compat\(\) \{.*?\n\})", txt, re.S)
    if not m:
        raise ValueError(f"check_dolby_hal_compat() not found in {universal_customize}")
    return m.group(1)


def render_customize_sh(check_fn: str) -> str:
    return f"""#!/system/bin/sh
SKIPUNZIP=0

if ! command -v ui_print >/dev/null 2>&1; then
  ui_print() {{ echo "$1"; }}
fi

fail_install() {{
  [ -n "$1" ] && ui_print "$1"
  if command -v abort >/dev/null 2>&1; then
    abort
  fi
  exit 1
}}

ui_print " "
ui_print "========================================="
ui_print "  LunarisDolby (ProjectZK, A13+)"
ui_print "========================================="

if [ -n "${{API:-}}" ] && [ "$API" -lt 33 ] 2>/dev/null; then
  fail_install "❌ ERROR: LunarisDolby requires Android 13+ (API >= 33), got API $API."
fi

APK_PATH="$MODPATH/system/product/priv-app/LunarisDolby/LunarisDolby.apk"
if [ ! -f "$APK_PATH" ]; then
  fail_install "❌ ERROR: LunarisDolby.apk missing from module!"
fi
APK_SZ=$(stat -c %s "$APK_PATH" 2>/dev/null || wc -c < "$APK_PATH" 2>/dev/null || echo 0)
if [ -z "$APK_SZ" ] || [ "$APK_SZ" -eq 0 ]; then
  fail_install "❌ ERROR: LunarisDolby.apk is 0 bytes!"
fi
ui_print "✓ Verified LunarisDolby.apk ($APK_SZ bytes)"

# Non-blocking Dolby HAL compatibility check (UUID + soundfx .so + stock Dolby notice)
{check_fn}

check_dolby_hal_compat

for _dir in \\
  "$MODPATH/system/product/priv-app" \\
  "$MODPATH/system/product/etc/permissions" \\
  "$MODPATH/system/product/etc/sysconfig"; do
  if [ -d "$_dir" ]; then
    set_perm_recursive "$_dir" 0 0 0755 0644
    chcon -R u:object_r:system_file:s0 "$_dir" 2>/dev/null || true
  fi
done

ui_print "✓ Installation complete. Please reboot."
"""


def _add_file(zf: zipfile.ZipFile, arcname: str, data: bytes, mode: int) -> None:
    zi = zipfile.ZipInfo(filename=arcname, date_time=FIXED_ZIP_TIME)
    zi.compress_type = zipfile.ZIP_DEFLATED
    zi.create_system = 3  # Unix
    zi.external_attr = ((stat.S_IFREG | mode) & 0xFFFF) << 16
    zf.writestr(zi, data, compress_type=zipfile.ZIP_DEFLATED, compresslevel=9)


def build_module(src_zip: Path, out_zip: Path, universal_customize: Path, meta_inf_dir: Path) -> str:
    check_fn = extract_dolby_check_fn(universal_customize)
    customize_sh = render_customize_sh(check_fn).encode("utf-8")

    payload: dict[str, tuple[bytes, int]] = {}
    with zipfile.ZipFile(src_zip, "r") as zsrc:
        names = set(zsrc.namelist())
        for src_entry, dst_entry in ENTRY_MAP:
            actual = src_entry if src_entry in names else f"system/{src_entry}"
            if actual not in names:
                raise FileNotFoundError(f"Missing required entry '{src_entry}' in {src_zip}")
            raw = zsrc.read(actual)
            if not raw:
                raise ValueError(f"Entry '{actual}' is empty in {src_zip}")
            payload[dst_entry] = (raw, 0o644)

    apk_bytes = payload["system/product/priv-app/LunarisDolby/LunarisDolby.apk"][0]
    with zipfile.ZipFile(io.BytesIO(apk_bytes), "r") as zapk:
        if "AndroidManifest.xml" not in zapk.namelist():
            raise ValueError("Extracted LunarisDolby.apk is missing AndroidManifest.xml")

    update_binary = meta_inf_dir / "com" / "google" / "android" / "update-binary"
    updater_script = meta_inf_dir / "com" / "google" / "android" / "updater-script"
    if not update_binary.is_file() or not updater_script.is_file():
        raise FileNotFoundError(f"META-INF installer files missing under {meta_inf_dir}")

    payload["META-INF/com/google/android/update-binary"] = (update_binary.read_bytes(), 0o755)
    payload["META-INF/com/google/android/updater-script"] = (updater_script.read_bytes(), 0o644)
    payload["module.prop"] = (MODULE_PROP.encode("utf-8"), 0o644)
    payload["customize.sh"] = (customize_sh, 0o755)

    out_zip.parent.mkdir(parents=True, exist_ok=True)
    with zipfile.ZipFile(out_zip, "w") as zout:
        for arcname in sorted(payload):
            raw, mode = payload[arcname]
            _add_file(zout, arcname, raw, mode)

    return hashlib.sha256(out_zip.read_bytes()).hexdigest()


def main(argv: list[str] | None = None) -> int:
    repo_root = Path(__file__).resolve().parent.parent.parent
    ap = argparse.ArgumentParser(description="Build standalone LunarisDolby (ProjectZK) flashable module ZIP")
    ap.add_argument("--src-zip", required=True, type=Path, help="Source LunarisDolby_ProjectZK.zip")
    ap.add_argument("--out", required=True, type=Path, help="Output flashable module ZIP path")
    ap.add_argument(
        "--universal-customize",
        type=Path,
        default=repo_root / "templates" / "universal-module" / "customize.sh",
        help="Path to universal-module customize.sh (source of check_dolby_hal_compat)",
    )
    ap.add_argument(
        "--meta-inf-dir",
        type=Path,
        default=repo_root / "templates" / "universal-module" / "META-INF",
        help="Path to META-INF directory",
    )
    args = ap.parse_args(argv)
    sha = build_module(args.src_zip, args.out, args.universal_customize, args.meta_inf_dir)
    print(f"{sha}  {args.out}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
