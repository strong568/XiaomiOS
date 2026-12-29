#!/usr/bin/env python3
"""HyperOS 4 MiuiSystemUI.apk Mod Pack Patcher (DEX-only, preserves resources.arsc & alignment).

Applies the 6 HyperHT-style SystemUI mods discovered on OS4.0.2.0.XPKTWXM (Android 17):
  1. header_weather   - Notification header weather (nothing/ducdeptrai/weather/HeaderWeather*)
  2. dual_signal      - DualSignal stacked bars + TypeSideLayout (com/mod/dualsignal/*),
                        with dynamic public.xml remapping of the 4 dimen IDs
  3. notif_app_icon   - Toggleable app icons on notifications (notification_use_app_icon,
                        SettingsManager$13 + NotificationSettings + NotificationSettingsHelper
                        + IconManager/NotificationViewWrapper/NotifImageUtil)
  4. mi17_privacy     - AON OwnerPrivacyHost + KeyguardCardGate + ShadeNotificationPolicy
                        (com/miui/systemui/mi17/*)
  5. data_usage       - Enable Control Center data usage listener on Global builds
  6. ime_bottom       - Enable CN IME bottom bar branch in NavigationBar on Global builds

Can also run Extended Power Menu (`extended_power_menu.patch_miui_systemui_smali`) in the
same single DEX-only decompile/rebuild pass via `--with-extended-power-menu`.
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

from smali_utils import find_smali_file

DEFAULT_PACK_DIR = (
    Path(__file__).resolve().parent.parent.parent / "templates" / "systemui-hyperos4" / "smali"
)

# Stock OS4.0.2.0.XPKTWXM dimen IDs inside TypeSideLayout.smali -> resource names
TYPE_SIDE_DIMEN_MAP: dict[str, str] = {
    "0x7f071956": "statusbar_signal_size",
    "0x7f07192a": "status_bar_mobile_type_half_to_top_distance",
    "0x7f071929": "status_bar_mobile_type_half_margin_end_offset",
    "0x7f071927": "status_bar_mobile_type_available_half_offset",
}


def _next_smali_classes_dir(dec_dir: Path) -> Path:
    max_num = 1
    for entry in dec_dir.iterdir():
        if entry.is_dir() and entry.name.startswith("smali_classes"):
            suffix = entry.name[len("smali_classes"):]
            if suffix.isdigit() and int(suffix) > max_num:
                max_num = int(suffix)
    return dec_dir / f"smali_classes{max_num + 1}"


def _find_method_bounds(lines: list[str], header_substr: str) -> tuple[int, int] | None:
    start = None
    for idx, ln in enumerate(lines):
        if start is None:
            if ln.startswith(".method ") and header_substr in ln:
                start = idx
        elif ln.strip() == ".end method":
            return start, idx
    return None


def _replace_once(text: str, old: str, new: str, marker: str, label: str) -> tuple[str, int]:
    if marker in text:
        return text, 0
    if old not in text:
        print(f"[WARN]   [HyperOS4SystemUI] Anchor not found for {label}")
        return text, 0
    return text.replace(old, new, 1), 1


def _resolve_dimen_ids_from_apk(apk_in: Path, apktool_jar: Path) -> dict[str, str]:
    """Decode only public.xml (via apktool d -s) to map TYPE_SIDE_DIMEN_MAP names to exact APK IDs."""
    resolved: dict[str, str] = {}
    with tempfile.TemporaryDirectory(prefix="xiaomios_sysui_res_") as tmp:
        res_dir = Path(tmp) / "res_dec"
        subprocess.run(
            ["java", "-Xmx1536m", "-jar", str(apktool_jar), "d", "-f", "-s", str(apk_in), "-o", str(res_dir)],
            check=True,
            stdout=subprocess.DEVNULL,
            stderr=subprocess.DEVNULL,
        )
        public_xml = res_dir / "res" / "values" / "public.xml"
        if not public_xml.is_file():
            return resolved
        pub_text = public_xml.read_text(encoding="utf-8", errors="ignore")
        for old_id, dname in TYPE_SIDE_DIMEN_MAP.items():
            m = re.search(
                rf'<public\s+type="dimen"\s+name="{re.escape(dname)}"\s+id="(0x[0-9a-fA-F]+)"\s*/>',
                pub_text,
            )
            if m:
                resolved[old_id] = m.group(1).lower()
    return resolved


def _copy_pack_subdir(pack_dir: Path, rel_sub: str, target_root: Path) -> int:
    src_root = pack_dir / rel_sub
    if not src_root.exists():
        raise FileNotFoundError(f"Missing HyperOS 4 SystemUI smali pack path: {src_root}")
    copied = 0
    if src_root.is_file():
        dst = target_root / rel_sub
        dst.parent.mkdir(parents=True, exist_ok=True)
        if not dst.is_file() or dst.read_bytes() != src_root.read_bytes():
            shutil.copy2(src_root, dst)
            copied = 1
        return copied
    for src in sorted(src_root.rglob("*.smali")):
        rel = src.relative_to(pack_dir)
        dst = target_root / rel
        dst.parent.mkdir(parents=True, exist_ok=True)
        if not dst.is_file() or dst.read_bytes() != src.read_bytes():
            shutil.copy2(src, dst)
            copied += 1
    return copied


def _patch_method_insert_head(path: Path, method_substr: str, marker: str, snippet: str, label: str, min_locals: int | None = None) -> int:
    text = path.read_text(encoding="utf-8", errors="ignore")
    if marker in text:
        return 0
    lines = text.splitlines()
    bounds = _find_method_bounds(lines, method_substr)
    if not bounds:
        print(f"[WARN]   [HyperOS4SystemUI] Method not found for {label}: {method_substr}")
        return 0
    start, end = bounds
    insert_at = start + 1
    for i in range(start + 1, end):
        st = lines[i].strip()
        if st.startswith(".locals "):
            if min_locals is not None:
                cur = int(st.split()[1])
                if cur < min_locals:
                    lines[i] = f"    .locals {min_locals}"
            insert_at = i + 1
            break
        if st.startswith(".registers "):
            insert_at = i + 1
            break
    lines[insert_at:insert_at] = snippet.splitlines()
    path.write_text("\n".join(lines) + "\n", encoding="utf-8")
    return 1


def _renumber_cond_labels_if_needed(lines: list[str], start: int, end: int, old_new: list[tuple[str, str]]) -> None:
    for i in range(start, end + 1):
        ln = lines[i]
        for old, new in old_new:
            ln = re.sub(rf"(?<![A-Za-z0-9_]){re.escape(old)}(?![A-Za-z0-9_])", new, ln)
        lines[i] = ln


def _patch_header_weather(dec_dir: Path, pack_dir: Path) -> int:
    total = 0
    if not find_smali_file(dec_dir, "nothing/ducdeptrai/weather/HeaderWeather.smali"):
        target = _next_smali_classes_dir(dec_dir)
        n = _copy_pack_subdir(pack_dir, "nothing", target)
        print(f"[INFO]   ✓ [HeaderWeather] Injected {n} smali file(s) into {target.name}/")
        total += n

    hdr = find_smali_file(dec_dir, "com/android/systemui/qs/MiuiNotificationHeaderView.smali")
    if hdr:
        txt = hdr.read_text(encoding="utf-8", errors="ignore")
        new_txt, edited = _replace_once(
            txt,
            "    invoke-virtual {p0}, Lcom/android/systemui/qs/MiuiNotificationHeaderView;->updateCarrierText$1()V\n\n    return-void",
            "    invoke-virtual {p0}, Lcom/android/systemui/qs/MiuiNotificationHeaderView;->updateCarrierText$1()V\n\n"
            "    invoke-static {p0}, Lnothing/ducdeptrai/weather/HeaderWeather;->attach(Landroid/view/View;)V\n\n"
            "    return-void",
            "Lnothing/ducdeptrai/weather/HeaderWeather;->attach",
            "MiuiNotificationHeaderView.onFinishInflate",
        )
        if edited:
            hdr.write_text(new_txt, encoding="utf-8")
            print("[INFO]   ✓ [HeaderWeather] Hooked MiuiNotificationHeaderView.onFinishInflate()")
            total += edited
    else:
        print("[WARN]   [HeaderWeather] MiuiNotificationHeaderView.smali not found")
    return total


def _patch_dual_signal(dec_dir: Path, pack_dir: Path, dimen_id_map: dict[str, str] | None = None) -> int:
    total = 0
    if not find_smali_file(dec_dir, "com/mod/dualsignal/DualSignal.smali"):
        target = _next_smali_classes_dir(dec_dir)
        n = _copy_pack_subdir(pack_dir, "com/mod/dualsignal", target)
        print(f"[INFO]   ✓ [DualSignal] Injected {n} smali file(s) into {target.name}/")
        total += n

    # Dynamically remap the 4 dimen IDs inside TypeSideLayout.smali for this exact ROM build
    tsl = find_smali_file(dec_dir, "com/mod/dualsignal/TypeSideLayout.smali")
    if tsl and dimen_id_map:
        txt = tsl.read_text(encoding="utf-8", errors="ignore")
        remapped = 0
        for old_id, new_id in dimen_id_map.items():
            if old_id != new_id and old_id in txt:
                txt = txt.replace(old_id, new_id)
                remapped += 1
        if remapped:
            tsl.write_text(txt, encoding="utf-8")
            print(f"[INFO]   ✓ [DualSignal] Dynamically remapped {remapped} TypeSideLayout dimen ID(s)")
            total += remapped

    # 1. MobileSignalController.notifyListeners
    msc = find_smali_file(dec_dir, "com/android/systemui/statusbar/connectivity/MobileSignalController.smali")
    if msc:
        e = _patch_method_insert_head(
            msc,
            "notifyListeners(Lcom/android/systemui/statusbar/connectivity/SignalCallback;)V",
            "Lcom/mod/dualsignal/DualSignal;->onNotify",
            "\n    invoke-static/range {p0 .. p0}, Lcom/mod/dualsignal/DualSignal;->onNotify(Ljava/lang/Object;)V",
            "MobileSignalController.notifyListeners",
        )
        total += e

    # 2. NetworkControllerImpl.setCurrentSubscriptionsLocked
    nci = find_smali_file(dec_dir, "com/android/systemui/statusbar/connectivity/NetworkControllerImpl.smali")
    if nci:
        txt = nci.read_text(encoding="utf-8", errors="ignore")
        changed = 0
        if "DualSignal;->onSubsChanged" not in txt:
            lines = txt.splitlines()
            bounds = _find_method_bounds(lines, "setCurrentSubscriptionsLocked(Ljava/util/List;)V")
            if bounds:
                start, end = bounds
                for i in range(start + 1, end):
                    if lines[i].strip() == "move-object/from16 v8, p1":
                        lines[i:i] = ["    invoke-static/range {p0 .. p1}, Lcom/mod/dualsignal/DualSignal;->onSubsChanged(Ljava/lang/Object;Ljava/util/List;)V", ""]
                        changed += 1
                        break
                txt = "\n".join(lines) + "\n"
        txt, e2 = _replace_once(
            txt,
            "    invoke-virtual {p0, v0}, Lcom/android/systemui/statusbar/connectivity/NetworkControllerImpl;->updateAirplaneMode(Z)V\n\n    return-void",
            "    invoke-virtual {p0, v0}, Lcom/android/systemui/statusbar/connectivity/NetworkControllerImpl;->updateAirplaneMode(Z)V\n\n"
            "    invoke-static {}, Lcom/mod/dualsignal/DualSignal;->refreshAll()V\n\n"
            "    return-void",
            "DualSignal;->refreshAll",
            "NetworkControllerImpl.updateAirplaneMode",
        )
        changed += e2
        if changed:
            nci.write_text(txt, encoding="utf-8")
            total += changed

    # 3. MiuiMobileIconBinder$bind$1$1$1$1
    b1 = find_smali_file(dec_dir, "com/android/systemui/statusbar/pipeline/mobile/ui/binder/MiuiMobileIconBinder$bind$1$1$1$1.smali")
    if b1:
        txt = b1.read_text(encoding="utf-8", errors="ignore")
        new_txt, e = _replace_once(
            txt,
            "    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z\n\n    move-result v0",
            "    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z\n\n"
            "    move-result v0\n\n"
            "    iget-object v1, p0, Lcom/android/systemui/statusbar/pipeline/mobile/ui/binder/MiuiMobileIconBinder$bind$1$1$1$1;->$view:Landroid/view/ViewGroup;\n\n"
            "    invoke-static {v1, v0}, Lcom/mod/dualsignal/DualSignal;->filterVisible(Landroid/view/ViewGroup;Z)Z\n\n"
            "    move-result v0",
            "DualSignal;->filterVisible",
            "MiuiMobileIconBinder$bind$1$1$1$1",
        )
        if e:
            b1.write_text(new_txt, encoding="utf-8")
            total += e

    # 4. MiuiMobileIconBinder$bind$1$1$13$1
    b13 = find_smali_file(dec_dir, "com/android/systemui/statusbar/pipeline/mobile/ui/binder/MiuiMobileIconBinder$bind$1$1$13$1.smali")
    if b13:
        txt = b13.read_text(encoding="utf-8", errors="ignore")
        if "TypeSideLayout;->activityVisibility" not in txt:
            target_call = "    invoke-virtual {p0, v1}, Landroid/view/View;->setVisibility(I)V"
            if target_call in txt:
                txt = txt.replace(
                    target_call,
                    "    invoke-static {p0, v1}, Lcom/mod/dualsignal/TypeSideLayout;->activityVisibility(Landroid/view/View;I)V",
                )
                b13.write_text(txt, encoding="utf-8")
                total += 1

    # 5. MiuiMobileIconBinder
    mib = find_smali_file(dec_dir, "com/android/systemui/statusbar/pipeline/mobile/ui/binder/MiuiMobileIconBinder.smali")
    if mib:
        txt = mib.read_text(encoding="utf-8", errors="ignore")
        changed = 0
        txt, e1 = _replace_once(
            txt,
            "    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V\n\n    return-object v2",
            "    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V\n\n"
            "    move-object/from16 v0, p0\n\n"
            "    const/4 v1, 0x0\n\n"
            "    invoke-static {v0, v1}, Lcom/mod/dualsignal/DualSignal;->onViewBound(Landroid/view/ViewGroup;I)V\n\n"
            "    return-object v2",
            "DualSignal;->onViewBound",
            "MiuiMobileIconBinder.bind",
        )
        changed += e1
        txt, e2 = _replace_once(
            txt,
            "    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;",
            "    invoke-static {v0, p2}, Lcom/mod/dualsignal/DualSignal;->adjustTypeTop(ILandroid/view/View;)I\n\n"
            "    move-result v0\n\n"
            "    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;",
            "DualSignal;->adjustTypeTop",
            "MiuiMobileIconBinder.updateMobileTypeLayoutParams(top)",
        )
        changed += e2
        txt, e3 = _replace_once(
            txt,
            "    :cond_2\n    iget v3, p0, Lcom/miui/systemui/statusbar/views/MobileTypeDrawable;->mHeight:I",
            "    :cond_2\n    invoke-static {p0, p2}, Lcom/mod/dualsignal/TypeSideLayout;->prepareType(Ljava/lang/Object;Landroid/view/View;)V\n\n"
            "    iget v3, p0, Lcom/miui/systemui/statusbar/views/MobileTypeDrawable;->mHeight:I",
            "TypeSideLayout;->prepareType",
            "MiuiMobileIconBinder.updateMobileTypeLayoutParams(prepare)",
        )
        changed += e3
        txt, e4 = _replace_once(
            txt,
            "    sub-int/2addr v0, v4\n\n    div-int/lit8 v4, p0, 0x2",
            "    sub-int/2addr v0, v4\n\n"
            "    invoke-static {v0, p2}, Lcom/mod/dualsignal/TypeSideLayout;->topMargin(ILandroid/view/View;)I\n\n"
            "    move-result v0\n\n"
            "    div-int/lit8 v4, p0, 0x2",
            "TypeSideLayout;->topMargin",
            "MiuiMobileIconBinder.updateMobileTypeLayoutParams(topMargin)",
        )
        changed += e4
        txt, e5 = _replace_once(
            txt,
            "    invoke-static {v4, p1}, Ljava/lang/Math;->max(II)I\n\n    move-result p1",
            "    invoke-static {v4, p1}, Ljava/lang/Math;->max(II)I\n\n"
            "    move-result p1\n\n"
            "    invoke-static {p1, p2}, Lcom/mod/dualsignal/TypeSideLayout;->endMargin(ILandroid/view/View;)I\n\n"
            "    move-result p1",
            "TypeSideLayout;->endMargin",
            "MiuiMobileIconBinder.updateMobileTypeLayoutParams(endMargin)",
        )
        changed += e5
        if changed:
            mib.write_text(txt, encoding="utf-8")
            total += changed

    # 6. ModernStatusBarView
    msbv = find_smali_file(dec_dir, "com/android/systemui/statusbar/pipeline/shared/ui/view/ModernStatusBarView.smali")
    if msbv:
        txt = msbv.read_text(encoding="utf-8", errors="ignore")
        changed = 0
        if "DualSignal;->filterIconVisible" not in txt:
            lines = txt.splitlines()
            bounds = _find_method_bounds(lines, "isIconVisible()Z")
            if bounds:
                s, e = bounds
                _renumber_cond_labels_if_needed(lines, s, e, [(":cond_1", ":cond_2"), (":cond_0", ":cond_1")])
                snippet = [
                    "",
                    "    const/4 v0, 0x1",
                    "",
                    "    invoke-static {p0, v0}, Lcom/mod/dualsignal/DualSignal;->filterIconVisible(Landroid/view/View;Z)Z",
                    "",
                    "    move-result v0",
                    "",
                    "    if-nez v0, :cond_0",
                    "",
                    "    return v0",
                    "",
                    "    :cond_0",
                ]
                for i in range(s + 1, e):
                    if lines[i].strip().startswith(".locals "):
                        lines[i + 1 : i + 1] = snippet
                        changed += 1
                        break
                txt = "\n".join(lines) + "\n"
        txt, e2 = _replace_once(
            txt,
            "    :goto_1\n    invoke-virtual {p0}, Lcom/android/systemui/statusbar/pipeline/shared/ui/view/ModernStatusBarView;->getBinding$",
            "    :goto_1\n    invoke-static {p0, p1, p3, v1}, Lcom/mod/dualsignal/DualSignal;->onDarkView(Landroid/view/View;IZZ)V\n\n"
            "    invoke-virtual {p0}, Lcom/android/systemui/statusbar/pipeline/shared/ui/view/ModernStatusBarView;->getBinding$",
            "DualSignal;->onDarkView",
            "ModernStatusBarView.onLightDarkTintChanged",
        )
        changed += e2
        if changed:
            msbv.write_text(txt, encoding="utf-8")
            total += changed

    if total:
        print(f"[INFO]   ✓ [DualSignal] Applied {total} edit(s)")
    return total


def _patch_notif_app_icon(dec_dir: Path, pack_dir: Path) -> int:
    total = 0
    if not find_smali_file(dec_dir, "com/miui/systemui/SettingsManager$13.smali"):
        target = _next_smali_classes_dir(dec_dir)
        n = _copy_pack_subdir(pack_dir, "com/miui/systemui/SettingsManager$13.smali", target)
        print(f"[INFO]   ✓ [NotifAppIcon] Injected SettingsManager$13.smali into {target.name}/")
        total += n

    # 1. NotificationSettings.smali
    ns = find_smali_file(dec_dir, "com/miui/systemui/modulesettings/NotificationSettings.smali")
    if ns:
        txt = ns.read_text(encoding="utf-8", errors="ignore")
        changed = 0
        txt, e1 = _replace_once(
            txt,
            ".field public static final URI_AGGREGATE:Landroid/net/Uri;",
            ".field public static final URI_AGGREGATE:Landroid/net/Uri;\n\n.field public static final URI_APP_ICON:Landroid/net/Uri;",
            "URI_APP_ICON:Landroid/net/Uri;",
            "NotificationSettings field",
        )
        changed += e1
        txt, e2 = _replace_once(
            txt,
            "    sput-object v0, Lcom/miui/systemui/modulesettings/NotificationSettings;->URI_AGGREGATE:Landroid/net/Uri;\n\n    return-void",
            "    sput-object v0, Lcom/miui/systemui/modulesettings/NotificationSettings;->URI_AGGREGATE:Landroid/net/Uri;\n\n"
            "    const-string/jumbo v0, \"notification_use_app_icon\"\n\n"
            "    invoke-static {v0}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;\n\n"
            "    move-result-object v0\n\n"
            "    sput-object v0, Lcom/miui/systemui/modulesettings/NotificationSettings;->URI_APP_ICON:Landroid/net/Uri;\n\n"
            "    return-void",
            "notification_use_app_icon",
            "NotificationSettings clinit",
        )
        changed += e2
        if changed:
            ns.write_text(txt, encoding="utf-8")
            total += changed

    # 2. SettingsManager.smali
    sm = find_smali_file(dec_dir, "com/miui/systemui/SettingsManager.smali")
    if sm:
        txt = sm.read_text(encoding="utf-8", errors="ignore")
        changed = 0
        txt, e1 = _replace_once(
            txt,
            ".field public final notifStyleListeners:Ljava/util/List;",
            ".field public final notifStyleListeners:Ljava/util/List;\n\n.field public notifUseAppIcon:Z",
            "notifUseAppIcon:Z",
            "SettingsManager field",
        )
        changed += e1
        txt, e2 = _replace_once(
            txt,
            "    invoke-virtual {p0, v7, v0}, Lcom/miui/systemui/SettingsManager;->registerObserver(Landroid/net/Uri;Lkotlin/jvm/functions/Function0;)V\n\n    return-void",
            "    invoke-virtual {p0, v7, v0}, Lcom/miui/systemui/SettingsManager;->registerObserver(Landroid/net/Uri;Lkotlin/jvm/functions/Function0;)V\n\n"
            "    sget-object v7, Lcom/miui/systemui/modulesettings/NotificationSettings;->URI_APP_ICON:Landroid/net/Uri;\n\n"
            "    new-instance v0, Lcom/miui/systemui/SettingsManager$13;\n\n"
            "    const-class v3, Lcom/miui/systemui/SettingsManager;\n\n"
            "    const-string/jumbo v4, \"onNotifUseAppIconChanged\"\n\n"
            "    const/4 v1, 0x0\n\n"
            "    const-string/jumbo v5, \"onNotifUseAppIconChanged()V\"\n\n"
            "    const/4 v6, 0x0\n\n"
            "    move-object v2, p0\n\n"
            "    invoke-direct/range {v0 .. v6}, Lkotlin/jvm/internal/FunctionReference;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V\n\n"
            "    invoke-virtual {p0, v7, v0}, Lcom/miui/systemui/SettingsManager;->registerObserver(Landroid/net/Uri;Lkotlin/jvm/functions/Function0;)V\n\n"
            "    return-void",
            "SettingsManager$13",
            "SettingsManager registerObserver",
        )
        changed += e2
        txt, e3 = _replace_once(
            txt,
            "    invoke-virtual {p0}, Lcom/miui/systemui/SettingsManager;->onWakeupForNotificationChanged()V",
            "    invoke-virtual {p0}, Lcom/miui/systemui/SettingsManager;->onWakeupForNotificationChanged()V\n\n"
            "    invoke-virtual {p0}, Lcom/miui/systemui/SettingsManager;->onNotifUseAppIconChanged()V",
            "onNotifUseAppIconChanged()V",
            "SettingsManager handleUserSwitched",
        )
        changed += e3
        if ".method public final onNotifUseAppIconChanged()V" not in txt:
            method_src = """
.method public final onNotifUseAppIconChanged()V
    .locals 4

    sget-object v0, Lcom/miui/systemui/modulesettings/NotificationSettings;->URI_APP_ICON:Landroid/net/Uri;

    iget-object v0, p0, Lcom/miui/systemui/SettingsManager;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p0, Lcom/miui/systemui/SettingsManager;->userTracker:Lcom/android/systemui/plugins/miui/settings/IUserTracker;

    invoke-interface {v1}, Lcom/android/systemui/plugins/miui/settings/IUserTracker;->getUserId()I

    move-result v1

    const-string/jumbo v2, "notification_use_app_icon"

    const/4 v3, 0x1

    invoke-static {v0, v2, v3, v1}, Landroid/provider/Settings$System;->getIntForUser(Landroid/content/ContentResolver;Ljava/lang/String;II)I

    move-result v0

    if-ne v0, v3, :cond_0

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    :goto_0
    iget-boolean v0, p0, Lcom/miui/systemui/SettingsManager;->notifUseAppIcon:Z

    if-eq v0, v3, :cond_1

    iput-boolean v3, p0, Lcom/miui/systemui/SettingsManager;->notifUseAppIcon:Z

    iget-object v0, p0, Lcom/miui/systemui/SettingsManager;->notifStyleListeners:Ljava/util/List;

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/miui/systemui/modulesettings/NotificationSettings$StyleListener;

    iget v2, p0, Lcom/miui/systemui/SettingsManager;->notifStyle:I

    invoke-interface {v1, v2}, Lcom/miui/systemui/modulesettings/NotificationSettings$StyleListener;->onChanged(I)V

    goto :goto_1

    :cond_1
    return-void
.end method
"""
            anchor = ".method public final onWakeupForNotificationChanged()V"
            if anchor in txt:
                txt = txt.replace(anchor, method_src + "\n" + anchor, 1)
                changed += 1
        if changed:
            sm.write_text(txt, encoding="utf-8")
            total += changed

    # 3. NotificationSettingsHelper.smali
    nsh = find_smali_file(dec_dir, "com/miui/systemui/notification/NotificationSettingsHelper.smali")
    if nsh:
        txt = nsh.read_text(encoding="utf-8", errors="ignore")
        if ".method public static shouldUseAppIcon()Z" not in txt:
            method_src = """
.method public static shouldUseAppIcon()Z
    .locals 1

    const-class v0, Lcom/miui/systemui/SettingsManager;

    invoke-static {v0}, Lcom/miui/systemui/interfacesmanager/InterfacesImplManager;->getImpl(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/miui/systemui/SettingsManager;

    iget-boolean v0, v0, Lcom/miui/systemui/SettingsManager;->notifUseAppIcon:Z

    return v0
.end method
"""
            anchor = ".method public static showGoogleStyle()Z"
            if anchor in txt:
                txt = txt.replace(anchor, method_src + "\n" + anchor, 1)
                nsh.write_text(txt, encoding="utf-8")
                total += 1

    # 4. IconManager.smali
    im = find_smali_file(dec_dir, "com/android/systemui/statusbar/notification/icon/IconManager.smali")
    if im:
        txt = im.read_text(encoding="utf-8", errors="ignore")
        changed = 0
        txt, e1 = _replace_once(
            txt,
            "    invoke-static {}, Lcom/miui/systemui/notification/NotificationSettingsHelper;->showMiuiStyle()Z",
            "    invoke-static {}, Lcom/miui/systemui/notification/NotificationSettingsHelper;->shouldUseAppIcon()Z",
            "NotificationSettingsHelper;->shouldUseAppIcon",
            "IconManager.getIconDescriptor(call)",
        )
        changed += e1
        txt, e2 = _replace_once(
            txt,
            "    :cond_10\n    :goto_6\n    const-class v0, Lcom/miui/systemui/SettingsManager;\n\n"
            "    invoke-static {v0}, Lcom/miui/systemui/interfacesmanager/InterfacesImplManager;->getImpl(Ljava/lang/Class;)Ljava/lang/Object;\n\n"
            "    move-result-object v0\n\n"
            "    check-cast v0, Lcom/miui/systemui/SettingsManager;\n\n"
            "    iget-boolean v0, v0, Lcom/miui/systemui/SettingsManager;->miuiOptimizationEnabled:Z\n\n"
            "    :cond_11",
            "    :cond_10\n    :goto_6\n    const/4 v0, 0x1\n\n    :cond_11",
            "    :goto_6\n    const/4 v0, 0x1\n\n    :cond_11",
            "IconManager.getIconDescriptor(opt)",
        )
        changed += e2
        if changed:
            im.write_text(txt, encoding="utf-8")
            total += changed

    # 5. NotificationViewWrapper.smali
    nvw = find_smali_file(dec_dir, "com/android/systemui/statusbar/notification/row/wrapper/NotificationViewWrapper.smali")
    if nvw:
        txt = nvw.read_text(encoding="utf-8", errors="ignore")
        changed = 0
        txt, e1 = _replace_once(
            txt,
            "    invoke-static {}, Lcom/miui/systemui/notification/NotificationSettingsHelper;->showMiuiStyle()Z",
            "    invoke-static {}, Lcom/miui/systemui/notification/NotificationSettingsHelper;->shouldUseAppIcon()Z",
            "NotificationSettingsHelper;->shouldUseAppIcon",
            "NotificationViewWrapper(call)",
        )
        changed += e1
        txt, e2 = _replace_once(
            txt,
            "    :cond_3\n    const-class v4, Lcom/miui/systemui/SettingsManager;\n\n"
            "    invoke-static {v4}, Lcom/miui/systemui/interfacesmanager/InterfacesImplManager;->getImpl(Ljava/lang/Class;)Ljava/lang/Object;\n\n"
            "    move-result-object v4\n\n"
            "    check-cast v4, Lcom/miui/systemui/SettingsManager;\n\n"
            "    iget-boolean v4, v4, Lcom/miui/systemui/SettingsManager;->miuiOptimizationEnabled:Z\n\n"
            "    if-eqz v4, :cond_4\n\n"
            "    const/4 v4, 0x0",
            "    :cond_3\n    const/4 v4, 0x0",
            "    :cond_3\n    const/4 v4, 0x0",
            "NotificationViewWrapper(opt)",
        )
        changed += e2
        if changed:
            nvw.write_text(txt, encoding="utf-8")
            total += changed

    # 6. NotifImageUtil.smali
    niu = find_smali_file(dec_dir, "com/android/systemui/statusbar/notification/utils/NotifImageUtil.smali")
    if niu:
        txt = niu.read_text(encoding="utf-8", errors="ignore")
        changed = 0
        txt, e1 = _replace_once(
            txt,
            "    invoke-static {}, Lcom/miui/systemui/notification/NotificationSettingsHelper;->showMiuiStyle()Z",
            "    invoke-static {}, Lcom/miui/systemui/notification/NotificationSettingsHelper;->shouldUseAppIcon()Z",
            "NotificationSettingsHelper;->shouldUseAppIcon",
            "NotifImageUtil(call)",
        )
        changed += e1
        txt, e2 = _replace_once(
            txt,
            "    :cond_2\n    :goto_0\n    const-class p0, Lcom/miui/systemui/SettingsManager;\n\n"
            "    invoke-static {p0}, Lcom/miui/systemui/interfacesmanager/InterfacesImplManager;->getImpl(Ljava/lang/Class;)Ljava/lang/Object;\n\n"
            "    move-result-object p0\n\n"
            "    check-cast p0, Lcom/miui/systemui/SettingsManager;\n\n"
            "    iget-boolean p0, p0, Lcom/miui/systemui/SettingsManager;->miuiOptimizationEnabled:Z\n\n"
            "    return p0",
            "    :cond_2\n    :goto_0\n    const/4 p0, 0x1\n\n    return p0",
            "    :goto_0\n    const/4 p0, 0x1\n\n    return p0",
            "NotifImageUtil(opt)",
        )
        changed += e2
        if changed:
            niu.write_text(txt, encoding="utf-8")
            total += changed

    if total:
        print(f"[INFO]   ✓ [NotifAppIcon] Applied {total} edit(s)")
    return total


def _patch_mi17_privacy(dec_dir: Path, pack_dir: Path) -> int:
    total = 0
    if not find_smali_file(dec_dir, "com/miui/systemui/mi17/OwnerPrivacyHost.smali"):
        target = _next_smali_classes_dir(dec_dir)
        n = _copy_pack_subdir(pack_dir, "com/miui/systemui/mi17", target)
        print(f"[INFO]   ✓ [mi17] Injected {n} smali file(s) into {target.name}/")
        total += n

    # 1. HeadsUpSensitiveManager$runnable$1.smali
    hsmr = find_smali_file(dec_dir, "com/android/systemui/statusbar/notification/aon/HeadsUpSensitiveManager$runnable$1.smali")
    if hsmr:
        total += _patch_method_insert_head(
            hsmr,
            "run()V",
            "OwnerPrivacyHost;->deferPurge",
            "\n    iget-object v0, p0, Lcom/android/systemui/statusbar/notification/aon/HeadsUpSensitiveManager$runnable$1;->this$0:Lcom/android/systemui/statusbar/notification/aon/HeadsUpSensitiveManager;\n\n"
            "    invoke-static {v0}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->deferPurge(Ljava/lang/Object;)Z\n\n"
            "    move-result v0\n\n"
            "    if-eqz v0, :cond_0\n\n"
            "    return-void\n\n"
            "    :cond_0",
            "HeadsUpSensitiveManager$runnable$1.run",
        )

    # 2. HeadsUpSensitiveManager.smali
    hsm = find_smali_file(dec_dir, "com/android/systemui/statusbar/notification/aon/HeadsUpSensitiveManager.smali")
    if hsm:
        total += _patch_method_insert_head(
            hsm,
            "access$unregisterAONResultListener(",
            "OwnerPrivacyHost;->invalidate",
            "\n    invoke-static {}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->invalidate()V",
            "HeadsUpSensitiveManager.unregister",
        )
        total += _patch_method_insert_head(
            hsm,
            "handleResult(ZLjava/lang/Integer;)V",
            "OwnerPrivacyHost;->result",
            "\n    invoke-static {p0, p1, p2}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->result(Ljava/lang/Object;ZLjava/lang/Integer;)V",
            "HeadsUpSensitiveManager.handleResult",
        )
        total += _patch_method_insert_head(
            hsm,
            "requestAonResult(",
            "OwnerPrivacyHost;->requested",
            "\n    invoke-static {p0}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->requested(Ljava/lang/Object;)V",
            "HeadsUpSensitiveManager.requestAonResult",
        )

    # 3. HeadsUpSensitiveCoordinator.smali
    hsc = find_smali_file(dec_dir, "com/android/systemui/statusbar/notification/collection/coordinator/HeadsUpSensitiveCoordinator.smali")
    if hsc:
        total += _patch_method_insert_head(
            hsc,
            "attach(Lcom/android/systemui/statusbar/notification/collection/NotifPipeline;)V",
            "OwnerPrivacyHost;->install",
            "\n    iget-object v0, p0, Lcom/android/systemui/statusbar/notification/collection/coordinator/HeadsUpSensitiveCoordinator;->headsUpSensitiveManager:Lcom/android/systemui/statusbar/notification/aon/HeadsUpSensitiveManager;\n\n"
            "    invoke-static {v0, p1}, Lcom/miui/systemui/mi17/OwnerPrivacyHost;->install(Ljava/lang/Object;Ljava/lang/Object;)V",
            "HeadsUpSensitiveCoordinator.attach",
        )

    # 4. KeyguardCoordinator$notifFilter$1.smali
    kcf = find_smali_file(dec_dir, "com/android/systemui/statusbar/notification/collection/coordinator/KeyguardCoordinator$notifFilter$1.smali")
    if kcf:
        total += _patch_method_insert_head(
            kcf,
            "shouldFilterOut(Lcom/android/systemui/statusbar/notification/collection/NotificationEntry;J)Z",
            "KeyguardCardGate;->shouldHold",
            "\n    iget-object v0, p0, Lcom/android/systemui/statusbar/notification/collection/coordinator/KeyguardCoordinator$notifFilter$1;->this$0:Lcom/android/systemui/statusbar/notification/collection/coordinator/KeyguardCoordinator;\n\n"
            "    iget-object v0, v0, Lcom/android/systemui/statusbar/notification/collection/coordinator/KeyguardCoordinator;->keyguardNotificationVisibilityProvider:Lcom/android/systemui/statusbar/notification/interruption/KeyguardNotificationVisibilityProviderImpl;\n\n"
            "    invoke-virtual {v0}, Lcom/android/systemui/statusbar/notification/interruption/KeyguardNotificationVisibilityProviderImpl;->isLockedOrLocking()Z\n\n"
            "    move-result v0\n\n"
            "    if-eqz v0, :cond_0\n\n"
            "    if-eqz p1, :cond_0\n\n"
            "    iget-object v0, p1, Lcom/android/systemui/statusbar/notification/collection/NotificationEntry;->mSbn:Lcom/android/systemui/statusbar/notification/ExpandedNotification;\n\n"
            "    invoke-static {v0}, Lcom/miui/systemui/mi17/KeyguardCardGate;->shouldHold(Landroid/service/notification/StatusBarNotification;)Z\n\n"
            "    move-result v0\n\n"
            "    if-eqz v0, :cond_0\n\n"
            "    const/4 v0, 0x1\n\n"
            "    return v0\n\n"
            "    :cond_0",
            "KeyguardCoordinator$notifFilter$1.shouldFilterOut",
            min_locals=2,
        )

    # 5. KeyguardCoordinator.smali
    kc = find_smali_file(dec_dir, "com/android/systemui/statusbar/notification/collection/coordinator/KeyguardCoordinator.smali")
    if kc:
        txt = kc.read_text(encoding="utf-8", errors="ignore")
        new_txt, e = _replace_once(
            txt,
            "    invoke-virtual {p1, v0}, Lcom/android/systemui/statusbar/notification/collection/NotifPipeline;->addFinalizeFilter(Lcom/android/systemui/statusbar/notification/collection/listbuilder/pluggable/NotifFilter;)V",
            "    invoke-virtual {p1, v0}, Lcom/android/systemui/statusbar/notification/collection/NotifPipeline;->addFinalizeFilter(Lcom/android/systemui/statusbar/notification/collection/listbuilder/pluggable/NotifFilter;)V\n\n"
            "    invoke-static {v0}, Lcom/miui/systemui/mi17/KeyguardCardGate;->install(Ljava/lang/Object;)V",
            "KeyguardCardGate;->install",
            "KeyguardCoordinator.attach",
        )
        if e:
            kc.write_text(new_txt, encoding="utf-8")
            total += e

    # 6. FocusUtils.smali
    fu = find_smali_file(dec_dir, "com/android/systemui/statusbar/notification/utils/FocusUtils.smali")
    if fu:
        txt = fu.read_text(encoding="utf-8", errors="ignore")
        if "ShadeNotificationPolicy;->useOriginalCard" not in txt:
            lines = txt.splitlines()
            bounds = _find_method_bounds(lines, "isFocusNotification(Landroid/app/Notification;)Z")
            if bounds:
                s, e = bounds
                _renumber_cond_labels_if_needed(
                    lines,
                    s,
                    e,
                    [(":cond_1", ":cond_2"), (":cond_0", ":cond_1")],
                )
                snippet = [
                    "",
                    "    invoke-static {p0}, Lcom/miui/systemui/mi17/ShadeNotificationPolicy;->useOriginalCard(Landroid/app/Notification;)Z",
                    "",
                    "    move-result v0",
                    "",
                    "    if-eqz v0, :cond_0",
                    "",
                    "    const/4 v0, 0x0",
                    "",
                    "    return v0",
                    "",
                    "    :cond_0",
                ]
                for i in range(s + 1, e):
                    if lines[i].strip().startswith(".locals "):
                        lines[i + 1 : i + 1] = snippet
                        total += 1
                        break
                fu.write_text("\n".join(lines) + "\n", encoding="utf-8")

    if total:
        print(f"[INFO]   ✓ [mi17] Applied {total} edit(s)")
    return total


def _patch_data_usage(dec_dir: Path) -> int:
    mnc = find_smali_file(dec_dir, "com/android/systemui/controlcenter/policy/MiuiNetworkController.smali")
    if not mnc:
        print("[WARN]   [DataUsage] MiuiNetworkController.smali not found")
        return 0
    txt = mnc.read_text(encoding="utf-8", errors="ignore")
    old = (
        "    invoke-virtual {v0}, Lcom/android/systemui/controlcenter/policy/ControlCenterControllerImpl;->isUseControlCenter()Z\n\n"
        "    move-result v0\n\n"
        "    const/4 v1, 0x0\n\n"
        "    if-eqz v0, :cond_0\n\n"
        "    sget-boolean v0, Lmiuix/os/Build;->IS_INTERNATIONAL_BUILD:Z"
    )
    new = old.replace("const/4 v1, 0x0", "const/4 v1, 0x1")
    if new in txt:
        return 0
    if old not in txt:
        print("[WARN]   [DataUsage] Anchor not found in MiuiNetworkController.listenDataUsage()")
        return 0
    mnc.write_text(txt.replace(old, new, 1), encoding="utf-8")
    print("[INFO]   ✓ [DataUsage] Enabled Control Center data usage listener on Global builds")
    return 1


def _patch_ime_bottom(dec_dir: Path) -> int:
    nb = find_smali_file(dec_dir, "com/android/systemui/navigationbar/views/NavigationBar.smali")
    if not nb:
        print("[WARN]   [ImeBottom] NavigationBar.smali not found")
        return 0
    txt = nb.read_text(encoding="utf-8", errors="ignore")
    old = (
        "    iget-boolean p4, p4, Lcom/android/systemui/navigationbar/gestural/EdgeBackGestureHandler;->mInGestureNavMode:Z\n\n"
        "    if-eqz p4, :cond_0\n\n"
        "    sget-boolean p4, Lmiui/os/Build;->IS_INTERNATIONAL_BUILD:Z\n\n"
        "    if-nez p4, :cond_0"
    )
    new = old.replace("if-nez p4, :cond_0", "if-eqz p4, :cond_0")
    if new in txt:
        return 0
    if old not in txt:
        print("[WARN]   [ImeBottom] Anchor not found in NavigationBar.setImeWindowStatus()")
        return 0
    nb.write_text(txt.replace(old, new, 1), encoding="utf-8")
    print("[INFO]   ✓ [ImeBottom] Enabled CN IME bottom bar branch on Global builds")
    return 1


def patch_hyperos4_systemui_smali(
    dec_dir: Path,
    pack_dir: Path = DEFAULT_PACK_DIR,
    dimen_id_map: dict[str, str] | None = None,
) -> int:
    """Apply all HyperOS 4 HyperHT-style MiuiSystemUI mods to a decompiled smali tree."""
    print("[INFO] [HyperOS4SystemUI] Patching MiuiSystemUI smali (6 mod groups)...")
    total = 0
    total += _patch_header_weather(dec_dir, pack_dir)
    total += _patch_dual_signal(dec_dir, pack_dir, dimen_id_map=dimen_id_map)
    total += _patch_notif_app_icon(dec_dir, pack_dir)
    total += _patch_mi17_privacy(dec_dir, pack_dir)
    total += _patch_data_usage(dec_dir)
    total += _patch_ime_bottom(dec_dir)
    print(f"[INFO] [HyperOS4SystemUI] Complete ({total} edit(s))")
    return total


def _write_aligned_stored(zout: zipfile.ZipFile, zinfo: zipfile.ZipInfo, data: bytes, align: int) -> None:
    cur_pos = zout.fp.tell()
    fname_len = len(zinfo.filename.encode("utf-8"))
    base_data_offset = cur_pos + 30 + fname_len
    pad = (align - (base_data_offset % align)) % align
    new_info = zipfile.ZipInfo(filename=zinfo.filename, date_time=zinfo.date_time)
    new_info.compress_type = zipfile.ZIP_STORED
    new_info.external_attr = zinfo.external_attr
    new_info.extra = b"\x00" * pad
    zout.writestr(new_info, data, compress_type=zipfile.ZIP_STORED)


def patch_miui_systemui_apk(
    apk_in: Path,
    apk_out: Path,
    apktool_jar: Path,
    pack_dir: Path = DEFAULT_PACK_DIR,
    with_extended_power_menu: bool = False,
) -> int:
    """DEX-only surgical patching of HyperOS 4 MiuiSystemUI.apk (preserves resources.arsc & alignment)."""
    if not apk_in.is_file():
        raise FileNotFoundError(f"MiuiSystemUI.apk not found: {apk_in}")
    if not apktool_jar.is_file():
        raise FileNotFoundError(f"apktool.jar not found: {apktool_jar}")

    dimen_id_map = _resolve_dimen_ids_from_apk(apk_in, apktool_jar)
    if dimen_id_map:
        print(f"[INFO] [HyperOS4SystemUI] Resolved {len(dimen_id_map)}/4 TypeSideLayout dimen ID(s) from public.xml")

    with tempfile.TemporaryDirectory(prefix="xiaomios_h4_sysui_") as tmp:
        tmp_dir = Path(tmp)
        dex_jar = tmp_dir / "sysui_dex.jar"
        dec_dir = tmp_dir / "sysui_dec"
        built_jar = tmp_dir / "sysui_dex_built.jar"

        orig_dex_names: list[str] = []
        with zipfile.ZipFile(apk_in, "r") as zin, zipfile.ZipFile(dex_jar, "w", compression=zipfile.ZIP_STORED) as zdex:
            for item in zin.infolist():
                if re.fullmatch(r"classes\d*\.dex", item.filename):
                    orig_dex_names.append(item.filename)
                    zdex.writestr(item.filename, zin.read(item.filename))

        if not orig_dex_names:
            raise RuntimeError(f"No classes*.dex found inside {apk_in}")

        print(f"[INFO] [HyperOS4SystemUI] Decompiling {len(orig_dex_names)} DEX file(s) from {apk_in.name} (resources untouched)...")
        subprocess.run(
            ["java", "-Xmx2048m", "-jar", str(apktool_jar), "d", "-f", "-r", str(dex_jar), "-o", str(dec_dir)],
            check=True,
        )

        edits = patch_hyperos4_systemui_smali(dec_dir, pack_dir=pack_dir, dimen_id_map=dimen_id_map)
        if with_extended_power_menu:
            import extended_power_menu
            edits += extended_power_menu.patch_miui_systemui_smali(dec_dir)

        if edits == 0:
            shutil.copy2(apk_in, apk_out)
            return 0

        print(f"[INFO] [HyperOS4SystemUI] Recompiling patched DEX files for {apk_in.name}...")
        subprocess.run(
            ["java", "-Xmx2048m", "-jar", str(apktool_jar), "b", str(dec_dir), "-o", str(built_jar)],
            check=True,
        )

        new_dex_map: dict[str, bytes] = {}
        with zipfile.ZipFile(built_jar, "r") as zb:
            for name in sorted(zb.namelist()):
                if re.fullmatch(r"classes\d*\.dex", name):
                    new_dex_map[name] = zb.read(name)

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

            for name in sorted(new_dex_map.keys()):
                if name not in written_dex:
                    zinfo = zipfile.ZipInfo(filename=name, date_time=(2026, 1, 1, 0, 0, 0))
                    _write_aligned_stored(zout, zinfo, new_dex_map[name], align=4)

        print(f"[INFO] [HyperOS4SystemUI] ✓ Built {apk_out.name} ({len(new_dex_map)} DEX files, resources & alignment preserved)")
        return edits


def main() -> int:
    parser = argparse.ArgumentParser(description="HyperOS 4 MiuiSystemUI.apk DEX-only Mod Pack Patcher")
    parser.add_argument("--dir", type=Path, help="Decompiled MiuiSystemUI smali directory (in-place mode)")
    parser.add_argument("--apk", type=Path, help="Input stock MiuiSystemUI.apk")
    parser.add_argument("--out", type=Path, help="Output patched MiuiSystemUI.apk")
    parser.add_argument("--apktool", type=Path, help="Path to apktool.jar")
    parser.add_argument("--pack-dir", type=Path, default=DEFAULT_PACK_DIR)
    parser.add_argument("--with-extended-power-menu", action="store_true")
    args = parser.parse_args()

    if args.dir:
        if not args.dir.is_dir():
            print(f"[ERROR] Directory not found: {args.dir}", file=sys.stderr)
            return 1
        patch_hyperos4_systemui_smali(args.dir, pack_dir=args.pack_dir)
        return 0

    if not args.apk or not args.out or not args.apktool:
        print("[ERROR] Either --dir or (--apk, --out, --apktool) must be provided", file=sys.stderr)
        return 1

    patch_miui_systemui_apk(
        args.apk,
        args.out,
        args.apktool,
        pack_dir=args.pack_dir,
        with_extended_power_menu=args.with_extended_power_menu,
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
