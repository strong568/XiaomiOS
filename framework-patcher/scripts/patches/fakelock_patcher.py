#!/usr/bin/env python3
"""
Idempotent SELinux CIL + file_contexts patcher and /system staging helper for fakelock.

Patches:
  - /system/etc/selinux/plat_sepolicy.cil
  - /system/etc/selinux/plat_file_contexts

NOTE on Treble precompiled_sepolicy:
  When /system/etc/selinux/plat_sepolicy.cil changes, its SHA-256 no longer matches
  vendor/odm's precompiled_sepolicy.plat_sepolicy_and_mapping.sha256, so Android's
  init automatically recompiles the split CIL policies with `/system/bin/secilc ... -N`
  at boot (neverallow checks are disabled at boot time by `-N`).
"""

from __future__ import annotations

import argparse
import shutil
import sys
from pathlib import Path

FAKELOCK_BEGIN = "; === BEGIN fakelock ==="
FAKELOCK_END = "; === END fakelock ==="

FAKELOCK_BIN_PATH = "/system/bin/fakelock"
FAKELOCK_EXEC_TYPE = "fakelock_exec"
FAKELOCK_DOMAIN_TYPE = "fakelock"

FAKELOCK_CIL_RULES: tuple[str, ...] = (
    FAKELOCK_BEGIN,
    f"(type {FAKELOCK_DOMAIN_TYPE})",
    f"(type {FAKELOCK_EXEC_TYPE})",
    f"(roletype object_r {FAKELOCK_DOMAIN_TYPE})",
    f"(roletype object_r {FAKELOCK_EXEC_TYPE})",
    f"(typeattributeset domain ({FAKELOCK_DOMAIN_TYPE}))",
    f"(typeattributeset coredomain ({FAKELOCK_DOMAIN_TYPE}))",
    f"(typeattributeset mlstrustedsubject ({FAKELOCK_DOMAIN_TYPE}))",
    f"(typeattributeset file_type ({FAKELOCK_EXEC_TYPE}))",
    f"(typeattributeset exec_type ({FAKELOCK_EXEC_TYPE}))",
    f"(typeattributeset system_file_type ({FAKELOCK_EXEC_TYPE}))",
    f"(allow init {FAKELOCK_EXEC_TYPE} (file (getattr map open read execute)))",
    f"(allow init {FAKELOCK_DOMAIN_TYPE} (process (transition noatsecure rlimitinh siginh)))",
    f"(allow {FAKELOCK_DOMAIN_TYPE} {FAKELOCK_EXEC_TYPE} (file (entrypoint getattr map open read execute)))",
    f"(allow {FAKELOCK_DOMAIN_TYPE} init (process (sigchld)))",
    f"(allow {FAKELOCK_DOMAIN_TYPE} self (capability (dac_override dac_read_search)))",
    f"(allow {FAKELOCK_DOMAIN_TYPE} device (dir (search)))",
    f"(allow {FAKELOCK_DOMAIN_TYPE} properties_device (dir (getattr open read search)))",
    f"(allow {FAKELOCK_DOMAIN_TYPE} properties_serial (file (getattr open read write map)))",
    f"(allow {FAKELOCK_DOMAIN_TYPE} property_type (file (getattr open read write map)))",
    f"(allow {FAKELOCK_DOMAIN_TYPE} system_file (dir (search)))",
    f"(allow {FAKELOCK_DOMAIN_TYPE} system_file (file (getattr open read)))",
    FAKELOCK_END,
)

FAKELOCK_FC_LINE = f"{FAKELOCK_BIN_PATH} u:object_r:{FAKELOCK_EXEC_TYPE}:s0"


def _strip_existing_block(lines: list[str]) -> list[str]:
    out: list[str] = []
    inside = False
    for line in lines:
        stripped = line.strip()
        if stripped == FAKELOCK_BEGIN:
            inside = True
            continue
        if stripped == FAKELOCK_END:
            inside = False
            continue
        if not inside:
            out.append(line)
    return out


def patch_plat_sepolicy_cil(cil_in: Path, cil_out: Path) -> int:
    """Append or update the fakelock SELinux CIL block in plat_sepolicy.cil (idempotent)."""
    raw = cil_in.read_text(encoding="utf-8", errors="ignore")
    orig_lines = raw.splitlines()
    base_lines = _strip_existing_block(orig_lines)

    # Preserve clean spacing before appending our block.
    while base_lines and base_lines[-1] == "":
        base_lines.pop()

    new_lines = base_lines + ([""] if base_lines else []) + list(FAKELOCK_CIL_RULES)
    new_text = "\n".join(new_lines) + "\n"

    changed = 0 if (raw == new_text) else 1
    cil_out.parent.mkdir(parents=True, exist_ok=True)
    cil_out.write_text(new_text, encoding="utf-8")
    return changed


def patch_plat_file_contexts(fc_in: Path, fc_out: Path) -> int:
    """Ensure /system/bin/fakelock entry exists in plat_file_contexts (idempotent)."""
    raw = fc_in.read_text(encoding="utf-8", errors="ignore")
    lines = raw.splitlines()
    changed = 0
    found = False

    for i, line in enumerate(lines):
        stripped = line.strip()
        if not stripped or stripped.startswith("#"):
            continue
        if stripped.split(None, 1)[0] == FAKELOCK_BIN_PATH:
            found = True
            if stripped != FAKELOCK_FC_LINE:
                lines[i] = FAKELOCK_FC_LINE
                changed = 1
            break

    if not found:
        while lines and lines[-1] == "":
            lines.pop()
        lines.append(FAKELOCK_FC_LINE)
        changed = 1

    new_text = "\n".join(lines) + "\n"
    fc_out.parent.mkdir(parents=True, exist_ok=True)
    fc_out.write_text(new_text, encoding="utf-8")
    return changed


def stage_system_tree(
    stage_dir: Path,
    binary_path: Path,
    rc_path: Path,
    cil_in: Path | None = None,
    fc_in: Path | None = None,
    conf_path: Path | None = None,
) -> list[str]:
    """Assemble a ready-to-merge /system overlay directory."""
    if not binary_path.is_file():
        raise FileNotFoundError(f"fakelock binary not found: {binary_path}")
    if not rc_path.is_file():
        raise FileNotFoundError(f"fakelock.rc not found: {rc_path}")

    placed: list[str] = []

    dst_bin = stage_dir / "system" / "bin" / "fakelock"
    dst_bin.parent.mkdir(parents=True, exist_ok=True)
    shutil.copy2(binary_path, dst_bin)
    dst_bin.chmod(0o755)
    placed.append(str(dst_bin))

    dst_rc = stage_dir / "system" / "etc" / "init" / "fakelock.rc"
    dst_rc.parent.mkdir(parents=True, exist_ok=True)
    shutil.copy2(rc_path, dst_rc)
    dst_rc.chmod(0o644)
    placed.append(str(dst_rc))

    if conf_path is not None:
        if not conf_path.is_file():
            raise FileNotFoundError(f"fakelock.conf not found: {conf_path}")
        dst_conf = stage_dir / "system" / "etc" / "fakelock.conf"
        dst_conf.parent.mkdir(parents=True, exist_ok=True)
        shutil.copy2(conf_path, dst_conf)
        dst_conf.chmod(0o644)
        placed.append(str(dst_conf))

    if cil_in is not None:
        dst_cil = stage_dir / "system" / "etc" / "selinux" / "plat_sepolicy.cil"
        patch_plat_sepolicy_cil(cil_in, dst_cil)
        dst_cil.chmod(0o644)
        placed.append(str(dst_cil))

    if fc_in is not None:
        dst_fc = stage_dir / "system" / "etc" / "selinux" / "plat_file_contexts"
        patch_plat_file_contexts(fc_in, dst_fc)
        dst_fc.chmod(0o644)
        placed.append(str(dst_fc))

    return placed


def main(argv: list[str] | None = None) -> int:
    repo_root = Path(__file__).resolve().parents[2]
    parser = argparse.ArgumentParser(description="Patch SELinux CIL/file_contexts and stage fakelock /system files.")
    parser.add_argument("--cil-in", type=Path, help="Input plat_sepolicy.cil")
    parser.add_argument("--cil-out", type=Path, help="Output plat_sepolicy.cil")
    parser.add_argument("--fc-in", type=Path, help="Input plat_file_contexts")
    parser.add_argument("--fc-out", type=Path, help="Output plat_file_contexts")
    parser.add_argument("--stage-dir", type=Path, help="Assemble complete system/ overlay into this directory")
    parser.add_argument("--binary", type=Path, default=repo_root / "tools" / "fakelock" / "out" / "fakelock")
    parser.add_argument("--rc", type=Path, default=repo_root / "templates" / "fakelock" / "fakelock.rc")
    parser.add_argument("--include-conf", action="store_true", help="Include sample /system/etc/fakelock.conf")
    parser.add_argument("--conf", type=Path, default=repo_root / "templates" / "fakelock" / "fakelock.conf")
    args = parser.parse_args(argv)

    did_work = False

    if args.stage_dir:
        placed = stage_system_tree(
            stage_dir=args.stage_dir,
            binary_path=args.binary,
            rc_path=args.rc,
            cil_in=args.cil_in,
            fc_in=args.fc_in,
            conf_path=args.conf if args.include_conf else None,
        )
        for p in placed:
            print(f"[INFO] [fakelock] staged {p}")
        did_work = True
    else:
        if args.cil_in or args.cil_out:
            if not (args.cil_in and args.cil_out):
                parser.error("--cil-in and --cil-out must be provided together")
            changed = patch_plat_sepolicy_cil(args.cil_in, args.cil_out)
            print(f"[INFO] [fakelock] plat_sepolicy.cil patched (changed={changed})")
            did_work = True
        if args.fc_in or args.fc_out:
            if not (args.fc_in and args.fc_out):
                parser.error("--fc-in and --fc-out must be provided together")
            changed = patch_plat_file_contexts(args.fc_in, args.fc_out)
            print(f"[INFO] [fakelock] plat_file_contexts patched (changed={changed})")
            did_work = True

    if not did_work:
        parser.print_help()
        return 2
    return 0


if __name__ == "__main__":
    sys.exit(main())
