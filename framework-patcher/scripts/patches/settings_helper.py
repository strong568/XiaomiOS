#!/usr/bin/env python3
"""SettingsHelper & CustomUpdater library injector for framework.jar (MIUI / HyperOS A12-A17+).

Injects android/preference/{SettingsHelper, CustomUpdater, ColorPicker*, ...} and
android/widget/{WaterBox*, ...} into a new or highest smali_classesN directory of framework.jar
to avoid 65535-method primary DEX overflow. Idempotent.
"""

from __future__ import annotations

import argparse
import shutil
import sys
from pathlib import Path

from smali_utils import find_smali_file


def _next_smali_dir(decompile_dir: Path) -> Path:
    """Create a fresh smali_classes<N+1> directory to prevent DEX 65535 overflow."""
    max_num = 1
    for entry in decompile_dir.iterdir():
        if entry.is_dir() and entry.name.startswith("smali_classes"):
            suffix = entry.name[len("smali_classes"):]
            if suffix.isdigit() and int(suffix) > max_num:
                max_num = int(suffix)
    return decompile_dir / f"smali_classes{max_num + 1}"


def patch_framework(decompile_dir: Path, pack_dir: Path) -> int:
    if not pack_dir.is_dir():
        raise FileNotFoundError(f"SettingsHelper smali pack not found at: {pack_dir}")

    if find_smali_file(decompile_dir, "android/preference/SettingsHelper.smali"):
        print("[INFO] [SettingsHelper] Already present in framework.jar — skipping")
        return 0

    target_root = _next_smali_dir(decompile_dir)
    target_root.mkdir(parents=True, exist_ok=True)

    copied = 0
    for src in sorted(pack_dir.rglob("*.smali")):
        rel = src.relative_to(pack_dir)
        dst = target_root / rel
        dst.parent.mkdir(parents=True, exist_ok=True)
        shutil.copy2(src, dst)
        copied += 1

    print(f"[INFO] [SettingsHelper] ✓ Injected {copied} smali files into {target_root.name}/")
    return copied


def main() -> int:
    parser = argparse.ArgumentParser(description="MIUI/HyperOS SettingsHelper Injector (framework.jar)")
    parser.add_argument("--dir", required=True, type=Path, help="Decompiled framework.jar directory")
    parser.add_argument(
        "--pack-dir",
        type=Path,
        default=Path(__file__).resolve().parent.parent.parent / "templates" / "smali-packs" / "SettingsHelper",
    )
    args = parser.parse_args()

    if not args.dir.is_dir():
        print(f"[ERROR] Decompile directory not found: {args.dir}", file=sys.stderr)
        return 1

    patch_framework(args.dir, args.pack_dir)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
