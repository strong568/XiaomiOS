#!/usr/bin/env python3
"""Patch Android vbmeta*.img AVB flags at offset 123 to disable dm-verity & verification (0x03).

Based on PenguinOS bin/patch-vbmeta.py, hardened with bitwise OR (preserving upper flags),
idempotency, AVB0 magic validation, and non-destructive --out support:
  - AVB_VBMETA_IMAGE_FLAGS_HASHTREE_DISABLED     = 0x01
  - AVB_VBMETA_IMAGE_FLAGS_VERIFICATION_DISABLED = 0x02
  - Combined flags written at offset 123         = 0x03 (old | 0x03)
"""

from __future__ import annotations

import argparse
import sys
from pathlib import Path

AVB_MAGIC = b"AVB0"
FLAGS_OFFSET = 123
DISABLE_FLAGS = 0x03


def patch_vbmeta_bytes(data: bytes) -> tuple[bytes, int, int, bool]:
    """Return (patched_bytes, old_flags, new_flags, changed)."""
    if len(data) <= FLAGS_OFFSET:
        raise ValueError(f"File too small to be a valid vbmeta image ({len(data)} bytes)")
    if data[:4] != AVB_MAGIC:
        raise ValueError("Invalid magic bytes (expected 'AVB0')")

    old_flags = data[FLAGS_OFFSET]
    new_flags = old_flags | DISABLE_FLAGS
    if new_flags == old_flags:
        return data, old_flags, new_flags, False

    buf = bytearray(data)
    buf[FLAGS_OFFSET] = new_flags
    return bytes(buf), old_flags, new_flags, True


def patch_vbmeta_file(src: Path, dst: Path) -> tuple[int, int, bool]:
    raw = src.read_bytes()
    patched, old_flags, new_flags, changed = patch_vbmeta_bytes(raw)
    dst.parent.mkdir(parents=True, exist_ok=True)
    dst.write_bytes(patched)
    return old_flags, new_flags, changed


def main() -> int:
    parser = argparse.ArgumentParser(
        description="Disable dm-verity & verification on Android vbmeta*.img (offset 123 -> 0x03)"
    )
    parser.add_argument("--in", dest="inp", required=True, type=Path, help="Input vbmeta*.img file or directory")
    parser.add_argument("--out", dest="out", type=Path, help="Output file or directory (default: in-place)")
    args = parser.parse_args()

    if not args.inp.exists():
        print(f"[ERROR] [vbmeta] Input not found: {args.inp}", file=sys.stderr)
        return 1

    if args.inp.is_file():
        dst = args.out if args.out else args.inp
        if dst.exists() and dst.is_dir():
            dst = dst / args.inp.name
        try:
            old_f, new_f, changed = patch_vbmeta_file(args.inp, dst)
        except ValueError as exc:
            print(f"[ERROR] [vbmeta] {args.inp.name}: {exc}", file=sys.stderr)
            return 1
        state = "patched" if changed else "already patched"
        print(f"[INFO] [vbmeta] {args.inp.name} -> {dst} (flags 0x{old_f:02x} -> 0x{new_f:02x}, {state})")
        return 0

    targets = sorted(p for p in args.inp.glob("vbmeta*.img") if p.is_file())
    if not targets:
        print(f"[WARN] [vbmeta] No vbmeta*.img files found in {args.inp}", file=sys.stderr)
        return 1

    out_dir = args.out if args.out else args.inp
    for src in targets:
        dst = out_dir / src.name
        try:
            old_f, new_f, changed = patch_vbmeta_file(src, dst)
        except ValueError as exc:
            print(f"[ERROR] [vbmeta] {src.name}: {exc}", file=sys.stderr)
            return 1
        state = "patched" if changed else "already patched"
        print(f"[INFO] [vbmeta] {src.name} -> {dst} (flags 0x{old_f:02x} -> 0x{new_f:02x}, {state})")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
