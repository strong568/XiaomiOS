#!/usr/bin/env bash
# scripts/core/module.sh - Universal Magisk / KernelSU / SukiSU / APatch module packer (A12-A17+)

create_universal_module() {
    local api_level="$1"
    local android_ver="$2"
    local device_name="$3"
    local version_name="$4"
    local kaorios_mode="${5:-none}"
    local features_csv="${6:-}"
    local workflow_run_id="${7:-local}"
    local workflow_url="${8:-}"
    local cn_fcm_enabled="${9:-0}"

    local tpl_dir="${PROJECT_ROOT}/templates/universal-module"
    local build_dir="${WORK_DIR}/build_module"
    rm -rf "$build_dir"
    cp -r "$tpl_dir" "$build_dir" || {
        err "Universal module template not found at $tpl_dir"
        return 1
    }

    local safe_ver_code
    safe_ver_code=$(date -u '+%Y%m%d')
    local module_prop="$build_dir/module.prop"
    cat > "$module_prop" <<EOF
id=xiaomios_framework_patcher
name=XiaomiOS Framework Patcher (A${android_ver})
version=${version_name}
versionCode=${safe_ver_code}
author=strong568
description=MIUI/HyperOS A${android_ver} (${device_name}) — ${features_csv}
minMagisk=20400
minApi=${api_level}
maxApi=${api_level}
requireReboot=true
EOF

    mkdir -p "$build_dir/system/framework" "$build_dir/system/system_ext/framework"
    [ -f "${WORK_DIR}/framework_patched.jar" ] && cp "${WORK_DIR}/framework_patched.jar" "$build_dir/system/framework/framework.jar"
    [ -f "${WORK_DIR}/services_patched.jar" ] && cp "${WORK_DIR}/services_patched.jar" "$build_dir/system/framework/services.jar"
    [ -f "${WORK_DIR}/miui-services_patched.jar" ] && cp "${WORK_DIR}/miui-services_patched.jar" "$build_dir/system/system_ext/framework/miui-services.jar"
    [ -f "${WORK_DIR}/miui-framework_patched.jar" ] && cp "${WORK_DIR}/miui-framework_patched.jar" "$build_dir/system/system_ext/framework/miui-framework.jar"
    if [ -f "${WORK_DIR}/MiuiSystemUI_patched.apk" ]; then
        mkdir -p "$build_dir/system/system_ext/priv-app/MiuiSystemUI"
        cp "${WORK_DIR}/MiuiSystemUI_patched.apk" "$build_dir/system/system_ext/priv-app/MiuiSystemUI/MiuiSystemUI.apk"
        case "$features_csv" in
            *hyperos4_systemui_mods*extended_power_menu*|*extended_power_menu*hyperos4_systemui_mods*)
                log "  • Bundled patched MiuiSystemUI.apk (HyperOS 4 Mods + Extended Power Menu)"
                ;;
            *hyperos4_systemui_mods*)
                log "  • Bundled patched MiuiSystemUI.apk (HyperOS 4 Mod Pack)"
                ;;
            *)
                log "  • Bundled patched MiuiSystemUI.apk (Stock-ROM Extended Power Menu)"
                ;;
        esac
    fi
    if [ -f "${WORK_DIR}/MiuiSystemUIPlugin_patched.apk" ]; then
        mkdir -p "$build_dir/system/system_ext/priv-app/MiuiSystemUIPlugin"
        cp "${WORK_DIR}/MiuiSystemUIPlugin_patched.apk" "$build_dir/system/system_ext/priv-app/MiuiSystemUIPlugin/MiuiSystemUIPlugin.apk"
        case "$features_csv" in
            *nothing_freestyle*)
                log "  • Bundled MiuiSystemUIPlugin.apk (NothingPlugin FreeStyle 1.0)"
                ;;
            *)
                log "  • Bundled patched MiuiSystemUIPlugin.apk (Control Center Header Bar)"
                ;;
        esac
    fi
    if [ -f "${WORK_DIR}/PowerKeeper_patched.apk" ]; then
        mkdir -p "$build_dir/system/priv-app/PowerKeeper"
        cp "${WORK_DIR}/PowerKeeper_patched.apk" "$build_dir/system/priv-app/PowerKeeper/PowerKeeper.apk"
        log "  • Bundled patched PowerKeeper.apk (CN GMS Control Bypass)"
    fi
    if [ -f "${WORK_DIR}/device_features_patched.xml" ]; then
        local df_name="${DEVICE_FEATURES_BASENAME:-${device_name}.xml}"
        mkdir -p "$build_dir/system/product/etc/device_features"
        cp "${WORK_DIR}/device_features_patched.xml" "$build_dir/system/product/etc/device_features/${df_name}"
        log "  • Bundled patched device_features/${df_name}"
    fi
    if [ -f "${WORK_DIR}/lunaris_dolby_payload/product/priv-app/LunarisDolby/LunarisDolby.apk" ]; then
        mkdir -p "$build_dir/system/product/priv-app/LunarisDolby" \
                 "$build_dir/system/product/etc/permissions" \
                 "$build_dir/system/product/etc/sysconfig"
        cp "${WORK_DIR}/lunaris_dolby_payload/product/priv-app/LunarisDolby/LunarisDolby.apk" \
           "$build_dir/system/product/priv-app/LunarisDolby/LunarisDolby.apk"
        cp "${WORK_DIR}/lunaris_dolby_payload/product/etc/permissions/privapp-permissions-dolby.xml" \
           "$build_dir/system/product/etc/permissions/privapp-permissions-dolby.xml"
        cp "${WORK_DIR}/lunaris_dolby_payload/product/etc/sysconfig/hiddenapi-whitelist-dolby.xml" \
           "$build_dir/system/product/etc/sysconfig/hiddenapi-whitelist-dolby.xml"
        log "  • Bundled LunarisDolby (ProjectZK, A13+ / product/priv-app + permissions + sysconfig)"
    fi

    # Remove empty framework directories so we don't mount empty dirs
    rmdir "$build_dir/system/system_ext/framework" 2>/dev/null || true
    rmdir "$build_dir/system/system_ext" 2>/dev/null || true
    rmdir "$build_dir/system/framework" 2>/dev/null || true

    # KaoriosToolbox 2.0.6.4 integration
    if [ "$kaorios_mode" = "2.0.6.4" ]; then
        local k2_payload="${WORK_DIR}/kaorios_2064_payload"
        if [ -d "$k2_payload" ]; then
            log "Packaging KaoriosToolbox 2.0.6.4 components (4-ABI libkaoripif.so + sepolicy + permissions)..."
            if [ -f "$k2_payload/system/lib64/libkaoripif.so" ]; then
                mkdir -p "$build_dir/system/lib64"
                cp "$k2_payload/system/lib64/libkaoripif.so" "$build_dir/system/lib64/libkaoripif.so"
            fi
            if [ -f "$k2_payload/system/lib/libkaoripif.so" ]; then
                mkdir -p "$build_dir/system/lib"
                cp "$k2_payload/system/lib/libkaoripif.so" "$build_dir/system/lib/libkaoripif.so"
            fi
            [ -d "$k2_payload/kaoripif" ] && cp -r "$k2_payload/kaoripif" "$build_dir/kaoripif"

            local k2_tpl="$k2_payload/module-template"
            [ -f "$k2_tpl/sepolicy.rule" ] && cp "$k2_tpl/sepolicy.rule" "$build_dir/sepolicy.rule"
            if [ -f "$k2_tpl/system/etc/permissions/com.kousei.kaorios.xml" ]; then
                mkdir -p "$build_dir/system/etc/permissions"
                cp "$k2_tpl/system/etc/permissions/com.kousei.kaorios.xml" "$build_dir/system/etc/permissions/com.kousei.kaorios.xml"
            fi
            [ -f "$k2_tpl/action.sh" ] && cp "$k2_tpl/action.sh" "$build_dir/action.sh"
            [ -f "$k2_tpl/post-fs-data.sh" ] && cp "$k2_tpl/post-fs-data.sh" "$build_dir/post-fs-data.sh"
            if [ -f "$k2_tpl/service.sh" ]; then
                cp "$k2_tpl/service.sh" "$build_dir/service.sh"
                cat >> "$build_dir/service.sh" <<'EOF'

if [ -f "${MODDIR:-${0%/*}}/system/priv-app/KaoriosToolbox/KaoriosToolbox.apk" ]; then
    pm install -r "${MODDIR:-${0%/*}}/system/priv-app/KaoriosToolbox/KaoriosToolbox.apk" >/dev/null 2>&1 || true
fi
EOF
            fi
            if [ -f "$k2_payload/KaoriosToolbox.apk" ]; then
                mkdir -p "$build_dir/system/priv-app/KaoriosToolbox"
                cp "$k2_payload/KaoriosToolbox.apk" "$build_dir/system/priv-app/KaoriosToolbox/KaoriosToolbox.apk"
                log "  • Bundled KaoriosToolbox 2.0.6.4 APK"
            fi
        fi
    elif [ "$kaorios_mode" = "2.0.6.2" ]; then
        local k2062_payload="${WORK_DIR}/kaorios_2062_payload"
        local k2062_tpl="${PROJECT_ROOT}/kaorios_toolbox_2062"
        if [ -d "$k2062_payload" ]; then
            log "Packaging KaoriosToolbox 2.0.6.2 (Stable) components (libkaoripif.so + APK + permissions + sepolicy + post-boot props)..."
            if [ -f "$k2062_payload/system/lib64/libkaoripif.so" ]; then
                mkdir -p "$build_dir/system/lib64"
                cp "$k2062_payload/system/lib64/libkaoripif.so" "$build_dir/system/lib64/libkaoripif.so"
            fi
            if [ -f "$k2062_payload/system/lib/libkaoripif.so" ]; then
                mkdir -p "$build_dir/system/lib"
                cp "$k2062_payload/system/lib/libkaoripif.so" "$build_dir/system/lib/libkaoripif.so"
            fi
            if [ -f "$k2062_tpl/com.kousei.kaorios.xml" ]; then
                mkdir -p "$build_dir/system/etc/permissions"
                cp "$k2062_tpl/com.kousei.kaorios.xml" "$build_dir/system/etc/permissions/com.kousei.kaorios.xml"
            fi
            [ -f "$k2062_tpl/sepolicy.rule" ] && cp "$k2062_tpl/sepolicy.rule" "$build_dir/sepolicy.rule"
            if [ -f "$k2062_payload/KaoriosToolbox.apk" ]; then
                mkdir -p "$build_dir/system/priv-app/KaoriosToolbox"
                cp "$k2062_payload/KaoriosToolbox.apk" "$build_dir/system/priv-app/KaoriosToolbox/KaoriosToolbox.apk"
                unzip -qo "$k2062_payload/KaoriosToolbox.apk" "lib/*" -d "$build_dir/system/priv-app/KaoriosToolbox/" 2>/dev/null || true
                log "  • Bundled KaoriosToolbox 2.0.6.2 APK & extracted native libs"
            fi
            cat >> "$build_dir/service.sh" <<'EOF'

# Kaorios Toolbox 2.0.6.2 post-boot Play Integrity properties (safe after boot_completed=1)
_k2062_find_resetprop() {
    if command -v resetprop >/dev/null 2>&1; then
        command -v resetprop
        return 0
    fi
    for _p in /data/adb/ksu/bin/resetprop /data/adb/magisk/resetprop /data/adb/ap/bin/resetprop; do
        if [ -x "$_p" ]; then
            echo "$_p"
            return 0
        fi
    done
    return 1
}

if _K2062_RP=$(_k2062_find_resetprop); then
    for _item in \
        ro.boot.verifiedbootstate=green \
        ro.boot.veritymode=enforcing \
        vendor.boot.vbmeta.device_state=locked \
        ro.secureboot.lockstate=locked \
        ro.boot.flash.locked=1 \
        ro.boot.vbmeta.device_state=locked \
        ro.boot.selinux=enforcing \
        sys.oem_unlock_allowed=0 \
        ro.boot.veritymode.managed=yes \
        ro.debuggable=0 \
        ro.force.debuggable=0 \
        ro.secure=1 \
        vendor.boot.verifiedbootstate=green; do
        "$_K2062_RP" -n "${_item%%=*}" "${_item#*=}" >/dev/null 2>&1 || true
    done
    for _item in \
        ro.boot.warranty_bit=0 \
        ro.vendor.boot.warranty_bit=0 \
        ro.vendor.warranty_bit=0 \
        ro.warranty_bit=0 \
        ro.boot.realmebootstate=green \
        ro.boot.realme.lockstate=1; do
        if [ -n "$(getprop "${_item%%=*}")" ]; then
            "$_K2062_RP" -n "${_item%%=*}" "${_item#*=}" >/dev/null 2>&1 || true
        fi
    done
fi
EOF
        else
            warn "KaoriosToolbox 2.0.6.2 payload directory not found at $k2062_payload"
        fi
    elif [ "$kaorios_mode" = "1.0.9" ]; then
        local k1_dir="${PROJECT_ROOT}/kaorios_toolbox"
        if [ -d "$k1_dir" ]; then
            log "Packaging KaoriosToolbox 1.0.9 (Legacy) components (APK + native libs + privapp permissions + system.prop)..."
            if [ -f "$k1_dir/KaoriosToolbox.apk" ]; then
                mkdir -p "$build_dir/system/priv-app/KaoriosToolbox/lib"
                cp "$k1_dir/KaoriosToolbox.apk" "$build_dir/system/priv-app/KaoriosToolbox/KaoriosToolbox.apk"
                unzip -qo "$k1_dir/KaoriosToolbox.apk" "lib/*" -d "$build_dir/system/priv-app/KaoriosToolbox/" 2>/dev/null || true
                log "  • Bundled KaoriosToolbox 1.0.9 APK & extracted native libs"
            fi
            if [ -f "$k1_dir/privapp_whitelist_com.kousei.kaorios.xml" ]; then
                mkdir -p "$build_dir/system/etc/permissions"
                cp "$k1_dir/privapp_whitelist_com.kousei.kaorios.xml" "$build_dir/system/etc/permissions/privapp_whitelist_com.kousei.kaorios.xml"
            fi
            {
                echo ""
                echo "# Kaorios Toolbox 1.0.9 (Legacy)"
                echo "persist.sys.kaorios=kousei"
                echo "ro.control_privapp_permissions="
            } >> "$build_dir/system.prop"
        else
            warn "Kaorios Toolbox 1.0.9 assets directory not found at $k1_dir"
        fi
    fi

    # China ROM Notification & FCM runtime layer (+ KernelSU/APatch/Magisk WebUI when surgical FCM applied)
    if [ "$cn_fcm_enabled" = "1" ]; then
        log "Packaging China ROM Notification & FCM runtime layer..."
        cp "${PROJECT_ROOT}/templates/cn-fcm/cn_fcm_boot.sh" "$build_dir/cn_fcm_boot.sh"
        chmod +x "$build_dir/cn_fcm_boot.sh"
        cat >> "$build_dir/service.sh" <<'EOF'

# China ROM Notification & FCM Push Fix (PowerKeeper GMS disarm, Doze/AppOps, Lockscreen/AOD wakeup)
if [ -f "${MODDIR:-${0%/*}}/cn_fcm_boot.sh" ]; then
    sh "${MODDIR:-${0%/*}}/cn_fcm_boot.sh" &
fi
EOF
        local fcm_assets="${WORK_DIR}/cn_fcm_assets"
        if [ -f "${fcm_assets}/.surgical_applied" ]; then
            if [ -f "${fcm_assets}/common.sh" ]; then
                sed 's/\*fcm_notification_fix(/*xiaomios_framework_patcher(/g' "${fcm_assets}/common.sh" > "$build_dir/common.sh"
            fi
            if [ -d "${fcm_assets}/webroot" ]; then
                cp -r "${fcm_assets}/webroot" "$build_dir/webroot"
                for wfile in "$build_dir/webroot/app.js" "$build_dir/webroot/cgi-bin/exec"; do
                    if [ -f "$wfile" ]; then
                        sed -i \
                            -e 's|/data/adb/modules/fcm_notification_fix|/data/adb/modules/xiaomios_framework_patcher|g' \
                            -e 's|/data/adb/modules_update/fcm_notification_fix|/data/adb/modules_update/xiaomios_framework_patcher|g' \
                            "$wfile"
                    fi
                done
                chmod +x "$build_dir/webroot/cgi-bin/exec" 2>/dev/null || true
                log "  • Bundled KernelSU/APatch/Magisk FCM WebUI (Allow All / Whitelist / Blacklist + 6 Sound Anti-Mute)"
            fi
        fi
    fi

    chmod +x "$build_dir/customize.sh" "$build_dir/service.sh" "$build_dir/post-fs-data.sh" "$build_dir/action.sh" 2>/dev/null || true

    generate_manifest "$device_name" "$version_name" "$android_ver" "$api_level" "$features_csv" "$workflow_run_id" "$workflow_url"
    if [ -f "${WORK_DIR}/build-manifest.json" ]; then
        mkdir -p "$build_dir/META-INF"
        cp "${WORK_DIR}/build-manifest.json" "$build_dir/META-INF/build-manifest.json"
    fi

    local safe_dev safe_ver zip_name
    safe_dev=$(printf "%s" "$device_name" | sed 's/[^a-zA-Z0-9._-]/_/g')
    safe_ver=$(printf "%s" "$version_name" | sed 's/[^a-zA-Z0-9._-]/-/g')
    zip_name="${WORK_DIR}/XiaomiOS-FrameworkPatcher-A${android_ver}-${safe_dev}-${safe_ver}.zip"
    rm -f "$zip_name"

    (cd "$build_dir" && zip -r -q "$zip_name" .) || {
        err "Failed to pack module ZIP: $zip_name"
        return 1
    }

    update_manifest_with_zip_checksum "$zip_name"
    log "✓ Created module: $(basename "$zip_name")"
    echo "$zip_name"
}
