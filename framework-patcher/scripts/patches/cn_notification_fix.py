#!/usr/bin/env python3
"""Unified China MIUI / HyperOS Notification & FCM Push Fix (Android 12-17+).

Combines surgical concepts from:
  - biplobsd/fcm_notification_fix (v1.5, MIT License)
  - Jefino9488/FrameworkForgePatcher (https://github.com/Jefino9488/FrameworkForgePatcher,
    Non-Commercial Attribution License) — runtime-toggleable CnNotifFixHook,
    HyperOS 4 PolicyManagerConfig, Domestic/International policy routing,
    WakePathChecker, AutoStart/Swipe push protection & PowerKeeper hooks
  - lth1503ahihi/PenguinOS (NOTIFICATION_FIX A13-A17) — MilletConfig & GmsObserver patterns

Supports two modes:
  - fcm_surgical (default for CN ROMs):
      * Injects runtime-toggleable com/miui/server/notiffix/CnNotifFixHook
        (persist.sys.notiffix.{enable,keep_gms,bypass_bg,swipe_protect}, all default true)
      * Protects GMS/GSF/Vending across GreezeManagerService, inner Greeze runnables,
        AurogonFilterManager, AurogonImmobulusMode, DomesticPolicyManager & PolicyMaker
      * Hooks HyperOS 4 PolicyManagerConfig.isCnModel / setCnModel (while preserving
        legacy PolicyManager.CN_MODEL=true for kernel freezer battery life)
      * Lowers InternationalPolicyManager.isPushApp threshold (6 -> 1)
      * Bypasses IS_INTERNATIONAL_BUILD gates via CnNotifFixHook across BroadcastQueue*,
        WakePathChecker, AutoStartManagerServiceStubImpl, ProcessSceneCleaner,
        ProcessManagerService, JobServiceContextImpl, AlarmManagerServiceStubImpl,
        NotificationManagerServiceImpl, ActivityManagerServiceImpl, AppOpsServiceStubImpl
        and ActivitySecurityHelper
      * Register-agnostic, line-number-agnostic, and idempotent across A12-A17+
  - standard:
      * Applies static IS_INTERNATIONAL_BUILD=true bypasses + forces PolicyManager.CN_MODEL=false.
"""

from __future__ import annotations

import argparse
import re
import shutil
import sys
from pathlib import Path
from typing import Callable, List, Optional, Tuple

from smali_utils import (
    _is_abstract_or_native,
    _iter_method_spans,
    _method_matches,
    find_smali_file,
    insert_line_before_all,
    replace_is_international_build_checks,
)

HOOK_CLASS = "Lcom/miui/server/notiffix/CnNotifFixHook;"
HOOK_REL_PATH = Path("com/miui/server/notiffix/CnNotifFixHook.smali")
DEFAULT_HOOK_SMALI = (
    Path(__file__).resolve().parent.parent.parent
    / "templates"
    / "cn-fcm"
    / "smali"
    / HOOK_REL_PATH
)

CN_GATE_CLASSES = [
    # Broadcast & Activity gates (A12-A17)
    "com/android/server/am/BroadcastQueueModernStubImpl.smali",
    "com/android/server/am/BroadcastQueueImpl.smali",
    "com/android/server/am/ActivityManagerServiceImpl.smali",
    "com/android/server/am/AutoStartManagerServiceStubImpl.smali",
    "com/android/server/am/ProcessSceneCleaner.smali",
    "com/android/server/am/ProcessManagerService.smali",
    "com/android/server/am/ProcessPolicy.smali",
    # Job, Alarm, Doze & WakePath gates
    "com/android/server/job/JobServiceContextImpl.smali",
    "com/android/server/alarm/AlarmManagerServiceStubImpl.smali",
    "com/android/server/DeviceIdleControllerStubImpl.smali",
    "com/android/server/WakePathChecker.smali",
    "com/miui/server/WakePathChecker.smali",
    # Notification, AppOps, Greeze & ActivitySecurityHelper gates
    "com/android/server/notification/NotificationManagerServiceImpl.smali",
    "com/android/server/AppOpsServiceStubImpl.smali",
    "com/android/server/am/AppOpsServiceState.smali",
    "com/miui/server/greeze/GreezeManagerService.smali",
    "miui/app/ActivitySecurityHelper.smali",
]

# Track unique label counter per process to avoid collisions
_LABEL_SEQ = 0


def _next_label(prefix: str) -> str:
    global _LABEL_SEQ
    _LABEL_SEQ += 1
    return f":cond_xiaomios_{prefix}_{_LABEL_SEQ}"


def _count_param_regs(header: str) -> int:
    """Compute number of parameter registers (including `this` for non-static methods)."""
    m = re.search(r"\(([^)]*)\)", header)
    if not m:
        return 1
    desc = m.group(1)
    regs = 0 if "static" in header.split() else 1
    i = 0
    while i < len(desc):
        ch = desc[i]
        if ch in ("J", "D"):
            regs += 2
            i += 1
        elif ch == "L":
            end = desc.find(";", i)
            if end == -1:
                break
            regs += 1
            i = end + 1
        elif ch == "[":
            while i < len(desc) and desc[i] == "[":
                i += 1
            if i < len(desc) and desc[i] == "L":
                end = desc.find(";", i)
                if end == -1:
                    break
                i = end + 1
            else:
                i += 1
            regs += 1
        else:
            regs += 1
            i += 1
    return regs


def _find_method_header_insert_pos(
    lines: List[str], start: int, end: int, header: str, min_locals: int
) -> Optional[Tuple[int, int]]:
    """Ensure at least `min_locals` local registers exist and return (insert_idx, total_locals)."""
    reg_idx = None
    is_registers = False
    reg_count = 0
    param_regs = _count_param_regs(header)

    for j in range(start + 1, min(start + 20, end)):
        m = re.match(r"^\s*\.(locals|registers)\s+(\d+)\s*$", lines[j])
        if m:
            reg_idx = j
            is_registers = m.group(1) == "registers"
            reg_count = int(m.group(2))
            break

    if reg_idx is None:
        return None

    if is_registers:
        cur_locals = max(0, reg_count - param_regs)
        if cur_locals < min_locals:
            reg_count = param_regs + min_locals
            lines[reg_idx] = f"    .registers {reg_count}"
            cur_locals = min_locals
    else:
        cur_locals = reg_count
        if cur_locals < min_locals:
            lines[reg_idx] = f"    .locals {min_locals}"
            cur_locals = min_locals

    insert_at = reg_idx + 1
    in_ann = False
    while insert_at < end:
        cur = lines[insert_at].strip()
        if cur.startswith(".annotation "):
            in_ann = True
        elif in_ann:
            if cur.startswith(".end annotation"):
                in_ann = False
        elif (
            cur.startswith(".param ")
            or cur.startswith(".end param")
            or cur.startswith(".prologue")
            or cur == ""
        ):
            pass
        else:
            break
        insert_at += 1
    return insert_at, cur_locals


def _is_low_reg(reg_name: str, cur_locals: int) -> bool:
    """Return True if register encoding fits 4-bit opcode (0..15)."""
    m = re.match(r"^([vp])(\d+)$", reg_name)
    if not m:
        return False
    kind, idx = m.group(1), int(m.group(2))
    actual = idx if kind == "v" else cur_locals + idx
    return actual < 16


def _inject_after_prologue(
    file_path: Path,
    target: str,
    build_snippet: Callable[[int], List[str]],
    marker: str,
    min_locals: int = 1,
) -> int:
    """Inject smali snippet after method prologue for matching concrete method(s)."""
    text = file_path.read_text(encoding="utf-8", errors="ignore")
    if marker in text:
        return 0

    lines = text.splitlines()
    spans = [
        (s, e, h)
        for s, e, h in _iter_method_spans(lines)
        if _method_matches(h, target) and not _is_abstract_or_native(h)
    ]
    if not spans:
        return 0

    changed = 0
    for s, e, h in reversed(spans):
        pos_info = _find_method_header_insert_pos(lines, s, e, h, min_locals=min_locals)
        if pos_info is None:
            continue
        insert_at, cur_locals = pos_info
        snippet = build_snippet(cur_locals)
        for offset, s_line in enumerate(snippet):
            lines.insert(insert_at + offset, s_line)
        changed += 1

    if changed:
        file_path.write_text("\n".join(lines) + "\n", encoding="utf-8")
    return changed


def _inject_hook_bool_return(
    file_path: Path, target: str, hook_method: str, return_val: int, marker: str
) -> int:
    """Return `return_val` (0 or 1) immediately if `CnNotifFixHook.<hook_method>()` is true."""
    def _build(_locals: int) -> List[str]:
        return [
            f"    invoke-static {{}}, {HOOK_CLASS}->{hook_method}()Z",
            "    move-result v0",
            f"    if-eqz v0, {marker}",
            f"    const/4 v0, 0x{return_val}",
            "    return v0",
            f"    {marker}",
        ]
    return _inject_after_prologue(file_path, target, _build, marker, min_locals=1)


def _inject_hook_void_return(
    file_path: Path, target: str, hook_method: str, marker: str
) -> int:
    """Return void immediately if `CnNotifFixHook.<hook_method>()` is true."""
    def _build(_locals: int) -> List[str]:
        return [
            f"    invoke-static {{}}, {HOOK_CLASS}->{hook_method}()Z",
            "    move-result v0",
            f"    if-eqz v0, {marker}",
            "    return-void",
            f"    {marker}",
        ]
    return _inject_after_prologue(file_path, target, _build, marker, min_locals=1)


def _inject_cn_hook_class(decompile_dir: Path, hook_src: Path = DEFAULT_HOOK_SMALI) -> int:
    """Copy CnNotifFixHook.smali into the dex dir containing GreezeManagerService (or smali/)."""
    if not hook_src.is_file():
        print(f"[WARN] [CNNotificationFix] Hook template not found: {hook_src}")
        return 0

    existing = find_smali_file(decompile_dir, str(HOOK_REL_PATH))
    if existing and existing.is_file():
        if existing.read_bytes() == hook_src.read_bytes():
            return 0
        shutil.copy2(hook_src, existing)
        return 1

    # Place alongside GreezeManagerService (usually smali_classes2 on HyperOS) to keep DEX refs tight
    greeze = find_smali_file(decompile_dir, "com/miui/server/greeze/GreezeManagerService.smali")
    if greeze is not None:
        dex_root = greeze.parents[4]
    elif (decompile_dir / "smali_classes2").is_dir():
        dex_root = decompile_dir / "smali_classes2"
    else:
        dex_root = decompile_dir / "smali"

    dst = dex_root / HOOK_REL_PATH
    dst.parent.mkdir(parents=True, exist_ok=True)
    shutil.copy2(hook_src, dst)
    print(f"[INFO]   ✓ Injected {HOOK_REL_PATH} into {dex_root.name}")
    return 1


def _replace_international_checks_with_hook(
    file_path: Path,
    default_hook: str = "bypassBg",
    method_hooks: Optional[dict[str, str]] = None,
) -> int:
    """Gate IS_INTERNATIONAL_BUILD / isInternationalBuild() checks with CnNotifFixHook (register-agnostic)."""
    lines = file_path.read_text(encoding="utf-8", errors="ignore").splitlines()
    changed = 0
    current_method = ""
    i = 0
    while i < len(lines):
        st = lines[i].strip()
        if st.startswith(".method "):
            current_method = st
            i += 1
            continue
        if st.startswith(".end method"):
            current_method = ""
            i += 1
            continue

        hook_method = default_hook
        if method_hooks:
            for sig, hm in method_hooks.items():
                if _method_matches(current_method, sig):
                    hook_method = hm
                    break

        # Skip lines already patched by CnNotifFixHook
        next_nonblank = ""
        for k in range(i + 1, min(i + 5, len(lines))):
            if lines[k].strip():
                next_nonblank = lines[k].strip()
                break
        if "cond_xiaomios_ib_" in next_nonblank or "CnNotifFixHook->" in next_nonblank:
            i += 1
            continue

        # Case 1: sget-boolean vX, Lmiui/os/Build;->IS_INTERNATIONAL_BUILD:Z
        m = re.match(
            r"^sget-boolean\s+([vp]\d+),\s*L(?:miui|com/miui)/os/Build;->IS_INTERNATIONAL_BUILD:Z$",
            st,
        )
        if m:
            reg = m.group(1)
            indent = re.match(r"^\s*", lines[i]).group(0)
            # Special case: BroadcastQueueModernStubImpl checkApplicationAutoStart c2dm check uses keepGms
            active_hook = hook_method
            if "BroadcastQueueModernStubImpl" in file_path.name:
                for k in range(i + 1, min(i + 10, len(lines))):
                    if "com.google.android.c2dm.intent.RECEIVE" in lines[k]:
                        active_hook = "keepGms"
                        break
            lbl = _next_label("ib")
            block = [
                lines[i],
                f"{indent}if-nez {reg}, {lbl}",
                f"{indent}invoke-static {{}}, {HOOK_CLASS}->{active_hook}()Z",
                f"{indent}move-result {reg}",
                f"{indent}{lbl}",
            ]
            lines[i : i + 1] = block
            changed += 1
            i += len(block)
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
                    lbl = _next_label("ib")
                    block = [
                        lines[i + k],
                        f"{indent}if-nez {reg}, {lbl}",
                        f"{indent}invoke-static {{}}, {HOOK_CLASS}->{hook_method}()Z",
                        f"{indent}move-result {reg}",
                        f"{indent}{lbl}",
                    ]
                    lines[i + k : i + k + 1] = block
                    changed += 1
                    i += k + len(block)
                    break
                elif lines[i + k].strip() and not lines[i + k].strip().startswith(("#", ".")):
                    break
        i += 1

    if changed:
        file_path.write_text("\n".join(lines) + "\n", encoding="utf-8")
    return changed


def _force_field_sput_false(file_path: Path, field_ref: str) -> int:
    """Register-agnostically insert `const/4 <reg>, 0x0` before `sput-boolean <reg>, <field_ref>`."""
    lines = file_path.read_text(encoding="utf-8", errors="ignore").splitlines()
    out: List[str] = []
    changed = 0
    pat = re.compile(rf"^sput-boolean\s+([vp]\d+),\s*{re.escape(field_ref)}$")
    for line in lines:
        m = pat.match(line.strip())
        if m:
            reg = m.group(1)
            opcode = "const/4" if int(reg[1:]) < 16 else "const/16"
            const_line = f"{opcode} {reg}, 0x0"
            prev_nonblank = ""
            for prev in reversed(out):
                if prev.strip():
                    prev_nonblank = prev.strip()
                    break
            if prev_nonblank != const_line:
                indent = re.match(r"^\s*", line).group(0)
                out.append(f"{indent}{const_line}")
                changed += 1
        out.append(line)
    if changed:
        file_path.write_text("\n".join(out) + "\n", encoding="utf-8")
    return changed


def _force_field_sget_const(file_path: Path, field_ref: str, value: int) -> int:
    """Register-agnostically replace `sget-boolean <reg>, <field_ref>` with `const/4 <reg>, 0x<value>`."""
    lines = file_path.read_text(encoding="utf-8", errors="ignore").splitlines()
    changed = 0
    pat = re.compile(rf"^sget-boolean\s+([vp]\d+),\s*{re.escape(field_ref)}$")
    for i, line in enumerate(lines):
        m = pat.match(line.strip())
        if m:
            reg = m.group(1)
            indent = re.match(r"^\s*", line).group(0)
            opcode = "const/4" if int(reg[1:]) < 16 else "const/16"
            lines[i] = f"{indent}{opcode} {reg}, 0x{value:x}"
            changed += 1
    if changed:
        file_path.write_text("\n".join(lines) + "\n", encoding="utf-8")
    return changed


def _patch_domestic_defer_broadcast(file_path: Path) -> int:
    """Bypass DomesticPolicyManager.CN_DEFER_BROADCAST lookup (HyperOS 4 / A17, register-agnostic)."""
    lines = file_path.read_text(encoding="utf-8", errors="ignore").splitlines()
    changed = 0
    i = 0
    while i < len(lines):
        if "DomesticPolicyManager;->CN_DEFER_BROADCAST:Ljava/util/List;" in lines[i]:
            for k in range(1, 10):
                if i + k >= len(lines):
                    break
                st = lines[i + k].strip()
                if "Ljava/util/List;->contains(" in st and st.startswith("invoke-"):
                    for j in range(1, 5):
                        if i + k + j >= len(lines):
                            break
                        m = re.match(r"^move-result\s+([vp]\d+)$", lines[i + k + j].strip())
                        if m:
                            reg = m.group(1)
                            indent = re.match(r"^\s*", lines[i + k + j]).group(0)
                            const_line = f"{indent}const/4 {reg}, 0x0"
                            nxt = ""
                            for x in range(i + k + j + 1, min(i + k + j + 4, len(lines))):
                                if lines[x].strip():
                                    nxt = lines[x].strip()
                                    break
                            if nxt != const_line.strip():
                                lines.insert(i + k + j + 1, const_line)
                                changed += 1
                            break
                    break
        i += 1
    if changed:
        file_path.write_text("\n".join(lines) + "\n", encoding="utf-8")
    return changed


def _inject_aurogon_gms_shield(file_path: Path, use_hook: bool = True) -> int:
    """Inject GMS CANNOT_FREEZE shield into AurogonFilterManager.filter(ILjava/lang/String;I)Z."""
    text = file_path.read_text(encoding="utf-8", errors="ignore")
    if "cond_xiaomios_gms_shield" in text:
        return 0

    lines = text.splitlines()
    changed = 0
    for s, e, h in reversed(list(_iter_method_spans(lines))):
        if _method_matches(h, "filter(ILjava/lang/String;I)Z") and not _is_abstract_or_native(h):
            pos_info = _find_method_header_insert_pos(lines, s, e, h, min_locals=1)
            if pos_info is None:
                continue
            insert_at, _ = pos_info
            shield = [
                '    const-string v0, "com.google.android.gms"',
                "    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z",
                "    move-result v0",
                "    if-eqz v0, :cond_xiaomios_gms_shield",
            ]
            if use_hook:
                shield.extend([
                    f"    invoke-static {{}}, {HOOK_CLASS}->keepGms()Z",
                    "    move-result v0",
                    "    if-eqz v0, :cond_xiaomios_gms_shield",
                ])
            shield.extend([
                "    const/16 v0, 0x40",
                "    iput v0, p0, Lcom/miui/server/greeze/AurogonFilterManager;->mContinueReason:I",
                "    const/4 v0, 0x0",
                "    return v0",
                "    :cond_xiaomios_gms_shield",
            ])
            for offset, s_line in enumerate(shield):
                lines.insert(insert_at + offset, s_line)
            changed += 1
            break

    if changed:
        file_path.write_text("\n".join(lines) + "\n", encoding="utf-8")
    return changed


def _patch_policy_manager_config(file_path: Path) -> int:
    """HyperOS 4 (A17) PolicyManagerConfig.isCnModel/setCnModel runtime hooks."""
    text = file_path.read_text(encoding="utf-8", errors="ignore")
    if "resolveCnModel" in text and "resolveSetCnModel" in text:
        return 0

    lines = text.splitlines()
    changed = 0

    for s, e, h in reversed(list(_iter_method_spans(lines))):
        if _method_matches(h, "isCnModel()Z") and not _is_abstract_or_native(h):
            body = "\n".join(lines[s : e + 1])
            if "resolveCnModel" in body:
                continue
            for idx in range(e - 1, s, -1):
                m = re.match(r"^(\s*)return\s+([vp]\d+)\s*$", lines[idx])
                if m:
                    indent, reg = m.group(1), m.group(2)
                    lines[idx : idx + 1] = [
                        f"{indent}invoke-static {{{reg}}}, {HOOK_CLASS}->resolveCnModel(Z)Z",
                        f"{indent}move-result {reg}",
                        lines[idx],
                    ]
                    changed += 1
                    break
        elif _method_matches(h, "setCnModel(Z)V") and not _is_abstract_or_native(h):
            body = "\n".join(lines[s : e + 1])
            if "resolveSetCnModel" in body:
                continue
            pos_info = _find_method_header_insert_pos(lines, s, e, h, min_locals=0)
            if pos_info is not None:
                insert_at, _ = pos_info
                lines[insert_at:insert_at] = [
                    f"    invoke-static {{p0}}, {HOOK_CLASS}->resolveSetCnModel(Z)Z",
                    "    move-result p0",
                ]
                changed += 1

    if changed:
        file_path.write_text("\n".join(lines) + "\n", encoding="utf-8")
    return changed


def _patch_international_policy_manager(file_path: Path) -> int:
    """Lower InternationalPolicyManager.isPushApp threshold (6 -> 1) when bypassBg() is enabled."""
    text = file_path.read_text(encoding="utf-8", errors="ignore")
    if "cond_xiaomios_push_min" in text:
        return 0

    lines = text.splitlines()
    changed = 0
    for s, e, h in reversed(list(_iter_method_spans(lines))):
        if not (_method_matches(h, "isPushApp(Ljava/lang/String;)Z") and not _is_abstract_or_native(h)):
            continue
        pos_info = _find_method_header_insert_pos(lines, s, e, h, min_locals=5)
        if pos_info is None:
            continue
        # Find `const/4 vR, 0x6` followed soon by `if-ge vA, vR, :cond`
        for idx in range(s + 1, e):
            m = re.match(r"^(\s*)const/4\s+(v\d+),\s*0x6\s*$", lines[idx])
            if not m:
                continue
            indent, threshold_reg = m.group(1), m.group(2)
            lookahead = "\n".join(lines[idx + 1 : min(idx + 8, e)])
            if not re.search(rf"\bif-ge\s+[vp]\d+,\s*{re.escape(threshold_reg)},", lookahead):
                continue
            # Pick a scratch register distinct from threshold_reg and v0..v4
            scratch_reg = None
            for cand in ("v4", "v3", "v2", "v1", "v0"):
                if cand != threshold_reg and not re.search(
                    rf"\bif-ge\s+{cand},\s*{re.escape(threshold_reg)},", lookahead
                ):
                    scratch_reg = cand
                    break
            if scratch_reg is None:
                continue
            # Ensure scratch_reg won't overwrite a live zero-const assigned before if-ge
            zero_reg_pat = re.compile(rf"^\s*const/4\s+{scratch_reg},\s*0x0\s*$")
            reinit_zero = any(
                zero_reg_pat.match(lines[k]) for k in range(idx + 1, min(idx + 5, e))
            )
            if not reinit_zero and scratch_reg in lookahead:
                continue
            lbl = ":cond_xiaomios_push_min"
            block = [
                lines[idx],
                f"{indent}invoke-static {{}}, {HOOK_CLASS}->bypassBg()Z",
                f"{indent}move-result {scratch_reg}",
                f"{indent}if-eqz {scratch_reg}, {lbl}",
                f"{indent}const/4 {threshold_reg}, 0x1",
                f"{indent}{lbl}",
            ]
            lines[idx : idx + 1] = block
            changed += 1
            break

    if changed:
        file_path.write_text("\n".join(lines) + "\n", encoding="utf-8")
    return changed


def _patch_policy_maker(file_path: Path) -> int:
    """Gate PolicyMaker ConfigManager.isGlobal reads through CnNotifFixHook.keepGms()."""
    text = file_path.read_text(encoding="utf-8", errors="ignore")
    if "cond_xiaomios_pm_global" in text:
        return 0

    lines = text.splitlines()
    changed = 0
    pat = re.compile(
        r"^(\s*)sget-boolean\s+([vp]\d+),\s*Lcom/miui/server/greeze/power/ConfigManager;->isGlobal:Z\s*$"
    )
    i = 0
    while i < len(lines):
        m = pat.match(lines[i])
        if m:
            indent, reg = m.group(1), m.group(2)
            lbl = f":cond_xiaomios_pm_global_{changed + 1}" if changed else ":cond_xiaomios_pm_global"
            block = [
                lines[i],
                f"{indent}if-nez {reg}, {lbl}",
                f"{indent}invoke-static {{}}, {HOOK_CLASS}->keepGms()Z",
                f"{indent}move-result {reg}",
                f"{indent}{lbl}",
            ]
            lines[i : i + 1] = block
            changed += 1
            i += len(block)
            continue
        i += 1

    if changed:
        file_path.write_text("\n".join(lines) + "\n", encoding="utf-8")
    return changed


def _patch_greeze_update_gms_net(file_path: Path) -> int:
    """Force updateGmsNetStatus(Z)Z parameter p1 -> 0 when keepGms() is true."""
    def _build(cur_locals: int) -> List[str]:
        if _is_low_reg("p1", cur_locals):
            return [
                "    if-eqz p1, :cond_xiaomios_gms_net",
                f"    invoke-static {{}}, {HOOK_CLASS}->keepGms()Z",
                "    move-result v0",
                "    if-eqz v0, :cond_xiaomios_gms_net",
                "    const/4 p1, 0x0",
                "    :cond_xiaomios_gms_net",
            ]
        return [
            "    move/from16 v0, p1",
            "    if-eqz v0, :cond_xiaomios_gms_net",
            f"    invoke-static {{}}, {HOOK_CLASS}->keepGms()Z",
            "    move-result v0",
            "    if-eqz v0, :cond_xiaomios_gms_net",
            "    const/4 v0, 0x0",
            "    move/from16 p1, v0",
            "    :cond_xiaomios_gms_net",
        ]
    return _inject_after_prologue(
        file_path, "updateGmsNetStatus(Z)Z", _build, ":cond_xiaomios_gms_net", min_locals=1
    )


def _patch_greeze_allow_by_google_freeze(file_path: Path) -> int:
    """Block isAllowByGoogleFreeze(ILjava/lang/String;)Z for protected GMS packages."""
    def _build(cur_locals: int) -> List[str]:
        if _is_low_reg("p2", cur_locals):
            call = f"    invoke-static {{p2}}, {HOOK_CLASS}->isProtectedGmsPackage(Ljava/lang/String;)Z"
        else:
            call = f"    move-object/from16 v0, p2\n    invoke-static {{v0}}, {HOOK_CLASS}->isProtectedGmsPackage(Ljava/lang/String;)Z"
        return [
            *call.splitlines(),
            "    move-result v0",
            "    if-eqz v0, :cond_xiaomios_gfreeze",
            "    const/4 v0, 0x0",
            "    return v0",
            "    :cond_xiaomios_gfreeze",
        ]
    return _inject_after_prologue(
        file_path,
        "isAllowByGoogleFreeze(ILjava/lang/String;)Z",
        _build,
        ":cond_xiaomios_gfreeze",
        min_locals=1,
    )


def _patch_greeze_is_allow_broadcast(file_path: Path) -> int:
    """Prevent GreezeManagerService.isAllowBroadcast from suppressing GMS broadcasts when screen off."""
    text = file_path.read_text(encoding="utf-8", errors="ignore")
    if "cond_xiaomios_gms_bc" in text:
        return 0

    lines = text.splitlines()
    changed = 0
    for s, e, h in reversed(list(_iter_method_spans(lines))):
        if not (_method_matches(h, "isAllowBroadcast(") and not _is_abstract_or_native(h)):
            continue
        # Find: const-string vR, "com.google.android.gms" ... mScreenOn ... if-nez vR, :label ... return
        for idx in range(s + 1, e):
            if '"com.google.android.gms"' not in lines[idx]:
                continue
            window_end = min(idx + 20, e)
            for k in range(idx + 1, window_end):
                if "->mScreenOn:Z" in lines[k]:
                    # Expect `if-nez vR, :skip_lbl` shortly after, followed by `return`
                    m_reg = re.search(r"iget-boolean\s+([vp]\d+),", lines[k])
                    if not m_reg:
                        continue
                    reg = m_reg.group(1)
                    for j in range(k + 1, min(k + 5, e)):
                        m_if = re.match(
                            rf"^(\s*)if-nez\s+{re.escape(reg)},\s*(:[a-zA-Z0-9_]+)\s*$",
                            lines[j],
                        )
                        if m_if:
                            indent, skip_lbl = m_if.group(1), m_if.group(2)
                            lbl = ":cond_xiaomios_gms_bc"
                            block = [
                                lines[j],
                                f"{indent}invoke-static {{}}, {HOOK_CLASS}->keepGms()Z",
                                f"{indent}move-result {reg}",
                                f"{indent}if-nez {reg}, {skip_lbl}",
                                f"{indent}{lbl}",
                            ]
                            lines[j : j + 1] = block
                            changed += 1
                            break
                    break
            if changed:
                break

    if changed:
        file_path.write_text("\n".join(lines) + "\n", encoding="utf-8")
    return changed


def _patch_greeze_gms_inner_runnables(decompile_dir: Path) -> int:
    """Patch any GreezeManagerService$*.smali runnable that checks val$pkgName against GMS."""
    changed = 0
    for fp in sorted(decompile_dir.rglob("GreezeManagerService$*.smali")):
        text = fp.read_text(encoding="utf-8", errors="ignore")
        if "cond_xiaomios_gms_run" in text:
            continue
        if '"com.google.android.gms"' not in text or "val$pkgName" not in text:
            continue

        lines = text.splitlines()
        file_changed = 0
        for idx in range(len(lines)):
            if '"com.google.android.gms"' not in lines[idx]:
                continue
            window_end = min(idx + 12, len(lines))
            has_val_pkg = any("val$pkgName" in lines[k] for k in range(idx + 1, window_end))
            if not has_val_pkg:
                continue
            for k in range(idx + 1, window_end):
                m_if = re.match(
                    r"^(\s*)if-eqz\s+([vp]\d+),\s*(:[a-zA-Z0-9_]+)\s*$",
                    lines[k],
                )
                if m_if:
                    indent, reg, skip_lbl = m_if.group(1), m_if.group(2), m_if.group(3)
                    block = [
                        lines[k],
                        f"{indent}invoke-static {{}}, {HOOK_CLASS}->keepGms()Z",
                        f"{indent}move-result {reg}",
                        f"{indent}if-nez {reg}, {skip_lbl}",
                        f"{indent}:cond_xiaomios_gms_run",
                    ]
                    lines[k : k + 1] = block
                    file_changed += 1
                    break
            if file_changed:
                break

        if file_changed:
            fp.write_text("\n".join(lines) + "\n", encoding="utf-8")
            print(f"[INFO]   ✓ {fp.name}: gated delayed screen-off GMS freeze ({file_changed})")
            changed += file_changed
    return changed


def _patch_aurogon_immobulus_quick_freeze(file_path: Path) -> int:
    """Bypass mScreenOn check for com.google.android.gms in AurogonImmobulusMode.triggerQuickFreezeAction."""
    text = file_path.read_text(encoding="utf-8", errors="ignore")
    if "cond_xiaomios_qf_scron" in text:
        return 0

    lines = text.splitlines()
    changed = 0
    for s, e, h in reversed(list(_iter_method_spans(lines))):
        if not (_method_matches(h, "triggerQuickFreezeAction(I)V") and not _is_abstract_or_native(h)):
            continue
        for idx in range(s + 1, e):
            if '"com.google.android.gms"' not in lines[idx]:
                continue
            window_end = min(idx + 18, e)
            has_pkg = any("mPackageName" in lines[k] for k in range(idx + 1, window_end))
            has_scr = any("mScreenOn:Z" in lines[k] for k in range(idx + 1, window_end))
            if not (has_pkg and has_scr):
                continue
            for k in range(idx + 1, window_end):
                m_if = re.match(r"^(\s*)if-eqz\s+([vp]\d+),\s*:[a-zA-Z0-9_]+\s*$", lines[k])
                if m_if:
                    indent, reg = m_if.group(1), m_if.group(2)
                    block = [
                        lines[k],
                        f"{indent}invoke-static {{}}, {HOOK_CLASS}->keepGms()Z",
                        f"{indent}move-result {reg}",
                        f"{indent}if-eqz {reg}, :cond_xiaomios_qf_scron",
                        f"{indent}return-void",
                        f"{indent}:cond_xiaomios_qf_scron",
                    ]
                    lines[k : k + 1] = block
                    changed += 1
                    break
            if changed:
                break

    if changed:
        file_path.write_text("\n".join(lines) + "\n", encoding="utf-8")
    return changed


def _patch_autostart_restart(file_path: Path) -> int:
    """Allow push-capable service restarts when CnNotifFixHook.bypassBg() is true."""
    text = file_path.read_text(encoding="utf-8", errors="ignore")
    if "cond_xiaomios_rs_check" in text:
        return 0

    lines = text.splitlines()
    changed = 0
    for s, e, h in reversed(list(_iter_method_spans(lines))):
        if not (
            _method_matches(
                h,
                "canRestartServiceLocked(Ljava/lang/String;ILjava/lang/String;Landroid/content/ComponentName;Z)Z",
            )
            and not _is_abstract_or_native(h)
        ):
            continue
        pos_info = _find_method_header_insert_pos(lines, s, e, h, min_locals=1)
        if pos_info is None:
            continue
        # Match: if-nez p1, :lbl ... return vR (where vR holds 1/true)
        for idx in range(s + 1, e):
            m = re.match(r"^(\s*)if-nez\s+p1,\s*(:[a-zA-Z0-9_]+)\s*$", lines[idx])
            if not m:
                continue
            indent, next_lbl = m.group(1), m.group(2)
            # Find return vR before next_lbl
            ret_line = None
            for k in range(idx + 1, min(idx + 6, e)):
                st = lines[k].strip()
                if st == next_lbl:
                    break
                if re.match(r"^return\s+[vp]\d+$", st):
                    ret_line = st
                    break
            if not ret_line:
                continue
            block = [
                f"{indent}if-nez p1, :cond_xiaomios_rs_check",
                f"{indent}{ret_line}",
                f"{indent}:cond_xiaomios_rs_check",
                f"{indent}invoke-static {{}}, {HOOK_CLASS}->bypassBg()Z",
                f"{indent}move-result p1",
                f"{indent}if-eqz p1, {next_lbl}",
                f"{indent}{ret_line}",
            ]
            # Replace only the `if-nez` line so the original branch body remains valid
            # (unless we immediately fall through via the check label)
            lines[idx : idx + 1] = [
                f"{indent}if-nez p1, :cond_xiaomios_rs_check",
                f"{indent}{ret_line}",
                f"{indent}:cond_xiaomios_rs_check",
                f"{indent}invoke-static {{}}, {HOOK_CLASS}->bypassBg()Z",
                f"{indent}move-result v0",
                f"{indent}if-eqz v0, {next_lbl}",
                f"{indent}{ret_line}",
            ]
            del block
            changed += 1
            break

    if changed:
        file_path.write_text("\n".join(lines) + "\n", encoding="utf-8")
    return changed


def _patch_push_swipe_and_autostart_hooks(decompile_dir: Path) -> int:
    """Apply best-effort register-safe push-app allow hooks on BroadcastQueue/AutoStart/ProcessSceneCleaner."""
    changed = 0

    # 1. BroadcastQueueModernStubImpl.checkApplicationAutoStart: allow push-capable pkg before reject log
    bq = find_smali_file(decompile_dir, "com/android/server/am/BroadcastQueueModernStubImpl.smali")
    if bq:
        text = bq.read_text(encoding="utf-8", errors="ignore")
        if "cond_xiaomios_reject_as" not in text and 'const-string v2, " auto start"' in text:
            anchor = '    :cond_11\n    const-string v2, " auto start"'
            if anchor in text and "mContext:Landroid/content/Context;" in text and "return v17" in text:
                repl = (
                    "    :cond_11\n"
                    "    iget-object v4, v0, Lcom/android/server/am/BroadcastQueueModernStubImpl;->mContext:Landroid/content/Context;\n\n"
                    f"    invoke-static {{v4, v10}}, {HOOK_CLASS}->shouldAllowStartOrRestart(Landroid/content/Context;Ljava/lang/String;)Z\n\n"
                    "    move-result v4\n\n"
                    "    if-eqz v4, :cond_xiaomios_reject_as\n\n"
                    "    return v17\n\n"
                    "    :cond_xiaomios_reject_as\n"
                    '    const-string v2, " auto start"'
                )
                bq.write_text(text.replace(anchor, repl, 1), encoding="utf-8")
                print("[INFO]   ✓ BroadcastQueueModernStubImpl: push-capable auto-start allowlist enabled")
                changed += 1

    # 2. AutoStartManagerServiceStubImpl.isAllowStartService: allow push-capable pkg before reject log
    as_stub = find_smali_file(decompile_dir, "com/android/server/am/AutoStartManagerServiceStubImpl.smali")
    if as_stub:
        text = as_stub.read_text(encoding="utf-8", errors="ignore")
        if "cond_xiaomios_allow_svc_no" not in text:
            anchor = "    :cond_c\n    new-instance v8, Ljava/lang/StringBuilder;"
            if anchor in text and "isAllowStartService(Landroid/content/Context;Landroid/content/Intent;II)Z" in text:
                repl = (
                    "    :cond_c\n"
                    f"    invoke-static {{v14, v10}}, {HOOK_CLASS}->shouldAllowStartOrRestart(Landroid/content/Context;Ljava/lang/String;)Z\n\n"
                    "    move-result v7\n\n"
                    "    if-eqz v7, :cond_xiaomios_allow_svc_no\n\n"
                    "    return v3\n\n"
                    "    :cond_xiaomios_allow_svc_no\n"
                    "    new-instance v8, Ljava/lang/StringBuilder;"
                )
                as_stub.write_text(text.replace(anchor, repl, 1), encoding="utf-8")
                print("[INFO]   ✓ AutoStartManagerServiceStubImpl: push-capable service start allowlist enabled")
                changed += 1

    # 3. ProcessSceneCleaner: protect push-capable apps from Recents swipe-kill
    psc = find_smali_file(decompile_dir, "com/android/server/am/ProcessSceneCleaner.smali")
    if psc:
        text = psc.read_text(encoding="utf-8", errors="ignore")
        psc_changed = 0
        if "shouldProtectOnSwipe" not in text:
            # handleSwipeKill
            a_swipe = (
                "    if-nez v4, :cond_5\n\n"
                "    invoke-virtual {p1}, Lmiui/process/ProcessConfig;->getPolicy()I"
            )
            a_swipe_pat = re.compile(
                r"(    if-nez v4, :cond_5\n\n(?:    \.line \d+\n)?    invoke-virtual \{p1\}, Lmiui/process/ProcessConfig;->getPolicy\(\)I)"
            )
            m_s = a_swipe_pat.search(text)
            if m_s and "mContext:Landroid/content/Context;" in text:
                repl_s = (
                    "    if-nez v4, :cond_5\n\n"
                    "    iget-object v4, p0, Lcom/android/server/am/ProcessSceneCleaner;->mContext:Landroid/content/Context;\n\n"
                    f"    invoke-static {{v4, v0}}, {HOOK_CLASS}->shouldProtectOnSwipe(Landroid/content/Context;Ljava/lang/String;)Z\n\n"
                    "    move-result v4\n\n"
                    "    if-nez v4, :cond_5\n\n"
                    "    invoke-virtual {p1}, Lmiui/process/ProcessConfig;->getPolicy()I"
                )
                text = text[: m_s.start()] + repl_s + text[m_s.end() :]
                psc_changed += 1
            del a_swipe

            # killAppForHasOtherTask
            a_other_pat = re.compile(
                r"(    if-nez v2, :cond_2\n\n(?:    \.line \d+\n)?    invoke-virtual \{p0, v4\}, Lcom/android/server/am/ProcessSceneCleaner;->getKillReason\(I\)Ljava/lang/String;)"
            )
            m_o = a_other_pat.search(text)
            if m_o and "mContext:Landroid/content/Context;" in text:
                repl_o = (
                    "    if-nez v2, :cond_2\n\n"
                    "    iget-object v2, p0, Lcom/android/server/am/ProcessSceneCleaner;->mContext:Landroid/content/Context;\n\n"
                    "    iget-object v5, v3, Lcom/android/server/am/ProcessRecord;->info:Landroid/content/pm/ApplicationInfo;\n\n"
                    "    iget-object v5, v5, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;\n\n"
                    f"    invoke-static {{v2, v5}}, {HOOK_CLASS}->shouldProtectOnSwipe(Landroid/content/Context;Ljava/lang/String;)Z\n\n"
                    "    move-result v2\n\n"
                    "    if-nez v2, :cond_2\n\n"
                    "    invoke-virtual {p0, v4}, Lcom/android/server/am/ProcessSceneCleaner;->getKillReason(I)Ljava/lang/String;"
                )
                text = text[: m_o.start()] + repl_o + text[m_o.end() :]
                psc_changed += 1

        if psc_changed:
            psc.write_text(text, encoding="utf-8")
            print(f"[INFO]   ✓ ProcessSceneCleaner: swipe-kill protection for push-capable apps ({psc_changed})")
            changed += psc_changed

    return changed


def patch_miui_services(decompile_dir: Path, mode: str = "fcm_surgical") -> int:
    total = 0
    print(f"[INFO] [CNNotificationFix] Patching miui-services.jar (mode={mode})...")

    if mode == "fcm_surgical":
        # 0. Inject runtime-toggleable CnNotifFixHook helper class
        total += _inject_cn_hook_class(decompile_dir)

        # 1. Policy routing (HyperOS 4 PolicyManagerConfig + Domestic/International/PolicyMaker)
        pmc = find_smali_file(decompile_dir, "com/miui/server/greeze/PolicyManagerConfig.smali")
        if pmc:
            n = _patch_policy_manager_config(pmc)
            if n:
                print(f"[INFO]   ✓ PolicyManagerConfig: hooked isCnModel/setCnModel via CnNotifFixHook ({n})")
                total += n

        dpm = find_smali_file(decompile_dir, "com/miui/server/greeze/DomesticPolicyManager.smali")
        if dpm:
            n = _inject_hook_bool_return(
                dpm, "deferBroadcast(Ljava/lang/String;)Z", "keepGms", 0, ":cond_xiaomios_defer"
            )
            if n:
                print(f"[INFO]   ✓ DomesticPolicyManager.deferBroadcast gated via keepGms() ({n})")
                total += n
            n_defer = _patch_domestic_defer_broadcast(dpm)
            if n_defer:
                print(f"[INFO]   ✓ DomesticPolicyManager.CN_DEFER_BROADCAST bypassed ({n_defer})")
                total += n_defer

        ipm = find_smali_file(decompile_dir, "com/miui/server/greeze/InternationalPolicyManager.smali")
        if ipm:
            n = _patch_international_policy_manager(ipm)
            if n:
                print(f"[INFO]   ✓ InternationalPolicyManager.isPushApp threshold lowered (6->1) ({n})")
                total += n

        pmaker = find_smali_file(decompile_dir, "com/miui/server/greeze/power/PolicyMaker.smali")
        if pmaker:
            n = _patch_policy_maker(pmaker)
            if n:
                print(f"[INFO]   ✓ PolicyMaker: ConfigManager.isGlobal gated via keepGms() ({n})")
                total += n

        # 2. Greeze & Aurogon GMS protection (toggleable via persist.sys.notiffix.keep_gms)
        greeze = find_smali_file(decompile_dir, "com/miui/server/greeze/GreezeManagerService.smali")
        if greeze:
            for desc, count in (
                (
                    "GreezeManagerService.triggerGMSLimitAction",
                    _inject_hook_void_return(
                        greeze, "triggerGMSLimitAction", "keepGms", ":cond_xiaomios_gms_limit"
                    ),
                ),
                (
                    "GreezeManagerService.isGmsApp",
                    _inject_hook_bool_return(
                        greeze, "isGmsApp", "keepGms", 0, ":cond_xiaomios_is_gms"
                    ),
                ),
                (
                    "GreezeManagerService.updateGmsNetStatus",
                    _patch_greeze_update_gms_net(greeze),
                ),
                (
                    "GreezeManagerService.isAllowByGoogleFreeze",
                    _patch_greeze_allow_by_google_freeze(greeze),
                ),
                (
                    "GreezeManagerService.isAllowBroadcast (screen-off GMS)",
                    _patch_greeze_is_allow_broadcast(greeze),
                ),
            ):
                if count:
                    print(f"[INFO]   ✓ {desc} patched ({count})")
                    total += count

        total += _patch_greeze_gms_inner_runnables(decompile_dir)

        aurogon = find_smali_file(decompile_dir, "com/miui/server/greeze/AurogonFilterManager.smali")
        if aurogon:
            n = _inject_aurogon_gms_shield(aurogon, use_hook=True)
            if n:
                print("[INFO]   ✓ AurogonFilterManager.filter: injected GMS CANNOT_FREEZE shield")
                total += n

        immobulus = find_smali_file(decompile_dir, "com/miui/server/greeze/AurogonImmobulusMode.smali")
        if immobulus:
            n = _patch_aurogon_immobulus_quick_freeze(immobulus)
            if n:
                print(f"[INFO]   ✓ AurogonImmobulusMode.triggerQuickFreezeAction: screen-off GMS bypass ({n})")
                total += n

        # 3. AutoStart / Swipe-kill / International-build gates (runtime-toggleable)
        as_stub = find_smali_file(decompile_dir, "com/android/server/am/AutoStartManagerServiceStubImpl.smali")
        if as_stub:
            n = _patch_autostart_restart(as_stub)
            if n:
                print(f"[INFO]   ✓ AutoStartManagerServiceStubImpl.canRestartServiceLocked gated ({n})")
                total += n

        method_hook_map = {
            "BroadcastQueueModernStubImpl.smali": {
                "isInternationalSpecialAction": "isEnabled",
            },
            "ProcessManagerService.smali": {
                "isForceStopEnable": "isEnabled",
            },
            "ProcessSceneCleaner.smali": {
                "handleSwipeKill": "protectSwipe",
                "killAppForHasOtherTask": "protectSwipe",
            },
        }
        for rel in CN_GATE_CLASSES:
            f = find_smali_file(decompile_dir, rel)
            if f:
                n = _replace_international_checks_with_hook(
                    f, default_hook="bypassBg", method_hooks=method_hook_map.get(f.name)
                )
                if n:
                    print(f"[INFO]   ✓ {f.name}: {n} international-build check(s) hooked")
                    total += n

        total += _patch_push_swipe_and_autostart_hooks(decompile_dir)

        # 4. Preserve legacy PolicyManager.CN_MODEL in fcm_surgical mode for battery life
        policy = find_smali_file(decompile_dir, "com/miui/server/greeze/PolicyManager.smali")
        if policy:
            print("[INFO]   • PolicyManager.CN_MODEL preserved (fcm_surgical mode keeps kernel freezer for battery life)")

    else:
        # Standard static mode (backwards-compatible with older MIUI/HyperOS)
        greeze = find_smali_file(decompile_dir, "com/miui/server/greeze/GreezeManagerService.smali")
        if greeze:
            from smali_utils import force_method_return_const, force_method_return_void

            n1 = force_method_return_void(greeze, "triggerGMSLimitAction")
            n2 = force_method_return_const(greeze, "isGmsApp", 0)
            if n1:
                print(f"[INFO]   ✓ GreezeManagerService.triggerGMSLimitAction neutralized ({n1})")
                total += n1
            if n2:
                print(f"[INFO]   ✓ GreezeManagerService.isGmsApp forced false ({n2})")
                total += n2

        aurogon = find_smali_file(decompile_dir, "com/miui/server/greeze/AurogonFilterManager.smali")
        if aurogon:
            n = _inject_aurogon_gms_shield(aurogon, use_hook=False)
            if n:
                print("[INFO]   ✓ AurogonFilterManager.filter: injected GMS CANNOT_FREEZE shield")
                total += n

        for rel in CN_GATE_CLASSES:
            f = find_smali_file(decompile_dir, rel)
            if f:
                n = replace_is_international_build_checks(f)
                if n:
                    print(f"[INFO]   ✓ {f.name}: {n} international-build check(s) patched")
                    total += n

        domestic = find_smali_file(decompile_dir, "com/miui/server/greeze/DomesticPolicyManager.smali")
        if domestic:
            n = _patch_domestic_defer_broadcast(domestic)
            if n:
                print(f"[INFO]   ✓ DomesticPolicyManager.CN_DEFER_BROADCAST bypassed ({n})")
                total += n

        policy_maker = find_smali_file(decompile_dir, "com/miui/server/greeze/power/PolicyMaker.smali")
        if policy_maker:
            n = _force_field_sget_const(policy_maker, "Lcom/miui/server/greeze/power/ConfigManager;->isGlobal:Z", 1)
            if n:
                print(f"[INFO]   ✓ PolicyMaker: ConfigManager.isGlobal forced true ({n})")
                total += n

        policy = find_smali_file(decompile_dir, "com/miui/server/greeze/PolicyManager.smali")
        if policy:
            n = _force_field_sput_false(policy, "Lcom/miui/server/greeze/PolicyManager;->CN_MODEL:Z")
            if n:
                print(f"[INFO]   ✓ PolicyManager.smali: CN_MODEL forced false ({n})")
                total += n

        policy_cfg = find_smali_file(decompile_dir, "com/miui/server/greeze/PolicyManagerConfig.smali")
        if policy_cfg:
            n = _force_field_sget_const(policy_cfg, "Lcom/miui/server/greeze/PolicyManagerConfig;->sCnModel:Z", 0)
            n += _force_field_sput_false(policy_cfg, "Lcom/miui/server/greeze/PolicyManagerConfig;->sCnModel:Z")
            if n:
                print(f"[INFO]   ✓ PolicyManagerConfig.smali: sCnModel forced false ({n})")
                total += n

    print(f"[INFO] [CNNotificationFix] Complete ({total} edits)")
    return total


def main() -> int:
    parser = argparse.ArgumentParser(description="MIUI/HyperOS A12-A17+ CN Notification & FCM Fix")
    parser.add_argument("--dir", required=True, type=Path)
    parser.add_argument("--mode", choices=["fcm_surgical", "standard"], default="fcm_surgical")
    args = parser.parse_args()

    if not args.dir.is_dir():
        print(f"[ERROR] Decompile directory not found: {args.dir}", file=sys.stderr)
        return 1

    patch_miui_services(args.dir, mode=args.mode)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
