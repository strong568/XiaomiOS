#!/usr/bin/env python3
"""Patch Android vendor/etc/fstab.* (and first_stage_ramdisk fstab.*) safely and idempotently.

Selected & hardened from decrypt_rom-m6crem.sh, remove_avb-ngz0pb.sh, and rw_full_rom-izfpjv.sh:
  - --remove-avb (DEFAULT ON): strip avb, avb=*, and avb_keys=* flags from fs_mgr/mount flags
    (token-aware, handles leading/middle/trailing flags without leaving stray commas).
  - --dfe (optional): replace fileencryption with fileencryptable (Disable Force Encryption).
  - --full-rw (optional): comment out overlay entries (both column-1 'overlay ...' and
    column-3 fs_type 'overlay'), preserving camera/audio/sensor overlays.
"""

from __future__ import annotations

import argparse
import re
import sys
from pathlib import Path

_OVERLAY_KEEP_RE = re.compile(r"(camera|audio|sensor)", re.IGNORECASE)
_OVERLAY_TOKEN_RE = re.compile(r"(^|[,\s/])overlay($|[,\s/])", re.IGNORECASE)
_FIELD_SPLIT_RE = re.compile(r"^(\s*\S+\s+\S+\s+\S+\s+)(\S+)(\s+)(\S+)(.*)$")


def _strip_avb_from_flag_col(flags_col: str) -> tuple[str, int]:
    """Remove avb, avb=*, and avb_keys=* tokens from a comma-separated fstab flags column."""
    parts = flags_col.split(",")
    kept: list[str] = []
    removed = 0
    for tok in parts:
        t = tok.strip()
        if not t:
            continue
        if t == "avb" or t.startswith("avb=") or t.startswith("avb_keys="):
            removed += 1
            continue
        kept.append(t)
    if not removed:
        return flags_col, 0
    return (",".join(kept) if kept else "defaults"), removed


def _apply_dfe_to_flag_col(flags_col: str) -> tuple[str, int]:
    """Convert fileencryption[=...] to fileencryptable[=...] without double-replacing."""
    parts = flags_col.split(",")
    out: list[str] = []
    changed = 0
    for tok in parts:
        if tok == "fileencryption":
            out.append("fileencryptable")
            changed += 1
        elif tok.startswith("fileencryption="):
            out.append("fileencryptable=" + tok[len("fileencryption=") :])
            changed += 1
        else:
            out.append(tok)
    return (",".join(out) if changed else flags_col), changed


def patch_fstab_text(
    text: str,
    *,
    remove_avb: bool = True,
    dfe: bool = False,
    full_rw: bool = False,
) -> tuple[str, dict[str, int]]:
    stats = {"avb_removed": 0, "dfe_replaced": 0, "overlay_commented": 0}
    out_lines: list[str] = []

    for raw in text.splitlines(keepends=True):
        eol = "\r\n" if raw.endswith("\r\n") else ("\n" if raw.endswith("\n") else "")
        line = raw[:-len(eol)] if eol else raw
        stripped = line.lstrip()

        if not stripped or stripped.startswith("#"):
            out_lines.append(raw)
            continue

        # Full RW: comment out overlay entries except camera/audio/sensor.
        # Matches both leading "overlay /system ..." and fs_type "/dev/... /product overlay ...".
        if full_rw and "overlay" in line.lower() and not _OVERLAY_KEEP_RE.search(line):
            cols = line.split()
            is_overlay_entry = (
                cols[0].lower() == "overlay"
                or (len(cols) >= 3 and cols[2].lower() == "overlay")
                or _OVERLAY_TOKEN_RE.search(cols[0]) is not None
            )
            if is_overlay_entry:
                out_lines.append(f"#{line}{eol}")
                stats["overlay_commented"] += 1
                continue

        if remove_avb or dfe:
            m = _FIELD_SPLIT_RE.match(line)
            if m:
                prefix, mnt_flags, sep, fs_mgr_flags, suffix = m.groups()
                if remove_avb:
                    mnt_flags, n1 = _strip_avb_from_flag_col(mnt_flags)
                    fs_mgr_flags, n2 = _strip_avb_from_flag_col(fs_mgr_flags)
                    stats["avb_removed"] += n1 + n2
                if dfe:
                    mnt_flags, d1 = _apply_dfe_to_flag_col(mnt_flags)
                    fs_mgr_flags, d2 = _apply_dfe_to_flag_col(fs_mgr_flags)
                    stats["dfe_replaced"] += d1 + d2
                line = f"{prefix}{mnt_flags}{sep}{fs_mgr_flags}{suffix}"
            else:
                # Fallback for unusual 4-column fstab lines (no fs_mgr_flags column)
                m4 = re.match(r"^(\s*\S+\s+\S+\s+\S+\s+)(\S+)(.*)$", line)
                if m4:
                    prefix, col4, suffix = m4.groups()
                    if remove_avb:
                        col4, n = _strip_avb_from_flag_col(col4)
                        stats["avb_removed"] += n
                    if dfe:
                        col4, d = _apply_dfe_to_flag_col(col4)
                        stats["dfe_replaced"] += d
                    line = f"{prefix}{col4}{suffix}"

        out_lines.append(f"{line}{eol}")

    return "".join(out_lines), stats


def patch_fstab_file(
    src: Path,
    dst: Path,
    *,
    remove_avb: bool = True,
    dfe: bool = False,
    full_rw: bool = False,
) -> dict[str, int]:
    original = src.read_text(encoding="utf-8", errors="ignore")
    patched, stats = patch_fstab_text(
        original, remove_avb=remove_avb, dfe=dfe, full_rw=full_rw
    )
    dst.parent.mkdir(parents=True, exist_ok=True)
    dst.write_text(patched, encoding="utf-8")
    return stats


def main() -> int:
    parser = argparse.ArgumentParser(
        description="Patch Android vendor/etc/fstab.* (default: remove AVB; optional: DFE, Full RW)"
    )
    parser.add_argument("--in", dest="inp", required=True, type=Path, help="Input fstab.* file or directory")
    parser.add_argument("--out", dest="out", type=Path, help="Output file or directory (default: in-place)")
    parser.add_argument(
        "--remove-avb",
        action=argparse.BooleanOptionalAction,
        default=True,
        help="Remove avb, avb=*, and avb_keys=* flags (default: enabled)",
    )
    parser.add_argument("--dfe", action="store_true", help="Disable Force Encryption (fileencryption -> fileencryptable)")
    parser.add_argument(
        "--full-rw",
        action="store_true",
        help="Comment out overlay entries except camera/audio/sensor",
    )
    args = parser.parse_args()

    if not args.inp.exists():
        print(f"[ERROR] Input not found: {args.inp}", file=sys.stderr)
        return 1

    if args.inp.is_file():
        dst = args.out if args.out else args.inp
        if dst.exists() and dst.is_dir():
            dst = dst / args.inp.name
        stats = patch_fstab_file(
            args.inp, dst, remove_avb=args.remove_avb, dfe=args.dfe, full_rw=args.full_rw
        )
        print(
            f"[INFO] [fstab] {args.inp.name} -> {dst} "
            f"(avb_removed={stats['avb_removed']}, dfe_replaced={stats['dfe_replaced']}, "
            f"overlay_commented={stats['overlay_commented']})"
        )
        return 0

    targets = sorted(p for p in args.inp.glob("fstab.*") if p.is_file())
    if not targets:
        print(f"[WARN] [fstab] No fstab.* files found in {args.inp}", file=sys.stderr)
        return 1

    out_dir = args.out if args.out else args.inp
    for src in targets:
        dst = out_dir / src.name
        stats = patch_fstab_file(
            src, dst, remove_avb=args.remove_avb, dfe=args.dfe, full_rw=args.full_rw
        )
        print(
            f"[INFO] [fstab] {src.name} -> {dst} "
            f"(avb_removed={stats['avb_removed']}, dfe_replaced={stats['dfe_replaced']}, "
            f"overlay_commented={stats['overlay_commented']})"
        )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
