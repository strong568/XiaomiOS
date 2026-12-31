#!/usr/bin/env bash
# patcher.sh — XiaomiOS Universal Framework Patcher for MIUI / HyperOS Android 12–17+
# Supports: Android 12 (API 31/32), 13 (API 33), 14 (API 34), 15 (API 35), 16 (API 36), 17 (API 37)

set -euo pipefail

PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
export PROJECT_ROOT
SCRIPTS_DIR="${PROJECT_ROOT}/scripts"

source "${SCRIPTS_DIR}/core/logging.sh"
source "${SCRIPTS_DIR}/core/tools.sh"
source "${SCRIPTS_DIR}/core/jar_ops.sh"
source "${SCRIPTS_DIR}/core/manifest.sh"
source "${SCRIPTS_DIR}/core/module.sh"

usage() {
    cat <<EOF
XiaomiOS Framework Patcher — Universal MIUI / HyperOS Android 12–17+

Usage:
  $0 --android <auto|12..17> --device <codename> --version <rom_version> [OPTIONS]

Required:
  --android <auto|12..17>         Android version (auto, 12, 13, 14, 15, 16, 17)
  --device <name>                 Device codename or name (e.g. munch, houji)
  --version <rom_ver>             ROM version string (e.g. OS2.0.100, V14.0.8)

Optional Target Overrides:
  --api <31..37>                  Explicit Android API level (auto-derived from --android if omitted)
  --rom-region <cn|global>        ROM region (default: global). Setting 'cn' auto-enables CN Notification & FCM Fix!
  --work-dir <dir>                Working directory containing input JARs (default: current directory)
  --framework <path>              Path to framework.jar (default: <work-dir>/framework.jar)
  --services <path>               Path to services.jar (default: <work-dir>/services.jar)
  --miui-services <path>          Path to miui-services.jar (default: <work-dir>/miui-services.jar)
  --miui-framework <path>         Path to miui-framework.jar (default: <work-dir>/miui-framework.jar)
  --miui-systemui <path>          Path to stock MiuiSystemUI.apk (optional, for Stock-ROM Extended Power Menu)
  --miui-systemui-plugin <path>   Path to stock MiuiSystemUIPlugin.apk (optional, for Control Center header / full mod)
  --powerkeeper <path>            Path to stock PowerKeeper.apk (optional, enables surgical GMS control bypass for CN ROMs)

Feature Flags:
  --disable-signature-verification  CorePatch / Signature Verification Bypass (framework + services + miui-services)
  --kaorios <none|1.0.9|2.0.6.2|2.0.6.4>  Select Kaorios Toolbox version: 2.0.6.2 (stable, PenguinOS-based), 2.0.6.4 (beta), 1.0.9 (legacy), or none
  --kaorios-109                     Shorthand for --kaorios 1.0.9 (Legacy Smali hooks + bundled 1.0.9 APK)
  --kaorios-2062                    Shorthand for --kaorios 2.0.6.2 (Stable PenguinOS hooks + verified v2.0.6.2 payload & APK)
  --kaorios-2064                    Shorthand for --kaorios 2.0.6.4 (Beta KeyMint/StrongBox + Native PIF + HMA + HideDev)
  --kaorios-apk-variant <v>         Kaorios 2.0.6.x APK: miuix (default for 2.0.6.4), standard, or none
  --kaorios-no-hide-app             Skip Kaorios HideApp / HMA hooks
  --kaorios-no-hide-dev             Skip Kaorios HideDevOptions & Accessibility hooks
  --kaorios-no-spoof-installer      Skip Kaorios SpoofInstalledSource hooks
  --kaorios-remove-hooks            Pre-clean existing ROM/Kaorios hooks before patching
  --kaorios-redivision              Enable DEX redivision on 65535-method overflow
  --kaorios-backend <zip>           Override bundled classes.dex / libkaoripif.so from a custom backend ZIP
  --fakegapps                       Standalone FakeGApps signature spoofing for microG (services.jar)
  --kiproject                       ProjectKi hooks: spoof bootloader locked/green, Pixel XL GPhotos, hide dev (framework.jar)
  --cn-notification-fix             Enable China MIUI/HyperOS Notification & FCM Fix (auto-enabled when --rom-region cn)
  --no-cn-notification-fix          Explicitly disable CN Notification Fix even when --rom-region cn
  --cn-notification-mode <mode>     fcm_surgical (default: biplobsd v1.5 + CnNotifFixHook + WebUI + PowerKeeper) or standard
  --fix-theme-reset                 Fix Xiaomi MIUI/HyperOS Theme & Font Auto-Reset (miui-framework + miui-services)
  --extended-power-menu             Extended Power Menu reboot(I)V (framework + services + optional stock MiuiSystemUI.apk)
  --hyperos4-systemui-mods          HyperOS 4 MiuiSystemUI.apk mods (HeaderWeather, DualSignal, NotifAppIcon, mi17 privacy/focus, DataUsage, IME bottom)
  --systemui-plugin-mode <mode>     MiuiSystemUIPlugin.apk mod: none (default), auto (NothingPlugin on HyperOS 3+/A15+, else header_bar), nothing_freestyle (HyperOS 3/3.1/4, A15+), hyperos4-ht (HyperHT MI17 plugin + HyperOS4 SystemUI mods), or header_bar (A13+ Clock+Weather+↻/⏻/⚙)
  --nothing-plugin-zip <path|url>   Optional override path/URL for NothingPlugin_FreeStyle_1.0.zip (default: pinned Drive URL + materials fallback + SHA-256)
  --lunaris-dolby                   Bundle LunarisDolby (ProjectZK, A13+ / API 33+, requires vendor Dolby HAL UUID 9d4921da-8225-4f29-aefa-39537a04bcaa)
  --lunaris-dolby-zip <path|url>    Optional override path/URL for LunarisDolby_ProjectZK.zip (default: pinned Drive URL + SHA-256)
  --allow-all-rotations             Enable 360°/180° screen rotation via Settings.System allow_all_rotations (framework + services)
  --auto-brightness-min             Configure minimum auto-brightness floor via auto_brightnes_min_value (services + auto SettingsHelper)
  --add-fps-90-1                    Add 90 and 1 Hz refresh rates into fpsList (120, 90, 1, 60) — requires --device-features <xml>
  --disable-ota-validate            Disable support_ota_validate in device_features XML (default: enabled when --device-features is passed)
  --no-disable-ota-validate         Keep support_ota_validate untouched in device_features XML
  --device-features <xml>           Stock product/etc/device_features/<codename>.xml to patch (required for --add-fps-90-1)
  --add-settings-helper             Inject SettingsHelper & CustomUpdater library into framework.jar
  --disable-secure-flag             Allow screenshots/recording in secure apps (services + miui-services)
  --add-gboard                      Enable Gboard & Enhanced Keyboard support (miui-services + miui-framework)
  --max-freeform <N>                Override max floating windows in MiuiFreeFormStackDisplayStrategy (e.g. 6, miui-services)
  --unlock-content-extension        Enable ContentExtension on Global builds via ProcessPolicy (miui-services)
  --no-module                       Only output patched JARs/APKs (skip Magisk/KSU module ZIP)
EOF
}

default_api_for_android() {
    case "$1" in
        12) echo "31" ;;
        13) echo "33" ;;
        14) echo "34" ;;
        15) echo "35" ;;
        16) echo "36" ;;
        17) echo "37" ;;
        *)
            err "Unsupported --android version: $1 (supported: auto, 12, 13, 14, 15, 16, 17)"
            return 1
            ;;
    esac
}

detect_android_from_jars() {
    local work_dir="$1"
    python3 - "$work_dir" <<'PY'
import sys, zipfile
from pathlib import Path

work = Path(sys.argv[1])
markers = (
    (b"CINNAMON_BUN", "17", "37"),
    (b"BAKLAVA", "16", "36"),
    (b"VANILLA_ICE_CREAM", "15", "35"),
    (b"UPSIDE_DOWN_CAKE", "14", "34"),
    (b"TIRAMISU", "13", "33"),
    (b"S_V2", "12", "32"),
)
for name in ("framework.jar", "services.jar", "miui-services.jar", "miui-framework.jar"):
    p = work / name
    if not p.is_file():
        continue
    try:
        with zipfile.ZipFile(p, "r") as z:
            dex_names = [n for n in z.namelist() if n.startswith("classes") and n.endswith(".dex")]
            for dn in dex_names:
                data = z.read(dn)
                for marker, aver, api in markers:
                    if marker in data:
                        print(f"{aver} {api}")
                        raise SystemExit(0)
    except Exception:
        pass
raise SystemExit(1)
PY
}

main() {
    local android_ver=""
    local api_level=""
    local rom_region="global"
    local device_name=""
    local version_name=""
    local fw_jar="" sv_jar="" miui_sv_jar="" miui_fw_jar="" sysui_apk="" plugin_apk="" pk_apk="" device_features_xml=""

    local f_sig=0 f_kaorios_109=0 f_kaorios_2062=0 f_kaorios_2064=0 f_cn_notif=0 f_no_cn_notif=0
    local f_theme_reset=0 f_epm=0 f_h4_sysui=0 f_rotations=0 f_abm=0 f_fps_90_1=0 f_disable_ota=1 f_disable_ota_explicit=0 f_settings_helper=0 f_secure=0 f_gboard=0 f_fakegapps=0 f_kiproject=0 f_lunaris_dolby=0 f_max_freeform=0 f_unlock_ce=0
    local cn_notif_mode="fcm_surgical"
    local plugin_mode="none"
    local build_module=1

    while [ $# -gt 0 ]; do
        case "$1" in
            --android) shift; android_ver="${1:-}" ;;
            --api) shift; api_level="${1:-}" ;;
            --rom-region) shift; rom_region="${1:-global}" ;;
            --device) shift; device_name="${1:-}" ;;
            --version) shift; version_name="${1:-}" ;;
            --work-dir) shift; WORK_DIR="${1:-}" ;;
            --framework) shift; fw_jar="${1:-}" ;;
            --services) shift; sv_jar="${1:-}" ;;
            --miui-services) shift; miui_sv_jar="${1:-}" ;;
            --miui-framework) shift; miui_fw_jar="${1:-}" ;;
            --miui-systemui) shift; sysui_apk="${1:-}" ;;
            --miui-systemui-plugin) shift; plugin_apk="${1:-}" ;;
            --powerkeeper) shift; pk_apk="${1:-}" ;;
            --device-features) shift; device_features_xml="${1:-}" ;;
            --disable-signature-verification) f_sig=1 ;;
            --kaorios|--kaorios-version)
                shift
                case "${1:-none}" in
                    none|off|"") f_kaorios_109=0; f_kaorios_2062=0; f_kaorios_2064=0 ;;
                    1.0.9|legacy) f_kaorios_109=1; f_kaorios_2062=0; f_kaorios_2064=0 ;;
                    2.0.6.2|stable) f_kaorios_2062=1; f_kaorios_109=0; f_kaorios_2064=0 ;;
                    2.0.6.4|latest|beta) f_kaorios_2064=1; f_kaorios_109=0; f_kaorios_2062=0 ;;
                    *) err "Unsupported --kaorios version: ${1:-} (use none, 1.0.9, 2.0.6.2, or 2.0.6.4)"; exit 1 ;;
                esac
                ;;
            --kaorios-109|--kaorios-toolbox-109) f_kaorios_109=1 ;;
            --kaorios-2062|--kaorios-toolbox-2062) f_kaorios_2062=1 ;;
            --kaorios-2064|--kaorios-toolbox-2064) f_kaorios_2064=1 ;;
            --kaorios-apk-variant) shift; export KAORIOS_APK_VARIANT="${1:-miuix}" ;;
            --kaorios-no-hide-app) export KAORIOS_HIDE_APP=0 ;;
            --kaorios-no-hide-dev) export KAORIOS_HIDE_DEV=0 ;;
            --kaorios-no-spoof-installer) export KAORIOS_SPOOF_INSTALLER=0 ;;
            --kaorios-remove-hooks) export KAORIOS_REMOVE_HOOKS=1 ;;
            --kaorios-redivision) export KAORIOS_REDIVISION=1 ;;
            --kaorios-backend) shift; export KAORIOS_BACKEND_ZIP="${1:-}" ;;
            --fakegapps) f_fakegapps=1; export KAORIOS_FAKEGAPPS=1 ;;
            --kiproject) f_kiproject=1 ;;
            --cn-notification-fix) f_cn_notif=1 ;;
            --no-cn-notification-fix) f_no_cn_notif=1 ;;
            --cn-notification-mode) shift; cn_notif_mode="${1:-fcm_surgical}" ;;
            --fix-theme-reset|--theme-reset-fix|--disable-theme-reset) f_theme_reset=1 ;;
            --extended-power-menu) f_epm=1 ;;
            --hyperos4-systemui-mods|--h4-systemui-mods) f_h4_sysui=1 ;;
            --systemui-plugin-mode)
                shift
                case "${1:-none}" in
                    none|off|"") plugin_mode="none" ;;
                    auto) plugin_mode="auto" ;;
                    nothing_freestyle|nothing|freestyle) plugin_mode="nothing_freestyle" ;;
                    hyperos4-ht|hyperOS4-HT|hyperos4_ht|ht) plugin_mode="nothing_freestyle"; f_h4_sysui=1 ;;
                    header_bar|buttons_3|3buttons) plugin_mode="header_bar" ;;
                    *) err "Unsupported --systemui-plugin-mode: ${1:-} (use none, auto, nothing_freestyle, hyperos4-ht, or header_bar)"; exit 1 ;;
                esac
                ;;
            --nothing-plugin-zip) shift; export NOTHING_PLUGIN_ZIP="${1:-}" ;;
            --lunaris-dolby) f_lunaris_dolby=1 ;;
            --lunaris-dolby-zip) shift; export LUNARIS_DOLBY_ZIP="${1:-}" ;;
            --allow-all-rotations) f_rotations=1 ;;
            --auto-brightness-min|--automatic-brightness-min) f_abm=1; f_settings_helper=1 ;;
            --add-fps-90-1|--fps-90-1) f_fps_90_1=1 ;;
            --disable-ota-validate) f_disable_ota=1; f_disable_ota_explicit=1 ;;
            --no-disable-ota-validate) f_disable_ota=0; f_disable_ota_explicit=0 ;;
            --add-settings-helper|--settings-helper) f_settings_helper=1 ;;
            --disable-secure-flag) f_secure=1 ;;
            --add-gboard) f_gboard=1 ;;
            --max-freeform)
                shift
                f_max_freeform="${1:-}"
                case "$f_max_freeform" in
                    ''|*[!0-9]*) err "--max-freeform requires a positive integer (e.g. --max-freeform 6)"; exit 1 ;;
                esac
                if [ "$f_max_freeform" -lt 1 ] || [ "$f_max_freeform" -gt 100 ]; then
                    err "--max-freeform must be between 1 and 100, got $f_max_freeform"
                    exit 1
                fi
                ;;
            --unlock-content-extension) f_unlock_ce=1 ;;
            --no-module) build_module=0 ;;
            -h|--help) usage; exit 0 ;;
            *) err "Unknown option: $1"; usage; exit 1 ;;
        esac
        shift
    done

    if [ -z "$android_ver" ] || [ -z "$device_name" ] || [ -z "$version_name" ]; then
        err "--android, --device, and --version are required."
        usage
        exit 1
    fi

    if [ $((f_kaorios_109 + f_kaorios_2062 + f_kaorios_2064)) -gt 1 ]; then
        err "Cannot enable multiple Kaorios Toolbox versions simultaneously. Pick one via --kaorios 1.0.9, 2.0.6.2, or 2.0.6.4."
        exit 1
    fi

    # Auto-enable CN Notification & FCM Fix when input ROM region is CN (unless explicitly opted out)
    rom_region=$(printf "%s" "$rom_region" | tr '[:upper:]' '[:lower:]')
    if [ "$rom_region" = "cn" ] || [ "$rom_region" = "china" ]; then
        rom_region="cn"
        if [ $f_no_cn_notif -eq 0 ] && [ "$cn_notif_mode" != "off" ]; then
            f_cn_notif=1
        fi
    fi
    if [ "$cn_notif_mode" = "off" ] || [ $f_no_cn_notif -eq 1 ]; then
        f_cn_notif=0
    fi

    if [ $f_sig -eq 0 ] && [ $f_kaorios_109 -eq 0 ] && [ $f_kaorios_2062 -eq 0 ] && [ $f_kaorios_2064 -eq 0 ] && [ $f_cn_notif -eq 0 ] && [ $f_theme_reset -eq 0 ] && [ $f_epm -eq 0 ] && [ $f_h4_sysui -eq 0 ] && [ "$plugin_mode" = "none" ] && [ $f_lunaris_dolby -eq 0 ] && [ $f_rotations -eq 0 ] && [ $f_abm -eq 0 ] && [ $f_fps_90_1 -eq 0 ] && [ $f_disable_ota_explicit -eq 0 ] && [ -z "$device_features_xml" ] && [ $f_settings_helper -eq 0 ] && [ $f_secure -eq 0 ] && [ $f_gboard -eq 0 ] && [ $f_max_freeform -eq 0 ] && [ $f_unlock_ce -eq 0 ] && [ $f_fakegapps -eq 0 ] && [ $f_kiproject -eq 0 ]; then
        err "No features selected. Pass at least one feature flag (e.g. --disable-signature-verification, --kaorios 2.0.6.2, --kaorios 2.0.6.4, --kaorios 1.0.9, --fix-theme-reset, --hyperos4-systemui-mods, --systemui-plugin-mode header_bar, --lunaris-dolby, --max-freeform 6, --unlock-content-extension, --device-features <xml>, --rom-region cn)."
        exit 1
    fi

    init_env
    ensure_tools || exit 1

    # Stage explicit JAR/APK paths into WORK_DIR if passed outside WORK_DIR
    [ -n "$fw_jar" ] && [ "$(realpath "$fw_jar")" != "$(realpath -m "$WORK_DIR/framework.jar")" ] && cp "$fw_jar" "$WORK_DIR/framework.jar"
    [ -n "$sv_jar" ] && [ "$(realpath "$sv_jar")" != "$(realpath -m "$WORK_DIR/services.jar")" ] && cp "$sv_jar" "$WORK_DIR/services.jar"
    [ -n "$miui_sv_jar" ] && [ "$(realpath "$miui_sv_jar")" != "$(realpath -m "$WORK_DIR/miui-services.jar")" ] && cp "$miui_sv_jar" "$WORK_DIR/miui-services.jar"
    [ -n "$miui_fw_jar" ] && [ "$(realpath "$miui_fw_jar")" != "$(realpath -m "$WORK_DIR/miui-framework.jar")" ] && cp "$miui_fw_jar" "$WORK_DIR/miui-framework.jar"
    [ -n "$sysui_apk" ] && [ "$(realpath "$sysui_apk")" != "$(realpath -m "$WORK_DIR/MiuiSystemUI.apk")" ] && cp "$sysui_apk" "$WORK_DIR/MiuiSystemUI.apk"
    [ -n "$plugin_apk" ] && [ "$(realpath "$plugin_apk")" != "$(realpath -m "$WORK_DIR/MiuiSystemUIPlugin.apk")" ] && cp "$plugin_apk" "$WORK_DIR/MiuiSystemUIPlugin.apk"
    [ -n "$pk_apk" ] && [ "$(realpath "$pk_apk")" != "$(realpath -m "$WORK_DIR/PowerKeeper.apk")" ] && cp "$pk_apk" "$WORK_DIR/PowerKeeper.apk"
    if [ -n "$device_features_xml" ]; then
        [ -f "$device_features_xml" ] || { err "device_features XML not found: $device_features_xml"; exit 1; }
        export DEVICE_FEATURES_BASENAME
        DEVICE_FEATURES_BASENAME=$(basename "$device_features_xml")
        [ "$(realpath "$device_features_xml")" != "$(realpath -m "$WORK_DIR/device_features.xml")" ] && cp "$device_features_xml" "$WORK_DIR/device_features.xml"
    fi

    # Auto-detect Android version & API level from input JAR DEX markers when --android auto
    if [ "$android_ver" = "auto" ]; then
        local detected
        if detected=$(detect_android_from_jars "$WORK_DIR"); then
            android_ver="${detected%% *}"
            [ -z "$api_level" ] && api_level="${detected##* }"
            log "✓ Auto-detected Android ${android_ver} (API ${api_level}) from input JARs"
        else
            err "Could not auto-detect Android version from JARs in $WORK_DIR. Please specify --android <12..17> explicitly."
            exit 1
        fi
    fi

    if [ -z "$api_level" ]; then
        api_level=$(default_api_for_android "$android_ver")
    fi

    if [ $f_kaorios_109 -eq 1 ] && [ ! -f "$WORK_DIR/framework.jar" ]; then
        err "Kaorios Toolbox 1.0.9 requires framework.jar in $WORK_DIR"
        exit 1
    fi

    if [ $f_kaorios_2062 -eq 1 ] && { [ ! -f "$WORK_DIR/framework.jar" ] || [ ! -f "$WORK_DIR/services.jar" ]; }; then
        err "Kaorios Toolbox 2.0.6.2 requires BOTH framework.jar and services.jar in $WORK_DIR (needed for SystemServer.run hook)"
        exit 1
    fi

    if [ $f_epm -eq 1 ] && { [ ! -f "$WORK_DIR/framework.jar" ] || [ ! -f "$WORK_DIR/services.jar" ]; }; then
        err "Extended Power Menu requires BOTH framework.jar and services.jar in $WORK_DIR (to keep IStatusBarService AIDL in sync)"
        exit 1
    fi

    if [ $f_h4_sysui -eq 1 ] && [ ! -f "$WORK_DIR/MiuiSystemUI.apk" ]; then
        err "--hyperos4-systemui-mods requires MiuiSystemUI.apk in $WORK_DIR (pass --miui-systemui or miui_systemui_url)"
        exit 1
    fi

    # Resolve --systemui-plugin-mode auto (HyperOS 3+/4 & A15+ => nothing_freestyle, else header_bar if stock plugin present)
    if [ "$plugin_mode" = "auto" ]; then
        source "${SCRIPTS_DIR}/core/nothing_plugin.sh"
        if [ "$api_level" -ge 35 ] && [ -n "$(detect_nothing_plugin_os "$version_name")" ]; then
            plugin_mode="nothing_freestyle"
            log "✓ Auto-selected MiuiSystemUIPlugin mode: nothing_freestyle (${version_name}, API ${api_level})"
        elif [ -f "$WORK_DIR/MiuiSystemUIPlugin.apk" ]; then
            plugin_mode="header_bar"
            log "✓ Auto-selected MiuiSystemUIPlugin mode: header_bar (${version_name}, API ${api_level})"
        else
            warn "Auto plugin mode skipped: ROM '${version_name}' (API ${api_level}) is not HyperOS 3+/4 A15+ and no stock MiuiSystemUIPlugin.apk was provided."
            plugin_mode="none"
        fi
    fi

    if [ "$plugin_mode" = "nothing_freestyle" ]; then
        source "${SCRIPTS_DIR}/core/nothing_plugin.sh"
        if [ "$api_level" -lt 35 ] || [ -z "$(detect_nothing_plugin_os "$version_name")" ]; then
            err "--systemui-plugin-mode nothing_freestyle requires HyperOS 3/3.1/4 (*OS3*/*OS4*) and Android 15+ (API >= 35). Got version='${version_name}', API=${api_level}."
            exit 1
        fi
        if [ $f_sig -eq 0 ]; then
            warn "NothingPlugin FreeStyle keeps Xiaomi's original cert with modified DEX (sharedUserId=android.uid.system). Enable --disable-signature-verification to avoid boot/load issues."
        fi
    elif [ "$plugin_mode" = "header_bar" ] && [ ! -f "$WORK_DIR/MiuiSystemUIPlugin.apk" ]; then
        err "--systemui-plugin-mode header_bar requires MiuiSystemUIPlugin.apk in $WORK_DIR (pass --miui-systemui-plugin or miui_systemui_plugin_url)"
        exit 1
    fi

    if [ $f_lunaris_dolby -eq 1 ] && [ "$api_level" -lt 33 ]; then
        err "--lunaris-dolby requires Android 13+ (API >= 33). Got API=${api_level}."
        exit 1
    fi

    if [ $f_abm -eq 1 ] && { [ ! -f "$WORK_DIR/framework.jar" ] || [ ! -f "$WORK_DIR/services.jar" ]; }; then
        err "Auto Brightness Min requires BOTH framework.jar (for SettingsHelper) and services.jar in $WORK_DIR"
        exit 1
    fi

    if { [ $f_fps_90_1 -eq 1 ] || [ $f_disable_ota_explicit -eq 1 ]; } && [ ! -f "$WORK_DIR/device_features.xml" ]; then
        err "--add-fps-90-1 / --disable-ota-validate requires device_features XML in $WORK_DIR (pass --device-features <codename>.xml or device_features_url)"
        exit 1
    fi

    local features_csv=""
    [ $f_sig -eq 1 ] && features_csv="${features_csv:+$features_csv,}disable_signature_verification"
    [ $f_kaorios_109 -eq 1 ] && features_csv="${features_csv:+$features_csv,}kaorios_toolbox_109"
    [ $f_kaorios_2062 -eq 1 ] && features_csv="${features_csv:+$features_csv,}kaorios_toolbox_2062"
    [ $f_kaorios_2064 -eq 1 ] && features_csv="${features_csv:+$features_csv,}kaorios_toolbox_2064"
    [ $f_cn_notif -eq 1 ] && features_csv="${features_csv:+$features_csv,}cn_notification_fix_${cn_notif_mode}"
    [ $f_cn_notif -eq 1 ] && [ -f "$WORK_DIR/PowerKeeper.apk" ] && features_csv="${features_csv:+$features_csv,}powerkeeper_notif_fix"
    [ $f_theme_reset -eq 1 ] && features_csv="${features_csv:+$features_csv,}fix_theme_reset"
    [ $f_epm -eq 1 ] && features_csv="${features_csv:+$features_csv,}extended_power_menu"
    [ $f_h4_sysui -eq 1 ] && features_csv="${features_csv:+$features_csv,}hyperos4_systemui_mods"
    [ "$plugin_mode" != "none" ] && features_csv="${features_csv:+$features_csv,}systemui_plugin_${plugin_mode}"
    [ $f_lunaris_dolby -eq 1 ] && features_csv="${features_csv:+$features_csv,}lunaris_dolby"
    [ $f_rotations -eq 1 ] && features_csv="${features_csv:+$features_csv,}allow_all_rotations"
    [ $f_abm -eq 1 ] && features_csv="${features_csv:+$features_csv,}auto_brightness_min"
    [ $f_fps_90_1 -eq 1 ] && features_csv="${features_csv:+$features_csv,}add_fps_90_1"
    [ -f "$WORK_DIR/device_features.xml" ] && [ $f_disable_ota -eq 1 ] && features_csv="${features_csv:+$features_csv,}disable_ota_validate"
    [ $f_settings_helper -eq 1 ] && features_csv="${features_csv:+$features_csv,}settings_helper"
    [ $f_secure -eq 1 ] && features_csv="${features_csv:+$features_csv,}disable_secure_flag"
    [ $f_gboard -eq 1 ] && features_csv="${features_csv:+$features_csv,}add_gboard"
    [ $f_max_freeform -gt 0 ] && features_csv="${features_csv:+$features_csv,}max_freeform_${f_max_freeform}"
    [ $f_unlock_ce -eq 1 ] && features_csv="${features_csv:+$features_csv,}unlock_content_extension"
    [ $f_fakegapps -eq 1 ] && features_csv="${features_csv:+$features_csv,}fakegapps"
    [ $f_kiproject -eq 1 ] && features_csv="${features_csv:+$features_csv,}kiproject"

    log "===================================================="
    log "XiaomiOS Framework Patcher (MIUI/HyperOS Android ${android_ver} / API ${api_level} / Region: ${rom_region})"
    log "Device: ${device_name} | ROM: ${version_name}"
    log "Features: ${features_csv}"
    log "===================================================="

    # Determine whether apktool pass is required upfront
    local need_apktool=0
    local defer_cn_smali=0
    if [ $f_cn_notif -eq 1 ] && [ "$cn_notif_mode" = "fcm_surgical" ] && [ -f "$WORK_DIR/services.jar" ] && [ -f "$WORK_DIR/miui-services.jar" ]; then
        defer_cn_smali=1
    fi
    if [ $f_sig -eq 1 ] || [ $f_kiproject -eq 1 ] || [ $f_kaorios_109 -eq 1 ] || [ $f_kaorios_2062 -eq 1 ] || [ $f_theme_reset -eq 1 ] || [ $f_epm -eq 1 ] || [ $f_h4_sysui -eq 1 ] || [ "$plugin_mode" = "header_bar" ] || [ $f_rotations -eq 1 ] || [ $f_abm -eq 1 ] || [ $f_settings_helper -eq 1 ] || [ $f_secure -eq 1 ] || [ $f_gboard -eq 1 ] || [ $f_max_freeform -gt 0 ] || [ $f_unlock_ce -eq 1 ] || { [ $f_cn_notif -eq 1 ] && { [ $defer_cn_smali -eq 0 ] || [ -f "$WORK_DIR/PowerKeeper.apk" ]; }; }; then
        need_apktool=1
    fi
    if [ $need_apktool -eq 1 ]; then
        ensure_apktool || exit 1
    fi

    # Stage & disassemble official KaoriosToolbox 2.0.6.2 assets upfront (used by both framework & services passes)
    if [ $f_kaorios_2062 -eq 1 ]; then
        source "${SCRIPTS_DIR}/core/kaorios_2062.sh"
        prepare_kaorios_2062_assets || exit 1
    fi

    # 1. framework.jar (Signature Bypass, Kaorios 1.0.9 / 2.0.6.2, Extended Power Menu, Allow All Rotations, SettingsHelper)
    if { [ $f_sig -eq 1 ] || [ $f_kiproject -eq 1 ] || [ $f_kaorios_109 -eq 1 ] || [ $f_kaorios_2062 -eq 1 ] || [ $f_epm -eq 1 ] || [ $f_rotations -eq 1 ] || [ $f_settings_helper -eq 1 ]; } && [ -f "$WORK_DIR/framework.jar" ]; then
        local fw_dir
        fw_dir=$(decompile_jar "$WORK_DIR/framework.jar")
        [ "$android_ver" = "15" ] && python3 "${SCRIPTS_DIR}/patches/invoke_custom_a15.py" --dir "$fw_dir"
        [ $f_sig -eq 1 ] && python3 "${SCRIPTS_DIR}/patches/signature_bypass.py" --target framework --dir "$fw_dir" --api "$api_level"
        [ $f_kaorios_109 -eq 1 ] && python3 "${SCRIPTS_DIR}/patches/kaorios_109.py" --dir "$fw_dir" --utils-dir "${PROJECT_ROOT}/kaorios_toolbox/utils/kaorios"
        [ $f_epm -eq 1 ] && python3 "${SCRIPTS_DIR}/patches/extended_power_menu.py" --target framework --dir "$fw_dir"
        [ $f_rotations -eq 1 ] && python3 "${SCRIPTS_DIR}/patches/allow_all_rotations.py" --target framework --dir "$fw_dir"
        [ $f_settings_helper -eq 1 ] && python3 "${SCRIPTS_DIR}/patches/settings_helper.py" --dir "$fw_dir" --pack-dir "${PROJECT_ROOT}/templates/smali-packs/SettingsHelper"
        [ $f_kaorios_2062 -eq 1 ] && python3 "${SCRIPTS_DIR}/patches/kaorios_2062.py" --target framework --dir "$fw_dir" --payload-smali "$KAORIOS_2062_SMALI_DIR"
        [ $f_kiproject -eq 1 ] && python3 "${SCRIPTS_DIR}/patches/kiproject.py" --target framework --dir "$fw_dir"
        recompile_jar "$WORK_DIR/framework.jar" >/dev/null
        rm -rf "$fw_dir"
    fi

    # 2. services.jar (Signature Bypass, Kaorios 2.0.6.2, Extended Power Menu, Allow All Rotations, Auto Brightness Min, Disable Secure Flag)
    if { [ $f_sig -eq 1 ] || [ $f_kaorios_2062 -eq 1 ] || [ $f_epm -eq 1 ] || [ $f_rotations -eq 1 ] || [ $f_abm -eq 1 ] || [ $f_secure -eq 1 ]; } && [ -f "$WORK_DIR/services.jar" ]; then
        local sv_dir
        sv_dir=$(decompile_jar "$WORK_DIR/services.jar")
        [ "$android_ver" = "15" ] && python3 "${SCRIPTS_DIR}/patches/invoke_custom_a15.py" --dir "$sv_dir"
        [ $f_sig -eq 1 ] && python3 "${SCRIPTS_DIR}/patches/signature_bypass.py" --target services --dir "$sv_dir" --api "$api_level"
        [ $f_epm -eq 1 ] && python3 "${SCRIPTS_DIR}/patches/extended_power_menu.py" --target services --dir "$sv_dir"
        [ $f_rotations -eq 1 ] && python3 "${SCRIPTS_DIR}/patches/allow_all_rotations.py" --target services --dir "$sv_dir"
        [ $f_abm -eq 1 ] && python3 "${SCRIPTS_DIR}/patches/auto_brightness_min.py" --dir "$sv_dir" --api "$api_level" --pack-dir "${PROJECT_ROOT}/templates/smali-packs/automatic_brightness_min"
        [ $f_secure -eq 1 ] && python3 "${SCRIPTS_DIR}/patches/disable_secure_flag.py" --target services --dir "$sv_dir"
        [ $f_kaorios_2062 -eq 1 ] && python3 "${SCRIPTS_DIR}/patches/kaorios_2062.py" --target services --dir "$sv_dir" --payload-smali "$KAORIOS_2062_SMALI_DIR"
        recompile_jar "$WORK_DIR/services.jar" >/dev/null
        rm -rf "$sv_dir"
    fi

    # 2b. Optional stock MiuiSystemUI.apk DEX-only patch (HyperOS 4 mods and/or Extended Power Menu)
    if [ -f "$WORK_DIR/MiuiSystemUI.apk" ]; then
        if [ $f_h4_sysui -eq 1 ]; then
            local h4_args=()
            [ $f_epm -eq 1 ] && h4_args+=(--with-extended-power-menu)
            python3 "${SCRIPTS_DIR}/patches/hyperos4_systemui_mods.py" \
                --apk "$WORK_DIR/MiuiSystemUI.apk" \
                --out "$WORK_DIR/MiuiSystemUI_patched.apk" \
                --apktool "${TOOLS_DIR}/apktool.jar" \
                "${h4_args[@]}"
        elif [ $f_epm -eq 1 ]; then
            python3 "${SCRIPTS_DIR}/patches/extended_power_menu.py" \
                --target miui-systemui \
                --apk "$WORK_DIR/MiuiSystemUI.apk" \
                --out "$WORK_DIR/MiuiSystemUI_patched.apk" \
                --apktool "${TOOLS_DIR}/apktool.jar"
        fi
    fi

    # 2c. Optional MiuiSystemUIPlugin.apk mod (nothing_freestyle for HyperOS 3+/A15+ or header_bar patcher)
    if [ "$plugin_mode" = "nothing_freestyle" ]; then
        source "${SCRIPTS_DIR}/core/nothing_plugin.sh"
        install_nothing_plugin_freestyle \
            "$version_name" \
            "$api_level" \
            "$WORK_DIR/MiuiSystemUIPlugin_patched.apk" \
            "${NOTHING_PLUGIN_ZIP:-}" || exit $?
    elif [ "$plugin_mode" = "header_bar" ] && [ -f "$WORK_DIR/MiuiSystemUIPlugin.apk" ]; then
        python3 "${SCRIPTS_DIR}/patches/systemui_plugin_mod.py" \
            --mode "$plugin_mode" \
            --apk "$WORK_DIR/MiuiSystemUIPlugin.apk" \
            --out "$WORK_DIR/MiuiSystemUIPlugin_patched.apk" \
            --apktool "${TOOLS_DIR}/apktool.jar"
    fi

    # 2d. Optional LunarisDolby (ProjectZK, Android 13+ / API >= 33)
    if [ $f_lunaris_dolby -eq 1 ]; then
        source "${SCRIPTS_DIR}/core/lunaris_dolby.sh"
        install_lunaris_dolby \
            "$api_level" \
            "$WORK_DIR/lunaris_dolby_payload" \
            "${LUNARIS_DOLBY_ZIP:-}" || exit $?
    fi

    # 3. miui-services.jar (Signature Bypass / Theme Reset Fix / Secure Flag / Gboard / Extras / or non-deferred CN Notification Fix)
    if { [ $f_sig -eq 1 ] || [ $f_theme_reset -eq 1 ] || [ $f_secure -eq 1 ] || [ $f_gboard -eq 1 ] || [ $f_max_freeform -gt 0 ] || [ $f_unlock_ce -eq 1 ] || { [ $f_cn_notif -eq 1 ] && [ $defer_cn_smali -eq 0 ]; }; } && [ -f "$WORK_DIR/miui-services.jar" ]; then
        local ms_dir
        ms_dir=$(decompile_jar "$WORK_DIR/miui-services.jar")
        [ "$android_ver" = "15" ] && python3 "${SCRIPTS_DIR}/patches/invoke_custom_a15.py" --dir "$ms_dir"
        [ $f_sig -eq 1 ] && python3 "${SCRIPTS_DIR}/patches/signature_bypass.py" --target miui-services --dir "$ms_dir" --api "$api_level"
        [ $f_theme_reset -eq 1 ] && python3 "${SCRIPTS_DIR}/patches/fix_theme_reset.py" --target miui-services --dir "$ms_dir"
        if [ $f_cn_notif -eq 1 ] && [ $defer_cn_smali -eq 0 ]; then
            python3 "${SCRIPTS_DIR}/patches/cn_notification_fix.py" --dir "$ms_dir" --mode "$cn_notif_mode"
        fi
        [ $f_secure -eq 1 ] && python3 "${SCRIPTS_DIR}/patches/disable_secure_flag.py" --target miui-services --dir "$ms_dir"
        [ $f_gboard -eq 1 ] && python3 "${SCRIPTS_DIR}/patches/add_gboard.py" --target miui-services --dir "$ms_dir"
        if [ $f_max_freeform -gt 0 ] || [ $f_unlock_ce -eq 1 ]; then
            local extra_args=()
            [ $f_max_freeform -gt 0 ] && extra_args+=(--max-freeform "$f_max_freeform")
            [ $f_unlock_ce -eq 1 ] && extra_args+=(--unlock-content-extension)
            python3 "${SCRIPTS_DIR}/patches/miui_extras.py" --dir "$ms_dir" "${extra_args[@]}"
        fi
        recompile_jar "$WORK_DIR/miui-services.jar" >/dev/null
        rm -rf "$ms_dir"
    fi

    # 4. miui-framework.jar (Theme Reset Fix / Gboard + Enhanced Keyboard)
    if { [ $f_theme_reset -eq 1 ] || [ $f_gboard -eq 1 ]; } && [ -f "$WORK_DIR/miui-framework.jar" ]; then
        local mf_dir
        mf_dir=$(decompile_jar "$WORK_DIR/miui-framework.jar")
        [ "$android_ver" = "15" ] && python3 "${SCRIPTS_DIR}/patches/invoke_custom_a15.py" --dir "$mf_dir"
        [ $f_theme_reset -eq 1 ] && python3 "${SCRIPTS_DIR}/patches/fix_theme_reset.py" --target miui-framework --dir "$mf_dir"
        [ $f_gboard -eq 1 ] && python3 "${SCRIPTS_DIR}/patches/add_gboard.py" --target miui-framework --dir "$mf_dir"
        recompile_jar "$WORK_DIR/miui-framework.jar" >/dev/null
        rm -rf "$mf_dir"
    fi

    # 5. CN Surgical FCM Notification Fix (biplobsd/fcm_notification_fix v1.5 engine + automatic Smali fallback)
    if [ $f_cn_notif -eq 1 ] && [ $defer_cn_smali -eq 1 ]; then
        source "${SCRIPTS_DIR}/core/cn_fcm_fix.sh"
        if ! apply_cn_fcm_surgical_engine "$api_level" "$android_ver"; then
            log "Running Smali fallback CN/FCM patcher on miui-services.jar..."
            ensure_apktool || exit 1
            local fallback_ms_in="${WORK_DIR}/miui-services_patched.jar"
            [ ! -f "$fallback_ms_in" ] && fallback_ms_in="${WORK_DIR}/miui-services.jar"
            local fb_dir
            fb_dir=$(decompile_jar "$fallback_ms_in")
            [ "$android_ver" = "15" ] && python3 "${SCRIPTS_DIR}/patches/invoke_custom_a15.py" --dir "$fb_dir"
            python3 "${SCRIPTS_DIR}/patches/cn_notification_fix.py" --dir "$fb_dir" --mode "fcm_surgical"
            # Preserve output filename miui-services_patched.jar
            local fb_out
            fb_out=$(recompile_jar "$fallback_ms_in")
            [ "$fb_out" != "${WORK_DIR}/miui-services_patched.jar" ] && mv -f "$fb_out" "${WORK_DIR}/miui-services_patched.jar"
            rm -rf "$fb_dir"
        fi
    fi

    # 5b. Optional stock PowerKeeper.apk DEX-only CN GMS control bypass (A13-A17+)
    if [ $f_cn_notif -eq 1 ] && [ -f "$WORK_DIR/PowerKeeper.apk" ]; then
        ensure_apktool || exit 1
        python3 "${SCRIPTS_DIR}/patches/powerkeeper_notif_fix.py" \
            --apk "$WORK_DIR/PowerKeeper.apk" \
            --out "$WORK_DIR/PowerKeeper_patched.apk" \
            --apktool "${TOOLS_DIR}/apktool.jar"
    fi

    # 6. KaoriosToolbox 2.0.6.4 (or 2.0.6.2 / 1.0.9 mode tracking + standalone FakeGApps)
    local kaorios_mode="none"
    if [ $f_kaorios_109 -eq 1 ]; then
        kaorios_mode="1.0.9"
    elif [ $f_kaorios_2062 -eq 1 ]; then
        kaorios_mode="2.0.6.2"
    fi
    if [ $f_kaorios_2064 -eq 1 ]; then
        [ $f_secure -eq 1 ] && export KAORIOS_DISABLE_SECURE_FLAG=1
        source "${SCRIPTS_DIR}/core/kaorios_2064.sh"
        (cd "$WORK_DIR" && apply_kaorios_2064_patches "$api_level") || exit 1
        kaorios_mode="2.0.6.4"
    elif [ $f_fakegapps -eq 1 ]; then
        source "${SCRIPTS_DIR}/core/kaorios_2064.sh"
        ensure_kaorios_patcher_cli || exit 1
        local sv_in="${WORK_DIR}/services_patched.jar"
        [ ! -f "$sv_in" ] && sv_in="${WORK_DIR}/services.jar"
        [ -f "$sv_in" ] || { err "FakeGApps requires services.jar"; exit 1; }
        java -jar "$KAORIOS_CLI_JAR" fakegapps --services "$sv_in" --out "${WORK_DIR}/services_patched.jar" --api "$api_level" || exit 1
    fi

    # 6b. Optional build-time device_features XML patch (fpsList +90/+1 Hz and/or disable support_ota_validate)
    if [ -f "$WORK_DIR/device_features.xml" ]; then
        local df_args=()
        [ $f_fps_90_1 -eq 1 ] && df_args+=(--add-fps-90-1)
        [ $f_disable_ota -eq 1 ] && df_args+=(--disable-ota-validate)
        if [ ${#df_args[@]} -gt 0 ]; then
            set +e
            sh "${PROJECT_ROOT}/templates/fps-list/patch_fps_list.sh" "${df_args[@]}" "$WORK_DIR/device_features.xml" "$WORK_DIR/device_features_patched.xml"
            local df_rc=$?
            set -e
            if [ "$df_rc" -eq 0 ]; then
                log "✓ Patched device_features XML (${df_args[*]})"
            elif [ "$df_rc" -eq 3 ]; then
                log "• device_features XML already patched (${df_args[*]})"
            else
                warn "device_features XML patch skipped (exit code $df_rc)"
            fi
        fi
    fi

    # 7. Build universal Magisk/KernelSU/SukiSU/APatch module ZIP
    if [ $build_module -eq 1 ]; then
        create_universal_module "$api_level" "$android_ver" "$device_name" "$version_name" "$kaorios_mode" \
            "$features_csv" "${WORKFLOW_RUN_ID:-local}" "${WORKFLOW_URL:-}" "$f_cn_notif" "$f_fps_90_1"
    fi

    log "✓ All patching tasks finished successfully!"
}

main "$@"
