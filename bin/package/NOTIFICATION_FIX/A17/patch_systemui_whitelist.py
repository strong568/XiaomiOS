#!/usr/bin/env python3
"""Ép SystemUI dùng blocklist thay vì whitelist thông báo.

Bản ROM Trung Quốc tính:
    USE_WHITE_LISTS = !IS_INTERNATIONAL_BUILD
nên trên ROM CN cờ này bằng true. Khi bật, canSound/canVibrate/
canShowOnKeyguard chỉ trả true cho app nằm trong whitelist của SystemUI; app
khác bị tắt chuông, tắt rung và không hiện trên màn hình khoá.

Patch chỉ chèn một lệnh const ngay trước chỗ ghi field, không rebuild resource
và không đụng tới các dex khác. Chạy lặp lại sẽ báo already_patched.
"""

from __future__ import annotations

import re
import sys
from pathlib import Path


FIELD = (
    "Lcom/miui/systemui/notification/"
    "NotificationSettingsManager;->USE_WHITE_LISTS:Z"
)
SPUT_RE = re.compile(
    r"^([ \t]*)sput-boolean[ \t]+([vp]\d+),[ \t]*"
    + re.escape(FIELD)
    + r"[ \t]*$"
)
CONST_ZERO_RE = re.compile(
    r"^[ \t]*const(?:/4|/16)?[ \t]+([vp]\d+),[ \t]*0x0[ \t]*$"
)


def _already_false(lines: list[str], index: int, register: str) -> bool:
    """True nếu lệnh ngay trước sput đã gán register = 0."""
    j = index - 1
    while j >= 0 and not lines[j].strip():
        j -= 1
    if j < 0:
        return False
    match = CONST_ZERO_RE.match(lines[j])
    return bool(match and match.group(1) == register)


def patch_smali(source: str) -> tuple[str, str]:
    """Trả về (smali, status) với status patched/already_patched/not_found."""
    lines = source.splitlines()
    changed = False
    found = False

    i = 0
    while i < len(lines):
        match = SPUT_RE.match(lines[i])
        if match is None:
            i += 1
            continue

        found = True
        indent, register = match.group(1), match.group(2)
        if _already_false(lines, i, register):
            i += 1
            continue

        # const/16 dùng được cho cả v0-v15 lẫn v16+; const/4 thì không.
        lines.insert(i, f"{indent}const/16 {register}, 0x0")
        changed = True
        i += 2

    if changed:
        trailing = "\n" if source.endswith("\n") else ""
        return "\n".join(lines) + trailing, "patched"
    if found:
        return source, "already_patched"
    return source, "not_found"


def main(argv: list[str]) -> int:
    if len(argv) != 2:
        print(
            f"Usage: {Path(argv[0]).name} <NotificationSettingsManager.smali>",
            file=sys.stderr,
        )
        return 2

    path = Path(argv[1])
    try:
        source = path.read_text(encoding="utf-8")
    except OSError as error:
        print(f"SystemUI whitelist: cannot read {path}: {error}", file=sys.stderr)
        return 2

    patched, status = patch_smali(source)
    if status == "patched":
        try:
            path.write_text(patched, encoding="utf-8", newline="\n")
        except OSError as error:
            print(f"SystemUI whitelist: cannot write {path}: {error}", file=sys.stderr)
            return 2
        print("SystemUI whitelist: USE_WHITE_LISTS -> false")
        return 0
    if status == "already_patched":
        print("SystemUI whitelist: already patched")
        return 0

    print("SystemUI whitelist: NotificationSettingsManager.USE_WHITE_LISTS not found")
    return 3


if __name__ == "__main__":
    raise SystemExit(main(sys.argv))
