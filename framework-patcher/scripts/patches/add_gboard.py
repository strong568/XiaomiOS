#!/usr/bin/env python3
"""Unified Gboard IME support patcher for China MIUI / HyperOS Android 12-17+."""

from __future__ import annotations

import argparse
import sys
from pathlib import Path

from smali_utils import _is_abstract_or_native, _iter_method_spans, find_smali_file

SEARCH_PKG = "com.baidu.input_mi"
REPLACE_PKG = "com.google.android.inputmethod.latin"

MIUI_SERVICES_TARGETS = [
    "com/android/server/am/ActivityManagerServiceImpl$1.smali",
    "com/android/server/input/InputManagerServiceStubImpl.smali",
    "com/android/server/inputmethod/InputMethodManagerServiceImpl.smali",
    "com/android/server/wm/MiuiSplitInputMethodImpl.smali",
]

MIUI_FRAMEWORK_TARGETS = [
    "android/inputmethodservice/InputMethodServiceInjector.smali",
    "android/view/DisplayInfoInjector$2.smali",
    "miui/util/HapticFeedbackUtil.smali",
]


def _unlock_enhanced_keyboard(decompile_dir: Path) -> int:
    """Unlock Xiaomi Enhanced Keyboard (raise bar / clipboard) for Gboard & third-party IMEs."""
    f = find_smali_file(decompile_dir, "android/inputmethodservice/InputMethodServiceInjector.smali")
    if not f:
        return 0

    lines = f.read_text(encoding="utf-8", errors="ignore").splitlines()
    spans = [
        (s, e, h)
        for s, e, h in _iter_method_spans(lines)
        if " isImeSupport(Landroid/content/Context;)Z" in h and not _is_abstract_or_native(h)
    ]
    if not spans:
        return 0

    has_static_flag = any("sIsImeSupport:I" in ln for ln in lines)
    changed = 0
    for s, e, _ in reversed(spans):
        new_body = ["    .locals 1", "", "    const/4 v0, 0x1"]
        if has_static_flag:
            new_body.extend(["", "    sput v0, Landroid/inputmethodservice/InputMethodServiceInjector;->sIsImeSupport:I"])
        new_body.extend(["", "    return v0"])
        if lines[s + 1 : e] != new_body:
            lines[s + 1 : e] = new_body
            changed += 1

    if changed:
        f.write_text("\n".join(lines) + "\n", encoding="utf-8")
        print("[INFO]   ✓ InputMethodServiceInjector.isImeSupport unlocked (Enhanced Keyboard enabled)")
    return changed


def patch_targets(decompile_dir: Path, targets: list[str], unlock_enhanced_ime: bool = False) -> int:
    total = 0
    for rel in targets:
        f = find_smali_file(decompile_dir, rel)
        if not f:
            continue
        text = f.read_text(encoding="utf-8", errors="ignore")
        if SEARCH_PKG in text:
            f.write_text(text.replace(SEARCH_PKG, REPLACE_PKG), encoding="utf-8")
            print(f"[INFO]   ✓ {f.name}: replaced {SEARCH_PKG} -> {REPLACE_PKG}")
            total += 1
    if unlock_enhanced_ime:
        total += _unlock_enhanced_keyboard(decompile_dir)
    return total


def main() -> int:
    parser = argparse.ArgumentParser(description="MIUI/HyperOS A12-A17+ Gboard & Enhanced Keyboard Support")
    parser.add_argument("--target", required=True, choices=["miui-services", "miui-framework"])
    parser.add_argument("--dir", required=True, type=Path)
    args = parser.parse_args()

    if not args.dir.is_dir():
        print(f"[ERROR] Decompile directory not found: {args.dir}", file=sys.stderr)
        return 1

    if args.target == "miui-services":
        n = patch_targets(args.dir, MIUI_SERVICES_TARGETS, unlock_enhanced_ime=False)
    else:
        n = patch_targets(args.dir, MIUI_FRAMEWORK_TARGETS, unlock_enhanced_ime=True)
    print(f"[INFO] [AddGboard] {args.target} complete ({n} edit(s))")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
