#!/usr/bin/env python3
"""Universal Extended Power Menu patcher for MIUI / HyperOS Android 12-17+.

Supports BOTH modded MiuiSystemUI (Xiaomi.eu / HyperHT) AND stock MiuiSystemUI.apk!

  framework.jar (--target framework):
    - Surgically converts IStatusBarService.reboot(Z)V -> reboot(I)V (+ readInt/writeInt).

  services.jar (--target services):
    - Surgically converts StatusBarManagerService.reboot(Z)V -> reboot(I)V in-place
      (without overwriting the whole StatusBarManagerService.smali class):
        0 (default) -> "userrequested" (Normal Reboot)
        1           -> "safemode"      (Safe Mode)
        2           -> "recovery"      (Recovery)
        3           -> "bootloader"    (Fastboot / Bootloader)
        4           -> "fastboot"      (FastbootD)

  MiuiSystemUI.apk (--target miui-systemui --apk <in.apk> --out <out.apk> --apktool <apktool.jar>):
    - DEX-only patching (keeps AndroidManifest.xml, resources.arsc, res/, lib/, META-INF/
      100% byte-exact untouched with proper 4-byte / 16KB alignment!).
    - Hooks GlobalActionsComponent.handleShowGlobalActionsMenu() (and handleShowOrHideGlobalActionsMenu()
      on HyperOS 4) to launch XiaomiOSPowerMenu: a fullscreen frosted-glass 3-Pill HyperOS
      vertical slider Power Menu (Fastboot/Recovery | Power off/Reboot | Airplane/Silent)
      with Vietnamese/English localization, haptic feedback, and spring physics — ZERO LSPosed
      and ZERO external APK resources required.
    - Updates all IStatusBarService.reboot(Z)V callers (GlobalActionsComponent,
      ShutdownInteractor$LocalReceiver, ShutDownPasswordUtils$LocalReceiver, etc.) to reboot(I)V.
"""

from __future__ import annotations

import argparse
import re
import shutil
import subprocess
import sys
import tempfile
import zipfile
from pathlib import Path

from smali_utils import _iter_method_spans, find_smali_file, find_smali_files_containing

DEFAULT_UI_PACK_DIR = (
    Path(__file__).resolve().parent.parent.parent / "templates" / "smali-packs" / "extended_power_menu_ui"
)

REBOOT_TASK_CLASS = "Lcom/android/server/statusbar/StatusBarManagerService$XiaomiOSRebootTask;"
REBOOT_TASK_SMALI = """.class final Lcom/android/server/statusbar/StatusBarManagerService$XiaomiOSRebootTask;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final mReason:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/statusbar/StatusBarManagerService$XiaomiOSRebootTask;->mReason:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget-object v0, p0, Lcom/android/server/statusbar/StatusBarManagerService$XiaomiOSRebootTask;->mReason:Ljava/lang/String;

    invoke-static {v0}, Lcom/android/server/statusbar/StatusBarManagerService;->xiaomiosRebootRun(Ljava/lang/String;)V

    return-void
.end method
"""


def _patch_method_sig_reboot(file_path: Path) -> int:
    text = file_path.read_text(encoding="utf-8", errors="ignore")
    new_text, count = re.subn(r"(?m)^(\.method[^\n]*\breboot)\(Z\)V\b", r"\1(I)V", text)
    if count:
        file_path.write_text(new_text, encoding="utf-8")
    return count


def _patch_stub(file_path: Path) -> int:
    """Register-agnostically convert Parcel.readBoolean()Z -> readInt()I + reboot(Z)V -> reboot(I)V in IStatusBarService$Stub."""
    lines = file_path.read_text(encoding="utf-8", errors="ignore").splitlines()
    changed = 0
    for i, line in enumerate(lines):
        if "Lcom/android/internal/statusbar/IStatusBarService$Stub;->reboot(Z)V" in line or (
            "->reboot(Z)V" in line and "IStatusBarService" in line
        ):
            for j in range(i - 1, max(-1, i - 13), -1):
                if "Landroid/os/Parcel;->readBoolean()Z" in lines[j]:
                    lines[j] = lines[j].replace("Landroid/os/Parcel;->readBoolean()Z", "Landroid/os/Parcel;->readInt()I")
                    break
            lines[i] = lines[i].replace("->reboot(Z)V", "->reboot(I)V")
            changed += 1

    if changed:
        file_path.write_text("\n".join(lines) + "\n", encoding="utf-8")
    return changed


def _patch_proxy(file_path: Path) -> int:
    """Register-agnostically convert reboot(Z)V -> reboot(I)V and writeBoolean(Z)V -> writeInt(I)V in Proxy."""
    lines = file_path.read_text(encoding="utf-8", errors="ignore").splitlines()
    changed = 0
    in_reboot = False
    for i, line in enumerate(lines):
        st = line.strip()
        if st.startswith(".method ") and " reboot(Z)V" in st:
            lines[i] = line.replace("reboot(Z)V", "reboot(I)V")
            in_reboot = True
            changed += 1
        elif in_reboot:
            if "Landroid/os/Parcel;->writeBoolean(Z)V" in line:
                lines[i] = line.replace("Landroid/os/Parcel;->writeBoolean(Z)V", "Landroid/os/Parcel;->writeInt(I)V")
            elif st.startswith(".end method"):
                in_reboot = False

    if changed:
        file_path.write_text("\n".join(lines) + "\n", encoding="utf-8")
    return changed


def patch_framework(decompile_dir: Path) -> int:
    total = 0
    print("[INFO] [ExtendedPowerMenu] Patching framework.jar (IStatusBarService AIDL)...")

    for rel in (
        "com/android/internal/statusbar/IStatusBarService.smali",
        "com/android/internal/statusbar/IStatusBarService$Default.smali",
    ):
        f = find_smali_file(decompile_dir, rel)
        if f:
            n = _patch_method_sig_reboot(f)
            if n:
                print(f"[INFO]   ✓ {f.name}: reboot(Z)V -> reboot(I)V")
                total += n

    stub = find_smali_file(decompile_dir, "com/android/internal/statusbar/IStatusBarService$Stub.smali")
    if stub:
        n = _patch_stub(stub)
        if n:
            print(f"[INFO]   ✓ {stub.name}: readBoolean/reboot(Z)V -> readInt/reboot(I)V")
            total += n

    proxy = find_smali_file(decompile_dir, "com/android/internal/statusbar/IStatusBarService$Stub$Proxy.smali")
    if proxy:
        n = _patch_proxy(proxy)
        if n:
            print(f"[INFO]   ✓ {proxy.name}: writeBoolean/reboot(Z)V -> writeInt/reboot(I)V")
            total += n

    print(f"[INFO] [ExtendedPowerMenu] framework.jar complete ({total} edit(s))")
    return total


def patch_services(decompile_dir: Path) -> int:
    total = 0
    print("[INFO] [ExtendedPowerMenu] Patching services.jar (StatusBarManagerService)...")

    sbms = find_smali_file(decompile_dir, "com/android/server/statusbar/StatusBarManagerService.smali")
    if not sbms:
        print("[WARN] [ExtendedPowerMenu] StatusBarManagerService.smali not found")
        return 0

    text = sbms.read_text(encoding="utf-8", errors="ignore")
    lines = text.splitlines()

    has_reboot_int = any(re.match(r"^\.method\s+.*\breboot\(I\)V\s*$", ln.strip()) for ln in lines)
    has_helper = "xiaomiosRebootRun(Ljava/lang/String;)V" in text

    has_enforce_valid_user = "->enforceValidCallingUser()V" in text
    has_shutdown_checkpoints = "ShutdownCheckPoints;->recordCheckPoint(ILjava/lang/String;)V" in text
    has_prepare_shutdown = "->prepareForPossibleShutdown()V" in text
    has_get_ui_context = "->getUiContext()Landroid/content/Context;" in text

    if not has_reboot_int:
        spans = [
            (s, e, h)
            for s, e, h in _iter_method_spans(lines)
            if " reboot(Z)V" in h
        ]
        if not spans:
            print("[WARN] [ExtendedPowerMenu] StatusBarManagerService.reboot(Z)V not found")
            return 0

        s, e, header = spans[0]
        new_header = header.replace("reboot(Z)V", "reboot(I)V")

        body: list[str] = [
            "    .locals 5",
            "",
            "    invoke-direct {p0}, Lcom/android/server/statusbar/StatusBarManagerService;->enforceStatusBarService()V",
        ]
        if has_enforce_valid_user:
            body.extend([
                "",
                "    invoke-direct {p0}, Lcom/android/server/statusbar/StatusBarManagerService;->enforceValidCallingUser()V",
            ])

        body.extend([
            "",
            "    const/4 v0, 0x1",
            "    if-ne p1, v0, :cond_epm_chk2",
            "    const-string/jumbo v0, \"safemode\"",
            "    goto :goto_epm_reason",
            "",
            "    :cond_epm_chk2",
            "    const/4 v0, 0x2",
            "    if-ne p1, v0, :cond_epm_chk3",
            "    const-string/jumbo v0, \"recovery\"",
            "    goto :goto_epm_reason",
            "",
            "    :cond_epm_chk3",
            "    const/4 v0, 0x3",
            "    if-ne p1, v0, :cond_epm_chk4",
            "    const-string v0, \"bootloader\"",
            "    goto :goto_epm_reason",
            "",
            "    :cond_epm_chk4",
            "    const/4 v0, 0x4",
            "    if-ne p1, v0, :cond_epm_default",
            "    const-string v0, \"fastboot\"",
            "    goto :goto_epm_reason",
            "",
            "    :cond_epm_default",
            "    const-string/jumbo v0, \"userrequested\"",
            "",
            "    :goto_epm_reason",
        ])

        if has_shutdown_checkpoints:
            body.extend([
                "    invoke-static {}, Landroid/os/Binder;->getCallingPid()I",
                "    move-result v1",
                "    invoke-static {v1, v0}, Lcom/android/server/power/ShutdownCheckPoints;->recordCheckPoint(ILjava/lang/String;)V",
                "",
            ])

        body.extend([
            "    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J",
            "    move-result-wide v1",
            "",
            "    :try_start_epm",
        ])

        if has_prepare_shutdown:
            body.extend([
                "    iget-object v3, p0, Lcom/android/server/statusbar/StatusBarManagerService;->mNotificationDelegate:Lcom/android/server/notification/NotificationDelegate;",
                "    if-eqz v3, :cond_epm_post",
                "    invoke-interface {v3}, Lcom/android/server/notification/NotificationDelegate;->prepareForPossibleShutdown()V",
                "",
                "    :cond_epm_post",
            ])

        body.extend([
            "    iget-object v3, p0, Lcom/android/server/statusbar/StatusBarManagerService;->mHandler:Landroid/os/Handler;",
            f"    new-instance v4, {REBOOT_TASK_CLASS}",
            f"    invoke-direct {{v4, v0}}, {REBOOT_TASK_CLASS}-><init>(Ljava/lang/String;)V",
            "    invoke-virtual {v3, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z",
            "    :try_end_epm",
            "    .catchall {:try_start_epm .. :try_end_epm} :catchall_epm",
            "",
            "    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V",
            "    return-void",
            "",
            "    :catchall_epm",
            "    move-exception v3",
            "    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V",
            "    throw v3",
        ])

        lines[s] = new_header
        lines[s + 1 : e] = body
        total += 1
        print("[INFO]   ✓ StatusBarManagerService.reboot(Z)V -> reboot(I)V (0=normal, 1=safemode, 2=recovery, 3=bootloader, 4=fastbootd)")

    if not has_helper:
        if has_get_ui_context:
            ctx_fetch = [
                "    invoke-static {}, Lcom/android/server/statusbar/StatusBarManagerService;->getUiContext()Landroid/content/Context;",
                "    move-result-object v0",
            ]
        else:
            ctx_fetch = [
                "    invoke-static {}, Landroid/app/ActivityThread;->currentActivityThread()Landroid/app/ActivityThread;",
                "    move-result-object v0",
                "    invoke-virtual {v0}, Landroid/app/ActivityThread;->getSystemUiContext()Landroid/app/ContextImpl;",
                "    move-result-object v0",
            ]

        helper_method = [
            "",
            ".method static synthetic xiaomiosRebootRun(Ljava/lang/String;)V",
            "    .locals 2",
            "",
            "    const-string/jumbo v0, \"safemode\"",
            "    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z",
            "    move-result v0",
            "    if-eqz v0, :cond_epm_run_normal",
            "",
            *ctx_fetch,
            "    const/4 v1, 0x1",
            "    invoke-static {v0, v1}, Lcom/android/server/power/ShutdownThread;->rebootSafeMode(Landroid/content/Context;Z)V",
            "    return-void",
            "",
            "    :cond_epm_run_normal",
            *ctx_fetch,
            "    const/4 v1, 0x0",
            "    invoke-static {v0, p0, v1}, Lcom/android/server/power/ShutdownThread;->reboot(Landroid/content/Context;Ljava/lang/String;Z)V",
            "    return-void",
            ".end method",
        ]
        lines.extend(helper_method)
        total += 1

    if total:
        sbms.write_text("\n".join(lines) + "\n", encoding="utf-8")

    task_file = sbms.parent / "StatusBarManagerService$XiaomiOSRebootTask.smali"
    if not task_file.is_file() or task_file.read_text(encoding="utf-8", errors="ignore") != REBOOT_TASK_SMALI:
        task_file.write_text(REBOOT_TASK_SMALI, encoding="utf-8")
        total += 1
        print(f"[INFO]   ✓ Wrote {task_file.name}")

    print(f"[INFO] [ExtendedPowerMenu] services.jar complete ({total} edit(s))")
    return total


def _inject_global_actions_menu_hook(gac_path: Path) -> int:
    """Hook handleShowGlobalActionsMenu()V (and handleShowOrHideGlobalActionsMenu()V on HyperOS 4)."""
    lines = gac_path.read_text(encoding="utf-8", errors="ignore").splitlines()
    hook_specs = [
        (
            "handleShowGlobalActionsMenu()V",
            "Lcom/android/systemui/globalactions/XiaomiOSPowerMenu;->show(Lcom/android/systemui/globalactions/GlobalActionsComponent;)Z",
            ":cond_xiaomios_pm_stock",
        ),
        (
            "handleShowOrHideGlobalActionsMenu()V",
            "Lcom/android/systemui/globalactions/XiaomiOSPowerMenu;->showOrHide(Lcom/android/systemui/globalactions/GlobalActionsComponent;)Z",
            ":cond_xiaomios_pm_toggle",
        ),
    ]

    edits = 0
    for method_sig, hook_call, fallback_label in hook_specs:
        sig_pat = re.compile(rf"\b{re.escape(method_sig)}$")
        for start, end, header in _iter_method_spans(lines):
            if not sig_pat.search(header.strip()):
                continue
            body_text = "\n".join(lines[start : end + 1])
            if hook_call in body_text:
                break

            reg_idx = -1
            for i in range(start + 1, end):
                stripped = lines[i].strip()
                m_loc = re.match(r"^\.locals\s+(\d+)$", stripped)
                if m_loc:
                    reg_idx = i
                    if int(m_loc.group(1)) < 1:
                        lines[i] = "    .locals 1"
                    break
                m_reg = re.match(r"^\.registers\s+(\d+)$", stripped)
                if m_reg:
                    reg_idx = i
                    if int(m_reg.group(1)) < 2:
                        lines[i] = "    .registers 2"
                    break

            if reg_idx == -1:
                continue

            ins_idx = reg_idx + 1
            while ins_idx < end:
                s = lines[ins_idx].strip()
                if s.startswith(".annotation"):
                    ins_idx += 1
                    while ins_idx < end and lines[ins_idx].strip() != ".end annotation":
                        ins_idx += 1
                    ins_idx += 1
                    continue
                if s == "" or s.startswith("#") or s.startswith(".param") or s == ".end param" or s == ".prologue":
                    ins_idx += 1
                    continue
                break

            snippet = [
                f"    invoke-static {{p0}}, {hook_call}",
                "    move-result v0",
                f"    if-eqz v0, {fallback_label}",
                "    return-void",
                f"    {fallback_label}",
            ]
            lines[ins_idx:ins_idx] = snippet
            edits += 1
            print(f"[INFO]   ✓ {gac_path.name}: hooked {method_sig} -> XiaomiOSPowerMenu")
            break

    if edits:
        gac_path.write_text("\n".join(lines) + "\n", encoding="utf-8")
    return edits


def patch_miui_systemui_smali(
    decompile_dir: Path,
    ui_pack_dir: Path = DEFAULT_UI_PACK_DIR,
    sync_reboot_only: bool = False,
) -> int:
    """Patch decompiled MiuiSystemUI smali tree for Stock-ROM 3-Pill Extended Power Menu."""
    total = 0
    print(f"[INFO] [ExtendedPowerMenu] Patching MiuiSystemUI smali (sync_reboot_only={sync_reboot_only})...")

    # 1. Hook GlobalActionsComponent.handleShowGlobalActionsMenu() (+ handleShowOrHideGlobalActionsMenu() on HyperOS 4)
    if not sync_reboot_only:
        gac = find_smali_file(decompile_dir, "com/android/systemui/globalactions/GlobalActionsComponent.smali")
        if gac:
            total += _inject_global_actions_menu_hook(gac)
        else:
            print("[WARN]   GlobalActionsComponent.smali not found in MiuiSystemUI")

    # 2. Update ALL IStatusBarService->reboot(Z)V callers across SystemUI
    #    (GlobalActionsComponent, ShutdownInteractor$LocalReceiver, ShutDownPasswordUtils$LocalReceiver, etc.)
    callers = find_smali_files_containing(decompile_dir, "Lcom/android/internal/statusbar/IStatusBarService;->reboot(Z)V")
    for f in callers:
        text = f.read_text(encoding="utf-8", errors="ignore")
        new_text = text.replace(
            "Lcom/android/internal/statusbar/IStatusBarService;->reboot(Z)V",
            "Lcom/android/internal/statusbar/IStatusBarService;->reboot(I)V",
        )
        if new_text != text:
            f.write_text(new_text, encoding="utf-8")
            print(f"[INFO]   ✓ {f.name}: synced IStatusBarService.reboot(Z)V -> reboot(I)V")
            total += 1

    # 3. Inject compiled XiaomiOSPowerMenu 3-Pill Glass UI smali pack into fresh smali_classes<N+1>
    if not sync_reboot_only and not find_smali_file(decompile_dir, "com/android/systemui/globalactions/XiaomiOSPowerMenu.smali"):
        if not ui_pack_dir.is_dir():
            raise FileNotFoundError(f"Extended Power Menu UI smali pack not found: {ui_pack_dir}")
        smali_files = sorted(ui_pack_dir.rglob("*.smali"))
        if not smali_files:
            raise RuntimeError(f"No .smali files found in UI smali pack: {ui_pack_dir}")

        max_num = 1
        for entry in decompile_dir.iterdir():
            if entry.is_dir() and entry.name.startswith("smali_classes"):
                suffix = entry.name[len("smali_classes"):]
                if suffix.isdigit() and int(suffix) > max_num:
                    max_num = int(suffix)
        target_root = decompile_dir / f"smali_classes{max_num + 1}"
        for src in smali_files:
            rel = src.relative_to(ui_pack_dir)
            dst = target_root / rel
            dst.parent.mkdir(parents=True, exist_ok=True)
            shutil.copy2(src, dst)
        print(f"[INFO]   ✓ Injected {len(smali_files)} XiaomiOSPowerMenu UI smali files into smali_classes{max_num + 1}/")
        total += len(smali_files)

    print(f"[INFO] [ExtendedPowerMenu] MiuiSystemUI smali complete ({total} edit(s))")
    return total


def _write_aligned_stored(zout: zipfile.ZipFile, zinfo: zipfile.ZipInfo, data: bytes, align: int) -> None:
    """Write a ZIP_STORED entry aligned to `align` bytes (4 for arsc/dex, 4096/16384 for .so)."""
    # Local file header size = 30 + len(filename) + len(extra)
    cur_pos = zout.fp.tell()
    fname_len = len(zinfo.filename.encode("utf-8"))
    base_data_offset = cur_pos + 30 + fname_len
    rem = base_data_offset % align
    pad = (align - rem) % align
    new_info = zipfile.ZipInfo(filename=zinfo.filename, date_time=zinfo.date_time)
    new_info.compress_type = zipfile.ZIP_STORED
    new_info.external_attr = zinfo.external_attr
    new_info.extra = b"\x00" * pad
    zout.writestr(new_info, data, compress_type=zipfile.ZIP_STORED)


def patch_miui_systemui_apk(
    apk_in: Path,
    apk_out: Path,
    apktool_jar: Path,
    ui_pack_dir: Path = DEFAULT_UI_PACK_DIR,
    sync_reboot_only: bool = False,
) -> int:
    """DEX-only surgical patching of stock MiuiSystemUI.apk (preserves resources.arsc & alignment)."""
    if not apk_in.is_file():
        raise FileNotFoundError(f"MiuiSystemUI.apk not found: {apk_in}")
    if not apktool_jar.is_file():
        raise FileNotFoundError(f"apktool.jar not found: {apktool_jar}")

    with tempfile.TemporaryDirectory(prefix="xiaomios_sysui_") as tmp:
        tmp_dir = Path(tmp)
        dex_jar = tmp_dir / "sysui_dex.jar"
        dec_dir = tmp_dir / "sysui_dec"
        built_jar = tmp_dir / "sysui_dex_built.jar"

        # 1. Extract only classes*.dex into a pure-DEX jar so apktool NEVER touches resources/manifest
        orig_dex_names: list[str] = []
        with zipfile.ZipFile(apk_in, "r") as zin, zipfile.ZipFile(dex_jar, "w", compression=zipfile.ZIP_STORED) as zdex:
            for item in zin.infolist():
                if re.fullmatch(r"classes\d*\.dex", item.filename):
                    orig_dex_names.append(item.filename)
                    zdex.writestr(item.filename, zin.read(item.filename))

        if not orig_dex_names:
            raise RuntimeError(f"No classes*.dex found inside {apk_in}")

        print(f"[INFO] [ExtendedPowerMenu] Decompiling {len(orig_dex_names)} DEX file(s) from {apk_in.name} (resources untouched)...")
        subprocess.run(
            ["java", "-Xmx1536m", "-jar", str(apktool_jar), "d", "-f", "-r", str(dex_jar), "-o", str(dec_dir)],
            check=True,
        )

        edits = patch_miui_systemui_smali(dec_dir, ui_pack_dir=ui_pack_dir, sync_reboot_only=sync_reboot_only)
        if edits == 0:
            shutil.copy2(apk_in, apk_out)
            return 0

        print(f"[INFO] [ExtendedPowerMenu] Recompiling patched DEX files for {apk_in.name}...")
        subprocess.run(
            ["java", "-Xmx1536m", "-jar", str(apktool_jar), "b", str(dec_dir), "-o", str(built_jar)],
            check=True,
        )

        new_dex_map: dict[str, bytes] = {}
        with zipfile.ZipFile(built_jar, "r") as zb:
            for name in sorted(zb.namelist()):
                if re.fullmatch(r"classes\d*\.dex", name):
                    new_dex_map[name] = zb.read(name)

        # 2. Repack APK preserving all non-DEX entries byte-exact + 4-byte / 16KB alignment for STORED files
        apk_out.parent.mkdir(parents=True, exist_ok=True)
        written_dex: set[str] = set()
        with zipfile.ZipFile(apk_in, "r") as zin, zipfile.ZipFile(apk_out, "w") as zout:
            for item in zin.infolist():
                name = item.filename
                if name in new_dex_map:
                    data = new_dex_map[name]
                    written_dex.add(name)
                    if item.compress_type == zipfile.ZIP_STORED:
                        _write_aligned_stored(zout, item, data, align=4)
                    else:
                        zout.writestr(item, data)
                else:
                    data = zin.read(name)
                    if item.compress_type == zipfile.ZIP_STORED:
                        align = 16384 if name.endswith(".so") else 4
                        _write_aligned_stored(zout, item, data, align=align)
                    else:
                        out_info = zipfile.ZipInfo(filename=name, date_time=item.date_time)
                        out_info.compress_type = item.compress_type
                        out_info.external_attr = item.external_attr
                        zout.writestr(out_info, data, compress_type=item.compress_type)

            # Append any newly created classes<N+1>.dex (stored & 4-byte aligned)
            for name in sorted(new_dex_map.keys()):
                if name not in written_dex:
                    zinfo = zipfile.ZipInfo(filename=name, date_time=(2026, 1, 1, 0, 0, 0))
                    _write_aligned_stored(zout, zinfo, new_dex_map[name], align=4)

        print(f"[INFO] [ExtendedPowerMenu] ✓ Built {apk_out.name} ({len(new_dex_map)} DEX files, resources & alignment preserved)")
        return edits


def main() -> int:
    parser = argparse.ArgumentParser(description="MIUI/HyperOS A12-A17+ Extended Power Menu Patcher")
    parser.add_argument("--target", required=True, choices=["framework", "services", "miui-systemui"])
    parser.add_argument("--dir", type=Path, help="Decompiled smali directory (for framework/services)")
    parser.add_argument("--apk", type=Path, help="Input stock MiuiSystemUI.apk (for --target miui-systemui)")
    parser.add_argument("--out", type=Path, help="Output patched MiuiSystemUI.apk")
    parser.add_argument("--apktool", type=Path, help="Path to apktool.jar")
    parser.add_argument("--ui-pack-dir", type=Path, default=DEFAULT_UI_PACK_DIR, help="Path to XiaomiOSPowerMenu smali pack")
    parser.add_argument("--sync-reboot-only", action="store_true", help="Only sync reboot(Z)->reboot(I) without replacing Power Menu UI")
    args = parser.parse_args()

    if args.target == "miui-systemui":
        if not args.apk or not args.out or not args.apktool:
            print("[ERROR] --apk, --out, and --apktool are required for --target miui-systemui", file=sys.stderr)
            return 1
        patch_miui_systemui_apk(
            args.apk,
            args.out,
            args.apktool,
            ui_pack_dir=args.ui_pack_dir,
            sync_reboot_only=args.sync_reboot_only,
        )
        return 0

    if not args.dir or not args.dir.is_dir():
        print(f"[ERROR] Decompile directory not found: {args.dir}", file=sys.stderr)
        return 1

    if args.target == "framework":
        patch_framework(args.dir)
    else:
        patch_services(args.dir)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
