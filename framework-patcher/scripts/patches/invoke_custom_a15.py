#!/usr/bin/env python3
"""Sanitize synthetic Java record invoke-custom methods on Android 15 (API 35) for apktool/smali."""

from __future__ import annotations

import argparse
import sys
from pathlib import Path

from smali_utils import find_smali_files_containing


def sanitize_invoke_custom(decompile_dir: Path) -> int:
    total = 0
    for f in find_smali_files_containing(decompile_dir, "invoke-custom"):
        lines = f.read_text(encoding="utf-8", errors="ignore").splitlines()
        out = []
        i = 0
        modified = False
        while i < len(lines):
            line = lines[i]
            if line.lstrip().startswith(".method "):
                j = i + 1
                while j < len(lines) and not lines[j].lstrip().startswith(".end method"):
                    j += 1
                block = lines[i : j + 1]
                block_text = "\n".join(block)
                if "invoke-custom" in block_text:
                    header = line.lstrip()
                    if "equals(Ljava/lang/Object;)Z" in header:
                        out.extend([line, "    .locals 1", "    const/4 v0, 0x0", "    return v0", ".end method"])
                        modified = True
                        total += 1
                        i = j + 1
                        continue
                    if "hashCode()I" in header:
                        out.extend([line, "    .locals 1", "    const/4 v0, 0x0", "    return v0", ".end method"])
                        modified = True
                        total += 1
                        i = j + 1
                        continue
                    if "toString()Ljava/lang/String;" in header:
                        out.extend([line, "    .locals 1", "    const/4 v0, 0x0", "    return-object v0", ".end method"])
                        modified = True
                        total += 1
                        i = j + 1
                        continue
                out.extend(block)
                i = j + 1
            else:
                out.append(line)
                i += 1
        if modified:
            f.write_text("\n".join(out) + "\n", encoding="utf-8")
    print(f"[INFO] [InvokeCustomA15] Sanitized {total} synthetic record method(s)")
    return total


def main() -> int:
    parser = argparse.ArgumentParser(description="Android 15 (API 35) invoke-custom sanitizer")
    parser.add_argument("--dir", required=True, type=Path)
    args = parser.parse_args()

    if not args.dir.is_dir():
        print(f"[ERROR] Decompile directory not found: {args.dir}", file=sys.stderr)
        return 1

    sanitize_invoke_custom(args.dir)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
