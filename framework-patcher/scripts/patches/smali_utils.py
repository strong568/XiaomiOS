#!/usr/bin/env python3
"""Shared register-agnostic, idempotent Smali patching utilities for MIUI/HyperOS A12-A17+."""

from __future__ import annotations

import re
from pathlib import Path
from typing import Iterable, List, Optional, Tuple


def find_smali_file(decompile_dir: Path, rel_path: str) -> Optional[Path]:
    """Locate a smali file across smali*/ or classes*/ directories."""
    rel_path = rel_path.lstrip("/")
    candidates = [
        decompile_dir / "smali" / rel_path,
        decompile_dir / "classes" / rel_path,
    ]
    for prefix in ("smali_classes", "classes"):
        for idx in range(2, 16):
            candidates.append(decompile_dir / f"{prefix}{idx}" / rel_path)

    for cand in candidates:
        if cand.is_file():
            return cand

    # Fallback recursive search
    suffix = "/" + rel_path
    for p in decompile_dir.rglob("*.smali"):
        if str(p).replace("\\", "/").endswith(suffix):
            return p
    return None


def find_smali_files_containing(decompile_dir: Path, needle: str) -> List[Path]:
    """Find all .smali files containing a literal substring."""
    hits: List[Path] = []
    for p in sorted(decompile_dir.rglob("*.smali")):
        try:
            text = p.read_text(encoding="utf-8", errors="ignore")
        except OSError:
            continue
        if needle in text:
            hits.append(p)
    return hits


def _iter_method_spans(lines: List[str]) -> Iterable[Tuple[int, int, str]]:
    """Yield (start_idx, end_idx, header_line) for each .method .. .end method block."""
    start = None
    header = ""
    for i, line in enumerate(lines):
        stripped = line.lstrip()
        if stripped.startswith(".method "):
            start = i
            header = stripped
        elif stripped.startswith(".end method") and start is not None:
            yield start, i, header
            start = None


def _method_matches(header: str, target: str) -> bool:
    """Match either exact signature (foo(I)Z) or method name (foo)."""
    if "(" in target:
        return f" {target}" in header
    return re.search(rf"\s{re.escape(target)}\(", header) is not None


def _is_abstract_or_native(header: str) -> bool:
    tokens = header.split()
    return "abstract" in tokens or "native" in tokens


def force_method_return_const(file_path: Path, target: str, value: int) -> int:
    """Replace all matching concrete methods in file_path to return integer/boolean const `value`."""
    lines = file_path.read_text(encoding="utf-8", errors="ignore").splitlines()
    spans = [
        (s, e, h)
        for s, e, h in _iter_method_spans(lines)
        if _method_matches(h, target) and not _is_abstract_or_native(h)
    ]
    if not spans:
        return 0

    changed = 0
    for s, e, _ in reversed(spans):
        # Preserve method-level annotations if any
        annotations: List[str] = []
        in_ann = False
        for ln in lines[s + 1 : e]:
            st = ln.lstrip()
            if st.startswith(".annotation "):
                in_ann = True
                annotations.append(ln)
            elif in_ann:
                annotations.append(ln)
                if st.startswith(".end annotation"):
                    in_ann = False

        if -8 <= value <= 7:
            const_insn = f"    const/4 v0, 0x{value & 0xf:x}" if value >= 0 else f"    const/4 v0, -0x{abs(value):x}"
        else:
            const_insn = f"    const/16 v0, 0x{value:x}"

        new_body = [
            "    .locals 1",
            *annotations,
            "",
            const_insn,
            "",
            "    return v0",
        ]
        if lines[s + 1 : e] != new_body:
            lines[s + 1 : e] = new_body
            changed += 1

    if changed:
        file_path.write_text("\n".join(lines) + "\n", encoding="utf-8")
    return changed


def force_method_return_void(file_path: Path, target: str) -> int:
    """Replace all matching concrete void methods in file_path with return-void."""
    lines = file_path.read_text(encoding="utf-8", errors="ignore").splitlines()
    spans = [
        (s, e, h)
        for s, e, h in _iter_method_spans(lines)
        if _method_matches(h, target) and not _is_abstract_or_native(h) and ")V" in h
    ]
    if not spans:
        return 0

    changed = 0
    for s, e, _ in reversed(spans):
        new_body = [
            "    .locals 0",
            "",
            "    return-void",
        ]
        if lines[s + 1 : e] != new_body:
            lines[s + 1 : e] = new_body
            changed += 1

    if changed:
        file_path.write_text("\n".join(lines) + "\n", encoding="utf-8")
    return changed


def insert_line_before_all(file_path: Path, pattern: str, new_line: str) -> int:
    """Insert `new_line` before every line containing `pattern` (idempotent)."""
    lines = file_path.read_text(encoding="utf-8", errors="ignore").splitlines()
    out: List[str] = []
    inserted = 0

    for line in lines:
        if pattern in line:
            # Check previous non-blank line to remain idempotent
            prev_nonblank = ""
            for prev in reversed(out):
                if prev.strip():
                    prev_nonblank = prev.strip()
                    break
            if prev_nonblank != new_line.strip():
                indent = re.match(r"^\s*", line).group(0)
                out.append(f"{indent}{new_line.strip()}")
                inserted += 1
        out.append(line)

    if inserted:
        file_path.write_text("\n".join(out) + "\n", encoding="utf-8")
    return inserted


def force_move_result_after_invoke(
    file_path: Path, invoke_substr: str, const_value: int = 1
) -> int:
    """Register-agnostically force the boolean/int result of an invoke to `const_value`."""
    lines = file_path.read_text(encoding="utf-8", errors="ignore").splitlines()
    changed = 0
    i = 0
    while i < len(lines):
        if invoke_substr in lines[i] and lines[i].lstrip().startswith("invoke-"):
            for k in range(1, 7):
                if i + k >= len(lines):
                    break
                st = lines[i + k].strip()
                m = re.match(r"^move-result\s+([vp]\d+)$", st)
                if m:
                    reg = m.group(1)
                    indent = re.match(r"^\s*", lines[i + k]).group(0)
                    replacement = f"{indent}const/4 {reg}, 0x{const_value:x}"
                    # Check if already forced on the next non-blank line
                    already = False
                    for j in range(i + k + 1, min(i + k + 4, len(lines))):
                        if lines[j].strip():
                            already = lines[j].strip() == replacement.strip()
                            break
                    if not already:
                        lines.insert(i + k + 1, replacement)
                        changed += 1
                        i += k + 1
                    break
                elif st and not st.startswith(".") and not st.startswith("#"):
                    break
        i += 1

    if changed:
        file_path.write_text("\n".join(lines) + "\n", encoding="utf-8")
    return changed


def replace_is_international_build_checks(file_path: Path) -> int:
    """Force IS_INTERNATIONAL_BUILD / isInternationalBuild() checks to true (register-agnostic)."""
    lines = file_path.read_text(encoding="utf-8", errors="ignore").splitlines()
    changed = 0
    i = 0
    while i < len(lines):
        st = lines[i].strip()
        # Case 1: sget-boolean vX, Lmiui/os/Build;->IS_INTERNATIONAL_BUILD:Z
        m = re.match(
            r"^sget-boolean\s+([vp]\d+),\s*L(?:miui|com/miui)/os/Build;->IS_INTERNATIONAL_BUILD:Z$",
            st,
        )
        if m:
            reg = m.group(1)
            indent = re.match(r"^\s*", lines[i]).group(0)
            lines[i] = f"{indent}const/4 {reg}, 0x1"
            changed += 1
            i += 1
            continue

        # Case 2: invoke-static {}, Lmiui/os/Build;->isInternationalBuild()Z -> move-result vX
        if "->isInternationalBuild()Z" in st and st.startswith("invoke-"):
            for k in range(1, 6):
                if i + k >= len(lines):
                    break
                m2 = re.match(r"^move-result\s+([vp]\d+)$", lines[i + k].strip())
                if m2:
                    reg = m2.group(1)
                    indent = re.match(r"^\s*", lines[i + k]).group(0)
                    lines[i + k] = f"{indent}const/4 {reg}, 0x1"
                    changed += 1
                    i += k
                    break
        i += 1

    if changed:
        file_path.write_text("\n".join(lines) + "\n", encoding="utf-8")
    return changed
