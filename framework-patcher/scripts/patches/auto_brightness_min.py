#!/usr/bin/env python3
"""Universal Automatic Brightness Minimum Range Controller patcher for MIUI / HyperOS A14-A17+.

Allows configuring minimum auto-brightness floor via Settings.System key `auto_brightnes_min_value`
(requires SettingsHelper in framework.jar, which patcher.sh auto-enables).

Supports:
  - API 35, 36, 37 (Android 15 / 16 / 17): injects AutoBrightnessMinRangeController*.smali,
    appends accessor methods + createMinRangeController() to AutomaticBrightnessController,
    hooks constructor via invoke-direct/range {p0 .. p0}, and updates clampScreenBrightness(F)F.
  - API 34 (Android 14): hooks CustomUpdater$CustomReceiver + updateBrightnessRangeMinimum().
"""

from __future__ import annotations

import argparse
import re
import shutil
import sys
from pathlib import Path

from smali_utils import _iter_method_spans, find_smali_file

ABC_METHODS_A15_PLUS = """
.method private createMinRangeController()V
    .locals 1

    new-instance v0, Lcom/android/server/display/AutoBrightnessMinRangeController;

    invoke-direct {v0, p0}, Lcom/android/server/display/AutoBrightnessMinRangeController;-><init>(Lcom/android/server/display/AutomaticBrightnessController;)V

    return-void
.end method

.method public getBrightnessRangeController()Lcom/android/server/display/BrightnessRangeController;
    .locals 1

    iget-object v0, p0, Lcom/android/server/display/AutomaticBrightnessController;->mBrightnessRangeController:Lcom/android/server/display/BrightnessRangeController;

    return-object v0
.end method

.method public getContext()Landroid/content/Context;
    .locals 1

    iget-object v0, p0, Lcom/android/server/display/AutomaticBrightnessController;->mContext:Landroid/content/Context;

    return-object v0
.end method

.method public getHandler()Landroid/os/Handler;
    .locals 1

    iget-object v0, p0, Lcom/android/server/display/AutomaticBrightnessController;->mHandler:Lcom/android/server/display/AutomaticBrightnessController$AutomaticBrightnessHandler;

    return-object v0
.end method

.method public getScreenBrightnessRangeMaximum()F
    .locals 1

    iget v0, p0, Lcom/android/server/display/AutomaticBrightnessController;->mScreenBrightnessRangeMaximum:F

    return v0
.end method

.method public getScreenBrightnessRangeMinimum()F
    .locals 1

    iget v0, p0, Lcom/android/server/display/AutomaticBrightnessController;->mScreenBrightnessRangeMinimum:F

    return v0
.end method

.method public setScreenBrightnessRangeMinimum(F)V
    .locals 0

    iput p1, p0, Lcom/android/server/display/AutomaticBrightnessController;->mScreenBrightnessRangeMinimum:F

    return-void
.end method
"""

ABC_METHODS_A14 = """
.method private registerUpdater()V
    .locals 2

    const-string v0, "auto_brightnes_min_value"

    invoke-static {}, Landroid/preference/CustomUpdater;->getInstance()Landroid/preference/CustomUpdater;

    move-result-object v1

    invoke-virtual {v1, p0, v0}, Landroid/preference/CustomUpdater;->addCustomReceiver(Landroid/preference/CustomUpdater$CustomReceiver;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/android/server/display/AutomaticBrightnessController;->onCustomChanged(Ljava/lang/String;)V

    return-void
.end method

.method private updateBrightnessRangeMinimum()V
    .locals 6

    const/4 v5, 0x1

    const v0, 0x3ab00afe

    const-string v3, "auto_brightnes_min_value"

    invoke-static {v3}, Landroid/preference/SettingsHelper;->getIntofSettings(Ljava/lang/String;)I

    move-result v2

    iput v0, p0, Lcom/android/server/display/AutomaticBrightnessController;->mScreenBrightnessRangeMinimum:F

    const/16 v3, 0xa

    if-le v2, v3, :cond_abm14

    const v3, 0x3a91a2b4

    int-to-float v4, v2

    mul-float v1, v3, v4

    cmpl-float v3, v1, v0

    if-lez v3, :cond_abm14

    iput v1, p0, Lcom/android/server/display/AutomaticBrightnessController;->mScreenBrightnessRangeMinimum:F

    :cond_abm14
    invoke-direct {p0, v5, v5}, Lcom/android/server/display/AutomaticBrightnessController;->updateAutoBrightness(ZZ)V

    return-void
.end method

.method public onCustomChanged(Ljava/lang/String;)V
    .locals 1

    const-string v0, "auto_brightnes_min_value"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_abm_chg

    invoke-direct {p0}, Lcom/android/server/display/AutomaticBrightnessController;->updateBrightnessRangeMinimum()V

    :cond_abm_chg
    return-void
.end method
"""

HBM_METHOD_A14 = """
.method public updateBrightnessMinimum()V
    .locals 5

    const v0, 0x3b301603

    const-string v3, "auto_brightnes_min_value"

    invoke-static {v3}, Landroid/preference/SettingsHelper;->getIntofSettings(Ljava/lang/String;)I

    move-result v2

    iput v0, p0, Lcom/android/server/display/HighBrightnessModeController;->mBrightnessMin:F

    const/16 v3, 0xa

    if-le v2, v3, :cond_hbm14

    const v3, 0x3b11a2b4

    int-to-float v4, v2

    mul-float v1, v3, v4

    cmpl-float v3, v1, v0

    if-lez v3, :cond_hbm14

    iput v1, p0, Lcom/android/server/display/HighBrightnessModeController;->mBrightnessMin:F

    :cond_hbm14
    return-void
.end method
"""


def _hook_abc_init(lines: list[str], call_method: str) -> bool:
    """Insert invoke-direct/range {p0 .. p0}, AutomaticBrightnessController-><call_method>()V before return-void in primary <init>."""
    target_call = f"Lcom/android/server/display/AutomaticBrightnessController;->{call_method}()V"
    if any(target_call in ln for ln in lines):
        return False

    # Find the main <init> constructor (longest parameter list, accepting Context)
    candidates = [
        (s, e, h)
        for s, e, h in _iter_method_spans(lines)
        if " constructor <init>(" in h and "Landroid/content/Context;" in h
    ]
    if not candidates:
        candidates = [(s, e, h) for s, e, h in _iter_method_spans(lines) if " constructor <init>(" in h]
    if not candidates:
        return False

    s, e, _ = max(candidates, key=lambda x: len(x[2]))
    for j in range(e - 1, s, -1):
        if lines[j].strip() == "return-void":
            indent = re.match(r"^\s*", lines[j]).group(0)
            lines.insert(j, f"{indent}invoke-direct/range {{p0 .. p0}}, {target_call}")
            return True
    return False


def _patch_clamp_screen_brightness(lines: list[str], api_level: int) -> bool:
    """Update clampScreenBrightness(F)F to use mScreenBrightnessRangeMinimum."""
    spans = [
        (s, e, h)
        for s, e, h in _iter_method_spans(lines)
        if " clampScreenBrightness(F)F" in h
    ]
    if not spans:
        return False

    s, e, _ = spans[0]
    body_text = "\n".join(lines[s + 1 : e])
    if "->mScreenBrightnessRangeMinimum:F" in body_text:
        return False

    if api_level == 34:
        new_body = [
            "    .locals 2",
            "",
            "    iget v0, p0, Lcom/android/server/display/AutomaticBrightnessController;->mScreenBrightnessRangeMinimum:F",
            "    iget-object v1, p0, Lcom/android/server/display/AutomaticBrightnessController;->mHbmController:Lcom/android/server/display/HighBrightnessModeController;",
            "    invoke-virtual {v1}, Lcom/android/server/display/HighBrightnessModeController;->getCurrentBrightnessMin()F",
            "    move-result v1",
            "    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F",
            "    move-result v0",
            "    iget-object v1, p0, Lcom/android/server/display/AutomaticBrightnessController;->mHbmController:Lcom/android/server/display/HighBrightnessModeController;",
            "    invoke-virtual {v1}, Lcom/android/server/display/HighBrightnessModeController;->getCurrentBrightnessMax()F",
            "    move-result v1",
            "    invoke-static {p1, v0, v1}, Landroid/util/MathUtils;->constrain(FFF)F",
            "    move-result v0",
            "    return v0",
        ]
        lines[s + 1 : e] = new_body
        return True

    # API 35/36/37: replace min-brightness fetch block with iget vX, p0, ...->mScreenBrightnessRangeMinimum:F
    for i in range(s + 1, e):
        st = lines[i].strip()
        is_a35_36 = "->mBrightnessRangeController:Lcom/android/server/display/BrightnessRangeController;" in st
        is_a37 = "->getMinBrightness()F" in st
        if is_a35_36 or is_a37:
            for k in range(i + 1, min(i + 8, e)):
                m_mv = re.match(r"^(\s*)move-result\s+([vp]\d+)\s*$", lines[k])
                if m_mv:
                    # For A35/36, make sure it's getCurrentBrightnessMin (not Max!)
                    if is_a35_36 and "getCurrentBrightnessMin()F" not in "\n".join(lines[i:k]):
                        break
                    indent, reg = m_mv.group(1), m_mv.group(2)
                    lines[i : k + 1] = [
                        f"{indent}iget {reg}, p0, Lcom/android/server/display/AutomaticBrightnessController;->mScreenBrightnessRangeMinimum:F"
                    ]
                    return True
    return False


def patch_services(decompile_dir: Path, api_level: int, pack_dir: Path) -> int:
    if api_level < 34:
        print(f"[WARN] [AutoBrightnessMin] API {api_level} (< 34) is not supported — skipping")
        return 0

    total = 0
    print(f"[INFO] [AutoBrightnessMin] Patching services.jar (API {api_level})...")

    abc = find_smali_file(decompile_dir, "com/android/server/display/AutomaticBrightnessController.smali")
    if not abc:
        print("[WARN] [AutoBrightnessMin] AutomaticBrightnessController.smali not found")
        return 0

    if api_level == 34:
        # API 34: HighBrightnessModeController + CustomUpdater$CustomReceiver
        hbm = find_smali_file(decompile_dir, "com/android/server/display/HighBrightnessModeController.smali")
        if hbm:
            hbm_txt = hbm.read_text(encoding="utf-8", errors="ignore")
            if "updateBrightnessMinimum()V" not in hbm_txt:
                hbm.write_text(hbm_txt.rstrip() + "\n" + HBM_METHOD_A14, encoding="utf-8")
                total += 1

        abc_txt = abc.read_text(encoding="utf-8", errors="ignore")
        lines = abc_txt.splitlines()
        iface = ".implements Landroid/preference/CustomUpdater$CustomReceiver;"
        if iface not in abc_txt:
            for idx, ln in enumerate(lines):
                if ln.strip().startswith(".super "):
                    lines.insert(idx + 1, iface)
                    total += 1
                    break
        if _hook_abc_init(lines, "registerUpdater"):
            total += 1
        if _patch_clamp_screen_brightness(lines, 34):
            total += 1
        if "private registerUpdater()V" not in abc_txt:
            lines.extend(ABC_METHODS_A14.splitlines())
            total += 1
        if total:
            abc.write_text("\n".join(lines) + "\n", encoding="utf-8")
    else:
        # API 35 / 36 / 37: copy AutoBrightnessMinRangeController*.smali into same smali root as ABC
        if not pack_dir.is_dir():
            raise FileNotFoundError(f"AutoBrightnessMin smali pack not found at: {pack_dir}")

        if not find_smali_file(decompile_dir, "com/android/server/display/AutoBrightnessMinRangeController.smali"):
            # Place into same smali_classesN root as AutomaticBrightnessController
            target_root = abc.parents[4]  # .../smali_classesX
            copied = 0
            for src in sorted(pack_dir.rglob("*.smali")):
                rel = src.relative_to(pack_dir)
                dst = target_root / rel
                dst.parent.mkdir(parents=True, exist_ok=True)
                shutil.copy2(src, dst)
                copied += 1
            print(f"[INFO]   ✓ Copied {copied} AutoBrightnessMinRangeController smali file(s) to {target_root.name}")
            total += copied

        abc_txt = abc.read_text(encoding="utf-8", errors="ignore")
        lines = abc_txt.splitlines()
        abc_edits = 0
        if _hook_abc_init(lines, "createMinRangeController"):
            abc_edits += 1
        if _patch_clamp_screen_brightness(lines, api_level):
            abc_edits += 1
        if "private createMinRangeController()V" not in abc_txt:
            lines.extend(ABC_METHODS_A15_PLUS.splitlines())
            abc_edits += 1
        if abc_edits:
            abc.write_text("\n".join(lines) + "\n", encoding="utf-8")
            print(f"[INFO]   ✓ Patched AutomaticBrightnessController.smali ({abc_edits} edit(s))")
            total += abc_edits

    print(f"[INFO] [AutoBrightnessMin] services.jar complete ({total} edit(s))")
    return total


def main() -> int:
    parser = argparse.ArgumentParser(description="MIUI/HyperOS A14-A17+ Automatic Brightness Min Patcher")
    parser.add_argument("--dir", required=True, type=Path)
    parser.add_argument("--api", required=True, type=int)
    parser.add_argument(
        "--pack-dir",
        type=Path,
        default=Path(__file__).resolve().parent.parent.parent / "templates" / "smali-packs" / "automatic_brightness_min",
    )
    args = parser.parse_args()

    if not args.dir.is_dir():
        print(f"[ERROR] Decompile directory not found: {args.dir}", file=sys.stderr)
        return 1

    patch_services(args.dir, args.api, args.pack_dir)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
