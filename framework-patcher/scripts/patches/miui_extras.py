#!/usr/bin/env python3
"""Optional MIUI / HyperOS miui-services.jar extras (decoupled from CorePatch/DSV).

Adopted from PenguinOS COREPATCH as clean, opt-in, register-agnostic patches:
  - --max-freeform <N>: override MiuiFreeFormStackDisplayStrategy.getMaxMiuiFreeFormStackCount()
  - --unlock-content-extension: force IS_INTERNATIONAL_BUILD = false inside ProcessPolicy.updateContentCatcherWhitelist()V
"""

from __future__ import annotations

import argparse
import re
import sys
from pathlib import Path

from smali_utils import find_smali_file, find_smali_files_containing, force_method_return_const


def patch_max_freeform(decompile_dir: Path, max_count: int = 6) -> int:
    """Force MiuiFreeFormStackDisplayStrategy.getMaxMiuiFreeFormStackCount(...)I to return max_count."""
    if max_count < 1 or max_count > 100:
        raise ValueError(f"max_count must be between 1 and 100, got {max_count}")

    total = 0
    targets = find_smali_files_containing(decompile_dir, "getMaxMiuiFreeFormStackCount(")
    if not targets:
        f = find_smali_file(decompile_dir, "com/android/server/wm/MiuiFreeFormStackDisplayStrategy.smali")
        targets = [f] if f else []

    for f in targets:
        norm = str(f).replace("\\", "/")
        if "MiuiFreeFormStackDisplayStrategy" not in norm:
            continue
        total += force_method_return_const(f, "getMaxMiuiFreeFormStackCount", max_count)

    print(f"[INFO] [MiuiExtras] Max freeform windows={max_count} complete ({total} edit(s))")
    return total


def _force_international_false_in_method(file_path: Path, method_name: str) -> int:
    """Register-agnostically force IS_INTERNATIONAL_BUILD / isInternationalBuild() to 0x0 inside one method."""
    lines = file_path.read_text(encoding="utf-8", errors="ignore").splitlines()
    in_method = False
    changed = 0
    i = 0

    while i < len(lines):
        st = lines[i].strip()
        if st.startswith(".method ") and re.search(rf"\s{re.escape(method_name)}\(", st):
            in_method = True
            i += 1
            continue
        if st.startswith(".end method"):
            in_method = False
            i += 1
            continue

        if in_method:
            m = re.match(
                r"^sget-boolean\s+([vp]\d+),\s*L(?:miui|com/miui)/os/Build;->IS_INTERNATIONAL_BUILD:Z$",
                st,
            )
            if m:
                reg = m.group(1)
                indent = re.match(r"^\s*", lines[i]).group(0)
                opcode = "const/4" if int(reg[1:]) < 16 else "const/16"
                lines[i] = f"{indent}{opcode} {reg}, 0x0"
                changed += 1
                i += 1
                continue

            if "->isInternationalBuild()Z" in st and st.startswith("invoke-"):
                for k in range(1, 6):
                    if i + k >= len(lines):
                        break
                    m2 = re.match(r"^move-result\s+([vp]\d+)$", lines[i + k].strip())
                    if m2:
                        reg = m2.group(1)
                        indent = re.match(r"^\s*", lines[i + k]).group(0)
                        opcode = "const/4" if int(reg[1:]) < 16 else "const/16"
                        lines[i + k] = f"{indent}{opcode} {reg}, 0x0"
                        changed += 1
                        i += k
                        break
        i += 1

    if changed:
        file_path.write_text("\n".join(lines) + "\n", encoding="utf-8")
    return changed


def patch_unlock_content_extension(decompile_dir: Path) -> int:
    """Enable ContentExtension on Global builds by forcing IS_INTERNATIONAL_BUILD=false in updateContentCatcherWhitelist()."""
    total = 0
    f = find_smali_file(decompile_dir, "com/android/server/am/ProcessPolicy.smali")
    targets = [f] if f else find_smali_files_containing(decompile_dir, " updateContentCatcherWhitelist(")
    for target in targets:
        total += _force_international_false_in_method(target, "updateContentCatcherWhitelist")

    print(f"[INFO] [MiuiExtras] Unlock ContentExtension complete ({total} edit(s))")
    return total


def main() -> int:
    parser = argparse.ArgumentParser(description="Optional MIUI/HyperOS miui-services.jar extras")
    parser.add_argument("--dir", required=True, type=Path, help="Decompiled miui-services.jar directory")
    parser.add_argument("--max-freeform", type=int, default=0, help="Max floating windows (e.g. 6)")
    parser.add_argument("--unlock-content-extension", action="store_true", help="Enable ContentExtension on Global ROMs")
    args = parser.parse_args()

    if not args.dir.is_dir():
        print(f"[ERROR] Decompile directory not found: {args.dir}", file=sys.stderr)
        return 1

    if args.max_freeform > 0:
        patch_max_freeform(args.dir, args.max_freeform)
    if args.unlock_content_extension:
        patch_unlock_content_extension(args.dir)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
