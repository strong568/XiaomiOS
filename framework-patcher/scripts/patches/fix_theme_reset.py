#!/usr/bin/env python3
"""Universal Xiaomi MIUI / HyperOS Theme & Font Auto-Reset Fix (Android 12-17+, Global & CN).

Prevents MIUI / HyperOS periodic DRM validation from resetting third-party / .mtz themes
and custom fonts back to stock default, using 4 defense-in-depth layers (no class deletion,
so zero NoClassDefFoundError risk on HyperOS 1/2/3/4):

  miui-services.jar:
    1. ActivityManagerServiceImpl (and any caller): register-agnostically strips
       Lmiui/drm/DrmBroadcast;->getInstance(...) + broadcast()V invocation.

  miui-framework.jar:
    2. miui/drm/DrmBroadcast.broadcast()V -> return-void (blocks CHECK_TIME_UP / CYCLE_CHECK alarm).
    3. miui/drm/ThemeReceiver.onReceive(...)V -> return-void, validateTheme(...)Z -> true,
       and ThemeReceiver$ValidateThemeTask.doInBackground(...) -> return null (blocks restoreDefault).
    4. miui/drm/DrmManager.isLegal(...) -> DrmResult.DRM_SUCCESS and isPermanentRights(...) -> true.
"""

from __future__ import annotations

import argparse
import re
import sys
from pathlib import Path

from smali_utils import (
    _is_abstract_or_native,
    _iter_method_spans,
    find_smali_file,
    find_smali_files_containing,
    force_method_return_const,
    force_method_return_void,
)


def _force_method_return_null(file_path: Path, method_name: str) -> int:
    """Replace concrete object-returning methods matching `method_name` to return null."""
    lines = file_path.read_text(encoding="utf-8", errors="ignore").splitlines()
    spans = [
        (s, e, h)
        for s, e, h in _iter_method_spans(lines)
        if re.search(rf"\s{re.escape(method_name)}\(", h)
        and not _is_abstract_or_native(h)
        and (")L" in h or ")[" in h)
    ]
    if not spans:
        return 0

    changed = 0
    for s, e, _ in reversed(spans):
        new_body = [
            "    .locals 1",
            "",
            "    const/4 v0, 0x0",
            "",
            "    return-object v0",
        ]
        if lines[s + 1 : e] != new_body:
            lines[s + 1 : e] = new_body
            changed += 1

    if changed:
        file_path.write_text("\n".join(lines) + "\n", encoding="utf-8")
    return changed


def _force_drm_is_legal_success(file_path: Path) -> int:
    """Force all concrete DrmManager.isLegal(...)Lmiui/drm/DrmManager$DrmResult; methods to DRM_SUCCESS."""
    lines = file_path.read_text(encoding="utf-8", errors="ignore").splitlines()
    spans = [
        (s, e, h)
        for s, e, h in _iter_method_spans(lines)
        if re.search(r"\sisLegal\(", h)
        and ")Lmiui/drm/DrmManager$DrmResult;" in h
        and not _is_abstract_or_native(h)
    ]
    if not spans:
        return 0

    changed = 0
    for s, e, _ in reversed(spans):
        new_body = [
            "    .locals 1",
            "",
            "    sget-object v0, Lmiui/drm/DrmManager$DrmResult;->DRM_SUCCESS:Lmiui/drm/DrmManager$DrmResult;",
            "",
            "    return-object v0",
        ]
        if lines[s + 1 : e] != new_body:
            lines[s + 1 : e] = new_body
            changed += 1

    if changed:
        file_path.write_text("\n".join(lines) + "\n", encoding="utf-8")
    return changed


def _strip_drm_broadcast_calls(file_path: Path) -> int:
    """Register-agnostically remove DrmBroadcast.getInstance(...) -> broadcast()V call sequences."""
    lines = file_path.read_text(encoding="utf-8", errors="ignore").splitlines()
    removed = 0
    out: list[str] = []
    i = 0
    n = len(lines)

    while i < n:
        st = lines[i].strip()
        if (
            st.startswith("invoke-static")
            and "Lmiui/drm/DrmBroadcast;->getInstance(Landroid/content/Context;)Lmiui/drm/DrmBroadcast;" in st
        ):
            # Look ahead within a tight window for move-result-object <reg> and invoke-virtual {<reg>}, ...->broadcast()V
            move_idx = None
            move_reg = None
            bcast_idx = None
            for k in range(i + 1, min(i + 10, n)):
                sk = lines[k].strip()
                if not sk or sk.startswith(".") or sk.startswith("#"):
                    continue
                if move_idx is None:
                    m_mv = re.match(r"^move-result-object\s+([vp]\d+)$", sk)
                    if m_mv:
                        move_idx = k
                        move_reg = m_mv.group(1)
                        continue
                    break
                else:
                    if (
                        sk.startswith("invoke-virtual")
                        and f"{{{move_reg}}}" in sk
                        and "Lmiui/drm/DrmBroadcast;->broadcast()V" in sk
                    ):
                        bcast_idx = k
                    break

            if bcast_idx is not None:
                # Skip getInstance, move-result-object, and broadcast (preserving any metadata lines in between)
                skip_set = {i, move_idx, bcast_idx}
                for j in range(i, bcast_idx + 1):
                    if j not in skip_set:
                        out.append(lines[j])
                removed += 1
                i = bcast_idx + 1
                continue

        # Also handle standalone broadcast()V if already decoupled
        if st.startswith("invoke-virtual") and "Lmiui/drm/DrmBroadcast;->broadcast()V" in st:
            removed += 1
            i += 1
            continue

        out.append(lines[i])
        i += 1

    if removed:
        file_path.write_text("\n".join(out) + "\n", encoding="utf-8")
    return removed


def patch_miui_services(decompile_dir: Path) -> int:
    total = 0
    print("[INFO] [ThemeResetFix] Patching miui-services.jar...")

    callers = find_smali_files_containing(decompile_dir, "Lmiui/drm/DrmBroadcast;->broadcast()V")
    for f in callers:
        n = _strip_drm_broadcast_calls(f)
        if n:
            print(f"[INFO]   ✓ {f.name}: stripped {n} DrmBroadcast.broadcast() call(s)")
            total += n

    print(f"[INFO] [ThemeResetFix] miui-services.jar complete ({total} edit(s))")
    return total


def patch_miui_framework(decompile_dir: Path) -> int:
    total = 0
    print("[INFO] [ThemeResetFix] Patching miui-framework.jar...")

    # 1. Neutralize DrmBroadcast.broadcast()V
    drm_bcast = find_smali_file(decompile_dir, "miui/drm/DrmBroadcast.smali")
    if drm_bcast:
        n = force_method_return_void(drm_bcast, "broadcast")
        if n:
            print(f"[INFO]   ✓ DrmBroadcast.broadcast() neutralized ({n})")
            total += n

    # 2. Neutralize ThemeReceiver.onReceive()V and validateTheme()Z
    receiver = find_smali_file(decompile_dir, "miui/drm/ThemeReceiver.smali")
    if receiver:
        n1 = force_method_return_void(receiver, "onReceive")
        n2 = force_method_return_const(receiver, "validateTheme", 1)
        if n1:
            print(f"[INFO]   ✓ ThemeReceiver.onReceive() neutralized ({n1})")
            total += n1
        if n2:
            print(f"[INFO]   ✓ ThemeReceiver.validateTheme() forced true ({n2})")
            total += n2

    # 3. Neutralize ThemeReceiver$ValidateThemeTask.doInBackground()
    validate_task = find_smali_file(decompile_dir, "miui/drm/ThemeReceiver$ValidateThemeTask.smali")
    if validate_task:
        n = _force_method_return_null(validate_task, "doInBackground")
        if n:
            print(f"[INFO]   ✓ ThemeReceiver$ValidateThemeTask.doInBackground() neutralized ({n})")
            total += n

    # 4. Force DrmManager.isLegal(...) -> DRM_SUCCESS and isPermanentRights(...) -> true
    drm_mgr = find_smali_file(decompile_dir, "miui/drm/DrmManager.smali")
    if drm_mgr:
        n1 = _force_drm_is_legal_success(drm_mgr)
        n2 = force_method_return_const(drm_mgr, "isPermanentRights", 1)
        if n1:
            print(f"[INFO]   ✓ DrmManager.isLegal() forced DRM_SUCCESS ({n1} overload(s))")
            total += n1
        if n2:
            print(f"[INFO]   ✓ DrmManager.isPermanentRights() forced true ({n2} overload(s))")
            total += n2

    print(f"[INFO] [ThemeResetFix] miui-framework.jar complete ({total} edit(s))")
    return total


def main() -> int:
    parser = argparse.ArgumentParser(description="MIUI/HyperOS A12-A17+ Theme & Font Auto-Reset Fix")
    parser.add_argument("--target", required=True, choices=["miui-framework", "miui-services"])
    parser.add_argument("--dir", required=True, type=Path)
    args = parser.parse_args()

    if not args.dir.is_dir():
        print(f"[ERROR] Decompile directory not found: {args.dir}", file=sys.stderr)
        return 1

    if args.target == "miui-framework":
        patch_miui_framework(args.dir)
    else:
        patch_miui_services(args.dir)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
