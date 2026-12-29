#!/usr/bin/env python3
"""Universal Allow All Rotations (360° / 180° screen rotation) patcher for MIUI / HyperOS A12-A17+.

  framework.jar:
    - RotationPolicy.areAllRotationsAllowed(Context)Z reads Settings.System "allow_all_rotations"
      (falling back to the ROM's own config_allowAllRotations bool resource ID if present, else 1).
  services.jar:
    - DisplayRotation delegates its config_allowAllRotations check to RotationPolicy.areAllRotationsAllowed(Context)Z.
    - DisplayRotation$SettingsObserver observes "allow_all_rotations" and refreshes rotation state on change.
"""

from __future__ import annotations

import argparse
import re
import sys
from pathlib import Path

from smali_utils import _iter_method_spans, find_smali_file


def patch_framework(decompile_dir: Path) -> int:
    print("[INFO] [AllowAllRotations] Patching framework.jar (RotationPolicy)...")
    rp = find_smali_file(decompile_dir, "com/android/internal/view/RotationPolicy.smali")
    if not rp:
        print("[WARN] [AllowAllRotations] RotationPolicy.smali not found")
        return 0

    text = rp.read_text(encoding="utf-8", errors="ignore")
    if '"allow_all_rotations"' in text:
        print("[INFO] [AllowAllRotations] RotationPolicy already patched")
        return 0

    lines = text.splitlines()
    spans = [
        (s, e, h)
        for s, e, h in _iter_method_spans(lines)
        if " areAllRotationsAllowed(Landroid/content/Context;)Z" in h
    ]
    if not spans:
        print("[WARN] [AllowAllRotations] areAllRotationsAllowed(Context)Z not found")
        return 0

    s, e, _ = spans[0]
    orig_body = "\n".join(lines[s + 1 : e])
    # Extract this ROM's own R.bool.config_allowAllRotations hex resource ID if present
    m_res = re.search(r"const(?:/high16)?\s+[vp]\d+,\s*(0x[0-9a-fA-F]+)", orig_body)
    if m_res:
        res_id = m_res.group(1)
        default_block = [
            "    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;",
            "    move-result-object v1",
            f"    const v2, {res_id}",
            "    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getBoolean(I)Z",
            "    move-result v1",
        ]
    else:
        default_block = ["    const/4 v1, 0x1"]

    new_body = [
        "    .locals 4",
        "",
        "    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;",
        "    move-result-object v0",
        *default_block,
        "    const/4 v2, -0x2",
        "    const-string v3, \"allow_all_rotations\"",
        "    invoke-static {v0, v3, v1, v2}, Landroid/provider/Settings$System;->getIntForUser(Landroid/content/ContentResolver;Ljava/lang/String;II)I",
        "    move-result v0",
        "    if-eqz v0, :cond_aar_off",
        "    const/4 v0, 0x1",
        "    return v0",
        "    :cond_aar_off",
        "    const/4 v0, 0x0",
        "    return v0",
    ]
    lines[s + 1 : e] = new_body
    rp.write_text("\n".join(lines) + "\n", encoding="utf-8")
    print("[INFO]   ✓ RotationPolicy.areAllRotationsAllowed patched (reads Settings.System allow_all_rotations)")
    return 1


def patch_services(decompile_dir: Path) -> int:
    total = 0
    print("[INFO] [AllowAllRotations] Patching services.jar (DisplayRotation)...")

    dr = find_smali_file(decompile_dir, "com/android/server/wm/DisplayRotation.smali")
    has_reset_method = False
    if dr:
        text = dr.read_text(encoding="utf-8", errors="ignore")
        has_reset_method = "->resetAllowAllRotations()V" in text or " resetAllowAllRotations()V" in text
        if "RotationPolicy;->areAllRotationsAllowed(Landroid/content/Context;)Z" not in text:
            lines = text.splitlines()
            changed = 0
            i = 0
            while i < len(lines):
                m_res = re.match(
                    r"^(\s*)invoke-virtual\s+\{([vp]\d+)\},\s*Landroid/content/Context;->getResources\(\)Landroid/content/res/Resources;\s*$",
                    lines[i],
                )
                if m_res:
                    indent, ctx_reg = m_res.group(1), m_res.group(2)
                    # Look ahead within 12 lines for getBoolean(I)Z followed by move-result -> mAllowAllRotations
                    end_idx = None
                    for k in range(i + 1, min(i + 15, len(lines))):
                        if "Landroid/content/res/Resources;->getBoolean(I)Z" in lines[k]:
                            # Verify this is the mAllowAllRotations block (within next 8 lines)
                            window = "\n".join(lines[k : min(k + 10, len(lines))])
                            if "mAllowAllRotations" in window or "AllowAllRotations" in "\n".join(lines[max(0, i - 10) : i + 1]):
                                end_idx = k
                                break
                    if end_idx is not None:
                        lines[i : end_idx + 1] = [
                            f"{indent}invoke-static {{{ctx_reg}}}, Lcom/android/internal/view/RotationPolicy;->areAllRotationsAllowed(Landroid/content/Context;)Z"
                        ]
                        changed += 1
                        continue
                i += 1
            if changed:
                dr.write_text("\n".join(lines) + "\n", encoding="utf-8")
                print(f"[INFO]   ✓ DisplayRotation.smali: delegated allowAllRotations check to RotationPolicy ({changed})")
                total += changed

    obs = find_smali_file(decompile_dir, "com/android/server/wm/DisplayRotation$SettingsObserver.smali")
    if obs:
        obs_text = obs.read_text(encoding="utf-8", errors="ignore")
        obs_lines = obs_text.splitlines()
        obs_changed = 0

        # 1. Register ContentObserver for "allow_all_rotations" inside observe()
        if '"allow_all_rotations"' not in obs_text:
            for i, ln in enumerate(obs_lines):
                m_reg = re.match(
                    r"^(\s*)invoke-virtual\s+\{([vp]\d+),\s*([vp]\d+),\s*([vp]\d+),\s*p0,\s*([vp]\d+)\},\s*Landroid/content/ContentResolver;->registerContentObserver\(Landroid/net/Uri;ZLandroid/database/ContentObserver;I\)V\s*$",
                    ln,
                )
                if m_reg:
                    indent, cr_reg, uri_reg, notify_reg, user_reg = (
                        m_reg.group(1),
                        m_reg.group(2),
                        m_reg.group(3),
                        m_reg.group(4),
                        m_reg.group(5),
                    )
                    block = [
                        f'{indent}const-string {uri_reg}, "allow_all_rotations"',
                        f"{indent}invoke-static {{{uri_reg}}}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;",
                        f"{indent}move-result-object {uri_reg}",
                        f"{indent}invoke-virtual {{{cr_reg}, {uri_reg}, {notify_reg}, p0, {user_reg}}}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;I)V",
                    ]
                    for offset, b_ln in enumerate(block):
                        obs_lines.insert(i + 1 + offset, b_ln)
                    obs_changed += 1
                    break

        # 2. Refresh allowAllRotations in onChange(Z)V if resetAllowAllRotations() exists on DisplayRotation
        if has_reset_method and "->resetAllowAllRotations()V" not in "\n".join(obs_lines):
            for s, e, h in _iter_method_spans(obs_lines):
                if " onChange(Z)V" in h:
                    # Insert right before return-void
                    for j in range(e - 1, s, -1):
                        if obs_lines[j].strip() == "return-void":
                            indent = re.match(r"^\s*", obs_lines[j]).group(0)
                            # Ensure at least 1 local register
                            for k in range(s + 1, min(s + 10, e)):
                                m_l = re.match(r"^(\s*)\.(locals|registers)\s+(\d+)\s*$", obs_lines[k])
                                if m_l:
                                    cnt = int(m_l.group(3))
                                    if m_l.group(2) == "locals" and cnt < 1:
                                        obs_lines[k] = f"{m_l.group(1)}.locals 1"
                                    elif m_l.group(2) == "registers" and cnt < 3:
                                        obs_lines[k] = f"{m_l.group(1)}.registers 3"
                                    break
                            obs_lines.insert(
                                j,
                                f"{indent}invoke-virtual {{v0}}, Lcom/android/server/wm/DisplayRotation;->resetAllowAllRotations()V",
                            )
                            obs_lines.insert(
                                j,
                                f"{indent}iget-object v0, p0, Lcom/android/server/wm/DisplayRotation$SettingsObserver;->this$0:Lcom/android/server/wm/DisplayRotation;",
                            )
                            obs_changed += 1
                            break
                    break

        if obs_changed:
            obs.write_text("\n".join(obs_lines) + "\n", encoding="utf-8")
            print(f"[INFO]   ✓ DisplayRotation$SettingsObserver.smali: registered allow_all_rotations observer ({obs_changed})")
            total += obs_changed

    print(f"[INFO] [AllowAllRotations] services.jar complete ({total} edit(s))")
    return total


def main() -> int:
    parser = argparse.ArgumentParser(description="MIUI/HyperOS A12-A17+ Allow All Rotations Patcher")
    parser.add_argument("--target", required=True, choices=["framework", "services"])
    parser.add_argument("--dir", required=True, type=Path)
    args = parser.parse_args()

    if not args.dir.is_dir():
        print(f"[ERROR] Decompile directory not found: {args.dir}", file=sys.stderr)
        return 1

    if args.target == "framework":
        patch_framework(args.dir)
    else:
        patch_services(args.dir)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
