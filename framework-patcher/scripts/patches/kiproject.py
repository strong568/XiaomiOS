#!/usr/bin/env python3
"""Kiproject (ProjectKi) framework patcher.

Replicates the hook set observed in kiproject OS4.0.8.0.XFRMIXM vs the
hongkong_global donor: KiHooks in framework.jar hooking
SystemProperties.get*, ApplicationPackageManager.hasSystemFeature,
Instrumentation.newApplication and Settings Global/Secure getStringForUser.
Spoof bootloader (locked/green), Pixel XL for Google Photos, hide dev
settings. Toggles: persist.sys.ki.spoofbl / .photos / .hidedev (default on,
set 0 to disable). Keybox is not bundled; use Kaorios/NFR/PifManager for
attestation if Strong Integrity is required.
"""
from __future__ import annotations
import argparse, re, shutil, sys
from pathlib import Path
sys.path.insert(0, str(Path(__file__).parent))
from smali_utils import find_smali_file

GUARD = "# [kiproject-patched]"

def _method_span(lines, sig):
    for i, line in enumerate(lines):
        if line.strip().startswith(".method ") and sig in line:
            for j in range(i + 1, len(lines)):
                if lines[j].strip().startswith(".end method"):
                    return i, j
    return None

def _insert_at(lines, start, end):
    idx = start + 1
    while idx < end:
        s = lines[idx].strip()
        if s.startswith((".registers", ".locals", ".param", ".annotation", ".end annotation")) or s == "":
            idx += 1
            continue
        break
    return idx

def _patch_method(path, sig, snippet):
    if not path or not Path(path).is_file():
        return 0
    lines = Path(path).read_text(encoding="utf-8", errors="ignore").splitlines()
    span = _method_span(lines, sig)
    if not span:
        return 0
    start, end = span
    body = "\n".join(lines[start:end])
    if GUARD in body or "Lcom/projectki/KiHooks;" in body:
        return 0
    at = _insert_at(lines, start, end)
    block = [f"    {GUARD}"] + snippet.rstrip("\n").splitlines() + [""]
    lines[at:at] = block
    Path(path).write_text("\n".join(lines) + "\n", encoding="utf-8")
    return 1

def _ret_obj(call, label):
    return f"""    invoke-static {{p0}}, Lcom/projectki/KiHooks;->{call}
    move-result-object v0
    if-eqz v0, :ki_{label}
    return-object v0
    :ki_{label}"""

def patch_framework(decompile_dir: Path, pack_dir: Path) -> int:
    decompile_dir = Path(decompile_dir); pack_dir = Path(pack_dir)
    count = 0
    # inject KiHooks into a fresh smali_classes<N+1>
    idxs = [int(d.name[len("smali_classes"):]) for d in decompile_dir.iterdir()
            if d.is_dir() and d.name.startswith("smali_classes") and d.name[len("smali_classes"):].isdigit()]
    if not find_smali_file(decompile_dir, "com/projectki/KiHooks.smali"):
        dst = decompile_dir / f"smali_classes{max(idxs, default=1) + 1}" / "com" / "projectki"
        dst.mkdir(parents=True, exist_ok=True)
        shutil.copy2(pack_dir / "com" / "projectki" / "KiHooks.smali", dst / "KiHooks.smali")
        count += 1
    sp = find_smali_file(decompile_dir, "android/os/SystemProperties.smali")
    count += _patch_method(sp, "get(Ljava/lang/String;)Ljava/lang/String;", _ret_obj("spoofProp(Ljava/lang/String;)Ljava/lang/String;", "get1"))
    count += _patch_method(sp, "get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;", _ret_obj("spoofProp(Ljava/lang/String;)Ljava/lang/String;", "get2"))
    count += _patch_method(sp, "getBoolean(Ljava/lang/String;Z)Z", """    invoke-static {p0}, Lcom/projectki/KiHooks;->spoofPropBool(Ljava/lang/String;)Ljava/lang/Boolean;
    move-result-object v0
    if-eqz v0, :ki_bool
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z
    move-result v0
    return v0
    :ki_bool""")
    count += _patch_method(sp, "getInt(Ljava/lang/String;I)I", """    invoke-static {p0}, Lcom/projectki/KiHooks;->spoofPropInt(Ljava/lang/String;)Ljava/lang/Integer;
    move-result-object v0
    if-eqz v0, :ki_int
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I
    move-result v0
    return v0
    :ki_int""")
    count += _patch_method(sp, "getLong(Ljava/lang/String;J)J", """    invoke-static {p0}, Lcom/projectki/KiHooks;->spoofPropLong(Ljava/lang/String;)Ljava/lang/Long;
    move-result-object v0
    if-eqz v0, :ki_long
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J
    move-result-wide v0
    return-wide v0
    :ki_long""")
    apm = find_smali_file(decompile_dir, "android/app/ApplicationPackageManager.smali")
    count += _patch_method(apm, "hasSystemFeature(Ljava/lang/String;I)Z", """    invoke-static {p1}, Lcom/projectki/KiHooks;->overrideSystemFeature(Ljava/lang/String;)Ljava/lang/Boolean;
    move-result-object v0
    if-eqz v0, :ki_feat
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z
    move-result v0
    return v0
    :ki_feat""")
    ins = find_smali_file(decompile_dir, "android/app/Instrumentation.smali")
    # both newApplication overloads: patch each occurrence manually
    if ins and Path(ins).is_file():
        text = Path(ins).read_text(encoding="utf-8", errors="ignore")
        if "KiHooks;->onNewApplication" not in text:
            for sig, reg in [("newApplication(Ljava/lang/Class;Landroid/content/Context;)Landroid/app/Application;", "p1"),
                             ("newApplication(Ljava/lang/ClassLoader;Ljava/lang/String;Landroid/content/Context;)Landroid/app/Application;", "p2")]:
                count += _patch_method(ins, sig, f"    invoke-static {{{reg}}}, Lcom/projectki/KiHooks;->onNewApplication(Landroid/content/Context;)V")
    for rel in ("android/provider/Settings$Global.smali", "android/provider/Settings$Secure.smali"):
        f = find_smali_file(decompile_dir, rel)
        count += _patch_method(f, "getStringForUser(Landroid/content/ContentResolver;Ljava/lang/String;I)Ljava/lang/String;", """    invoke-static {p1}, Lcom/projectki/KiHooks;->hideDevSetting(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :ki_hide
    return-object v0
    :ki_hide""")
    print(f"[INFO] [Kiproject] patched {count} site(s) in framework")
    return count

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--target", default="framework")
    ap.add_argument("--dir", required=True)
    ap.add_argument("--pack-dir", default=str(Path(__file__).resolve().parents[2] / "templates" / "kiproject" / "smali"))
    a = ap.parse_args()
    if a.target != "framework":
        print("[INFO] [Kiproject] only framework target, skipping")
        return 0
    patch_framework(Path(a.dir), Path(a.pack_dir))
    return 0

if __name__ == "__main__":
    raise SystemExit(main())
