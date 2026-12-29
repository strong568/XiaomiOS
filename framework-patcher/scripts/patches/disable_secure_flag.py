#!/usr/bin/env python3
"""Unified Disable Secure Flag patcher for MIUI / HyperOS Android 12-17+."""

from __future__ import annotations

import argparse
import sys
from pathlib import Path

from smali_utils import find_smali_file, force_method_return_const


def patch_services(decompile_dir: Path) -> int:
    total = 0
    print("[INFO] [DisableSecureFlag] Patching services.jar...")

    ws = find_smali_file(decompile_dir, "com/android/server/wm/WindowState.smali")
    if ws:
        total += force_method_return_const(ws, "isSecureLocked()Z", 0)
    else:
        print("[WARN] WindowState.smali not found")

    dpc = find_smali_file(decompile_dir, "com/android/server/devicepolicy/DevicePolicyCacheImpl.smali")
    if dpc:
        total += force_method_return_const(dpc, "isScreenCaptureAllowed(I)Z", 1)

    print(f"[INFO] [DisableSecureFlag] services.jar complete ({total} edits)")
    return total


def patch_miui_services(decompile_dir: Path) -> int:
    total = 0
    print("[INFO] [DisableSecureFlag] Patching miui-services.jar...")

    wmsi = find_smali_file(decompile_dir, "com/android/server/wm/WindowManagerServiceImpl.smali")
    if wmsi:
        total += force_method_return_const(wmsi, "notAllowCaptureDisplay", 0)
    else:
        print("[WARN] WindowManagerServiceImpl.smali not found")

    print(f"[INFO] [DisableSecureFlag] miui-services.jar complete ({total} edits)")
    return total


def main() -> int:
    parser = argparse.ArgumentParser(description="MIUI/HyperOS A12-A17+ Disable Secure Flag")
    parser.add_argument("--target", required=True, choices=["services", "miui-services"])
    parser.add_argument("--dir", required=True, type=Path)
    args = parser.parse_args()

    if not args.dir.is_dir():
        print(f"[ERROR] Decompile directory not found: {args.dir}", file=sys.stderr)
        return 1

    if args.target == "services":
        patch_services(args.dir)
    else:
        patch_miui_services(args.dir)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
