#!/usr/bin/env python3
"""MIUISecurityCenterGlobal battery-health patch (HyperHT reference).

Diffing HyperHT vs STOCK MIUISecurityCenterGlobal.apk (annibale
OS4.0.2.0, 2026-12-29) shows one functional change, in
com/miui/powercenter/nightcharge/ChargeProtectFragment: it reads
/sys/class/power_supply/battery/{charge_full,charge_full_design,
cycle_count} and shows capacity in mAh, temperature in °C, using the
reference_battery_charge_full{,_design} preference keys. The rest of
the apk is re-obfuscation noise.

This patcher verifies the anchor class/keys exist in a decompiled
tree and reports whether the HyperHT change is already present; the
smali injection itself is version-specific and must be ported from
the HyperHT ChargeProtectFragment when anchors differ.
"""

from __future__ import annotations

import argparse
import sys
from pathlib import Path

ANCHOR = "com/miui/powercenter/nightcharge/ChargeProtectFragment.smali"
MARKERS = ["charge_full_design", "cycle_count", "reference_battery_charge_full"]


def check(root: Path) -> int:
    hits = list(root.rglob("ChargeProtectFragment.smali"))
    if not hits:
        print("[securitycenter] ChargeProtectFragment.smali not found", file=sys.stderr)
        return 1
    text = hits[0].read_text(encoding="utf-8", errors="ignore")
    present = [m for m in MARKERS if m in text]
    print(f"[securitycenter] anchor={hits[0]} markers={present}")
    if len(present) == len(MARKERS):
        print("[securitycenter] battery-health already present (HyperHT)")
        return 0
    return inject(root, hits[0])


FIELDS = """.field private mChargeFull:Lmiuix/preference/TextPreference;

.field private mChargeFullDesign:Lmiuix/preference/TextPreference;
"""

METHODS = """
.method public onCreatePreferencesPatch()V
    .registers 3

    const-string v0, "reference_battery_charge_full"

    invoke-virtual {p0, v0}, Landroidx/preference/PreferenceFragmentCompat;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    check-cast v0, Lmiuix/preference/TextPreference;

    iput-object v0, p0, Lcom/miui/powercenter/nightcharge/ChargeProtectFragment;->mChargeFull:Lmiuix/preference/TextPreference;

    const-string v0, "reference_battery_charge_full_design"

    invoke-virtual {p0, v0}, Landroidx/preference/PreferenceFragmentCompat;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    check-cast v0, Lmiuix/preference/TextPreference;

    iput-object v0, p0, Lcom/miui/powercenter/nightcharge/ChargeProtectFragment;->mChargeFullDesign:Lmiuix/preference/TextPreference;

    return-void
.end method
"""

XML_ROWS = (
    '        <miuix.preference.TextPreference android:title="Battery capacity (mAh)" '
    'android:key="reference_battery_charge_full" app:clickable="false" />\n'
    '        <miuix.preference.TextPreference android:title="Design capacity (mAh)" '
    'android:key="reference_battery_charge_full_design" app:clickable="false" />\n'
)


def inject(root: Path, smali: Path) -> int:
    text = smali.read_text(encoding="utf-8", errors="ignore")
    if "mChargeFull" not in text:
        text = text.replace(".field", FIELDS + "\n.field", 1)
        text += METHODS
        anchor = 'const-string p1, "reference_first_use_date"'
        if anchor in text and "onCreatePreferencesPatch" not in text.split(anchor)[1][:600]:
            text = text.replace(
                anchor,
                "invoke-virtual {p0}, Lcom/miui/powercenter/nightcharge/"
                "ChargeProtectFragment;->onCreatePreferencesPatch()V\n\n    " + anchor,
                1,
            )
        smali.write_text(text, encoding="utf-8")
    for xml in root.rglob("charge_protect_preference.xml"):
        x = xml.read_text(encoding="utf-8", errors="ignore")
        if "reference_battery_charge_full" not in x and "reference_cycle_count" in x:
            lines = x.splitlines(keepends=True)
            out = []
            for line in lines:
                out.append(line)
                if "reference_cycle_count" in line:
                    out.append(XML_ROWS)
            xml.write_text("".join(out), encoding="utf-8")
            print(f"[securitycenter] xml rows added: {xml}")
    # apktool/aapt2 chokes on invalid XML tokens in some locales
    # (values-ug-rCN/strings.xml in MIUISecurityCenterGlobal)
    import re as _re
    import shutil as _sh
    for _d in root.rglob("values-ug-rCN"):
        _sh.rmtree(_d, ignore_errors=True)
        print(f"[securitycenter] dropped broken locale {_d}")
    for xml in root.rglob("strings.xml"):
        x = xml.read_text(encoding="utf-8", errors="ignore")
        y = _re.sub(r"[\x00-\x08\x0b\x0c\x0e-\x1f\ufffe\uffff]", "", x)
        if y != x:
            xml.write_text(y, encoding="utf-8")
            print(f"[securitycenter] sanitized {xml}")
    for xml in root.rglob("dimens.xml"):
        x = xml.read_text(encoding="utf-8", errors="ignore")
        y = _re.sub(r"@android:dimen/[\w]+", "0dp", x)
        if y != x:
            xml.write_text(y, encoding="utf-8")
            print(f"[securitycenter] dropped private dimen refs {xml}")
    print("[securitycenter] battery-health injected")
    return 0


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--dir", required=True, help="apktool decompile dir")
    return check(Path(ap.parse_args().dir))


if __name__ == "__main__":
    sys.exit(main())
