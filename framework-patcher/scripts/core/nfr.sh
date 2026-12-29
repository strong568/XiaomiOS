#!/usr/bin/env bash
# scripts/core/nfr.sh — NativeForgeRom (NFR) asset downloader (primary + NFR release fallback mirror)
# and module / Inside-ROM packager.
#
# Attribution (FrameworkForgePatcher Non-Commercial Attribution License):
#   - NativeForgeRom — developed by Ahmad Wael: https://github.com/ahmadwael/NativeForgeRom
#   - Based on FrameworkForgePatcher — created by Jefino9488: https://github.com/Jefino9488/FrameworkForgePatcher

NFR_VERSION="${NFR_VERSION:-V1.0}"
NFR_PRIMARY_BASE="${NFR_PRIMARY_BASE:-https://github.com/ahmadwael/NativeForgeRom/releases/download/${NFR_VERSION}}"
NFR_FALLBACK_BASE="${NFR_FALLBACK_BASE:-https://github.com/strong568/XiaomiOS_FrameworkPatcher/releases/download/NFR}"

# Pinned SHA-256 digests (byte-identical on upstream V1.0 and repo NFR fallback release)
NFR_PATCHER_ZIP_SHA256="ab70e9eeb471b769ff03b02de434c72ef620ce17144f7e59c72830a7ecf2059b"
NFR_CLASSES_NATIVE_SHA256="bd7aafd443bb839ac1102241744c4a760021a9fb0ec24bdc485f9058a4d017d9"
NFR_CLASSES_SETTINGS_SHA256="2c2219499ceec4a7cb5f8d763c7ab975070be092aa4ed0a3ff0e3129f3bcb79b"
NFR_SETTINGS_XML_SHA256="16a5ff9cc553a1868c05b7c1448b3ba92543bff88a542f9c7c7a163f91e3d414"
NFR_LIB_SHA256="8934f313fc4e9befae047333fcd8d88bd77b904822cb27038cc8b4b5cc12eabf"
NFR_HELPER_SHA256="6d82fc8e92089ce24226636ec4d24deb15655d7a7473d37d24fa4ae53588c1df"
NFR_INIT_RC_SHA256="de261cba06773d2e2e3b46d8e5445617fc337026edd035e2e10aa349bdd81125"
NFR_MANAGER_ZIP_SHA256="05c79df782f387950f7fe7130fd0e318ae02530e382bb566e24c2f3f68719ddf"

_nfr_sha256() {
    local f="$1"
    if command -v sha256sum >/dev/null 2>&1; then
        sha256sum "$f" | awk '{print $1}'
    elif command -v shasum >/dev/null 2>&1; then
        shasum -a 256 "$f" | awk '{print $1}'
    else
        python3 -c 'import hashlib,sys; print(hashlib.sha256(open(sys.argv[1],"rb").read()).hexdigest())' "$f"
    fi
}

_nfr_download_verified() {
    local dest="$1"
    local expected_sha="$2"
    shift 2
    local url tmp got
    tmp="${dest}.part"
    mkdir -p "$(dirname "$dest")"

    for url in "$@"; do
        [ -z "$url" ] && continue
        rm -f "$tmp"
        log "[NFR] Downloading $(basename "$dest") from ${url}..."
        if curl -fsSL --retry 2 --retry-delay 2 -L -o "$tmp" "$url"; then
            if [ -n "$expected_sha" ]; then
                got=$(_nfr_sha256 "$tmp")
                if [ "$got" != "$expected_sha" ]; then
                    warn "[NFR] SHA-256 mismatch from ${url} (expected ${expected_sha}, got ${got})"
                    rm -f "$tmp"
                    continue
                fi
            fi
            mv -f "$tmp" "$dest"
            log "[NFR] ✓ Verified $(basename "$dest")"
            return 0
        fi
        warn "[NFR] Failed to download from ${url}"
        rm -f "$tmp"
    done
    return 1
}

# Downloads/validates NativeForgeRomPatcher.zip (primary upstream V1.0 -> fallback NFR release)
# and extracts required runtime assets & module template into $WORK_DIR/nfr_assets.
ensure_nfr_assets() {
    local tools_dir="${TOOLS_DIR:-${PROJECT_ROOT}/tools}"
    local cache_dir="${tools_dir}/nfr"
    local custom_url="${1:-${NFR_ZIP_URL:-}}"
    local zip_path="${cache_dir}/NativeForgeRomPatcher.zip"
    mkdir -p "$cache_dir"

    if [ -n "$custom_url" ]; then
        if [ -f "$custom_url" ]; then
            zip_path="$custom_url"
            log "[NFR] Using local NativeForgeRomPatcher.zip: $zip_path"
        else
            _nfr_download_verified "$zip_path" "" "$custom_url" || {
                err "[NFR] Failed to download custom NFR ZIP: $custom_url"
                return 1
            }
        fi
    else
        local use_cache=0
        if [ -s "$zip_path" ] && [ "$(_nfr_sha256 "$zip_path")" = "$NFR_PATCHER_ZIP_SHA256" ]; then
            use_cache=1
            log "[NFR] Using cached verified NativeForgeRomPatcher.zip"
        fi
        if [ "$use_cache" -eq 0 ]; then
            rm -f "$zip_path"
            _nfr_download_verified "$zip_path" "$NFR_PATCHER_ZIP_SHA256" \
                "${NFR_PRIMARY_BASE}/NativeForgeRomPatcher.zip" \
                "${NFR_FALLBACK_BASE}/NativeForgeRomPatcher.zip" || {
                err "[NFR] Failed to download NativeForgeRomPatcher.zip from primary and NFR fallback release"
                return 1
            }
        fi
    fi

    NFR_ASSETS_DIR="${WORK_DIR}/nfr_assets"
    rm -rf "$NFR_ASSETS_DIR"
    mkdir -p "$NFR_ASSETS_DIR"

    unzip -qo "$zip_path" \
        "NativeForgeRomFiles/classesNative.dex" \
        "NativeForgeRomFiles/classesSettings.dex" \
        "NativeForgeRomFiles/nativeforgerom_settings.xml" \
        "NativeForgeRomFiles/libnativeforge.so" \
        "NativeForgeRomFiles/nativeforgehelper" \
        "NativeForgeRomFiles/init.nativeforge.ext.rc" \
        "NativeForgeRomFiles/NFR-Manager-APK.zip" \
        "NativeForgeRomFiles/module_template/*" \
        -d "$NFR_ASSETS_DIR" || {
        err "[NFR] Failed to extract required files from $zip_path"
        return 1
    }

    local base="$NFR_ASSETS_DIR/NativeForgeRomFiles"
    if [ -z "$custom_url" ]; then
        [ "$(_nfr_sha256 "$base/classesNative.dex")" = "$NFR_CLASSES_NATIVE_SHA256" ] || { err "[NFR] classesNative.dex SHA-256 mismatch"; return 1; }
        [ "$(_nfr_sha256 "$base/classesSettings.dex")" = "$NFR_CLASSES_SETTINGS_SHA256" ] || { err "[NFR] classesSettings.dex SHA-256 mismatch"; return 1; }
        [ "$(_nfr_sha256 "$base/nativeforgerom_settings.xml")" = "$NFR_SETTINGS_XML_SHA256" ] || { err "[NFR] nativeforgerom_settings.xml SHA-256 mismatch"; return 1; }
        [ "$(_nfr_sha256 "$base/libnativeforge.so")" = "$NFR_LIB_SHA256" ] || { err "[NFR] libnativeforge.so SHA-256 mismatch"; return 1; }
        [ "$(_nfr_sha256 "$base/nativeforgehelper")" = "$NFR_HELPER_SHA256" ] || { err "[NFR] nativeforgehelper SHA-256 mismatch"; return 1; }
        [ "$(_nfr_sha256 "$base/init.nativeforge.ext.rc")" = "$NFR_INIT_RC_SHA256" ] || { err "[NFR] init.nativeforge.ext.rc SHA-256 mismatch"; return 1; }
        [ "$(_nfr_sha256 "$base/NFR-Manager-APK.zip")" = "$NFR_MANAGER_ZIP_SHA256" ] || { err "[NFR] NFR-Manager-APK.zip SHA-256 mismatch"; return 1; }
    fi

    unzip -qo "$base/NFR-Manager-APK.zip" "NFR-Manager.apk" -d "$base/" || {
        err "[NFR] Failed to extract NFR-Manager.apk"
        return 1
    }

    export NFR_FILES_DIR="$base"
    export NFR_TEMPLATE_DIR="$base/module_template"
    log "[NFR] ✓ Prepared NativeForgeRom assets (classesNative.dex, classesSettings.dex, nativeforgerom_settings.xml, libnativeforge.so, nativeforgehelper, init.nativeforge.ext.rc, NFR-Manager.apk)"
    return 0
}

# Packages standalone Inside-ROM artifacts into $WORK_DIR/nfr_inside_rom/
export_nfr_inside_rom() {
    local out_dir="${WORK_DIR}/nfr_inside_rom"
    rm -rf "$out_dir"
    mkdir -p "$out_dir/system/framework" "$out_dir/system/lib64" \
             "$out_dir/system_ext/etc/init" "$out_dir/system_ext/xbin" \
             "$out_dir/NFR-Manager"

    cp "${WORK_DIR}/framework_patched.jar" "$out_dir/system/framework/framework.jar"
    cp "${WORK_DIR}/services_patched.jar" "$out_dir/system/framework/services.jar"
    cp "${NFR_FILES_DIR}/libnativeforge.so" "$out_dir/system/lib64/libnativeforge.so"
    cp "${NFR_FILES_DIR}/init.nativeforge.ext.rc" "$out_dir/system_ext/etc/init/init.nativeforge.ext.rc"
    cp "${NFR_FILES_DIR}/nativeforgehelper" "$out_dir/system_ext/xbin/nativeforgehelper"
    cp "${NFR_FILES_DIR}/NFR-Manager.apk" "$out_dir/NFR-Manager/NFR-Manager.apk"
    chmod 0755 "$out_dir/system_ext/xbin/nativeforgehelper"

    if [ -f "${WORK_DIR}/Settings_patched.apk" ]; then
        mkdir -p "$out_dir/system_ext/priv-app/Settings"
        cp "${WORK_DIR}/Settings_patched.apk" "$out_dir/system_ext/priv-app/Settings/Settings.apk"
    fi
    if [ -f "${WORK_DIR}/miui-services_patched.jar" ]; then
        mkdir -p "$out_dir/system_ext/framework"
        cp "${WORK_DIR}/miui-services_patched.jar" "$out_dir/system_ext/framework/miui-services.jar"
    fi
    if [ -f "${WORK_DIR}/miui-framework_patched.jar" ]; then
        mkdir -p "$out_dir/system_ext/framework"
        cp "${WORK_DIR}/miui-framework_patched.jar" "$out_dir/system_ext/framework/miui-framework.jar"
    fi
    if [ -f "${WORK_DIR}/PowerKeeper_patched.apk" ]; then
        mkdir -p "$out_dir/system/priv-app/PowerKeeper"
        cp "${WORK_DIR}/PowerKeeper_patched.apk" "$out_dir/system/priv-app/PowerKeeper/PowerKeeper.apk"
    fi
    if [ -f "${WORK_DIR}/nfr_config_out/system_ext_sepolicy.cil" ]; then
        mkdir -p "$out_dir/system_ext/etc/selinux"
        cp "${WORK_DIR}/nfr_config_out/system_ext_sepolicy.cil" "$out_dir/system_ext/etc/selinux/system_ext_sepolicy.cil"
    fi
    if [ -f "${WORK_DIR}/nfr_config_out/system_ext_file_contexts" ] || [ -f "${WORK_DIR}/nfr_config_out/system_ext_fs_config" ]; then
        mkdir -p "$out_dir/config"
        [ -f "${WORK_DIR}/nfr_config_out/system_ext_file_contexts" ] && cp "${WORK_DIR}/nfr_config_out/system_ext_file_contexts" "$out_dir/config/"
        [ -f "${WORK_DIR}/nfr_config_out/system_ext_fs_config" ] && cp "${WORK_DIR}/nfr_config_out/system_ext_fs_config" "$out_dir/config/"
    fi

    cat > "$out_dir/FINALIZE_ROM.txt" <<'EOF'
NativeForgeRom (NFR) Inside-ROM Finalization Checklist (Manual Guide Sections 5, 7, 8, 9)
=========================================================================================
1. Replace system/framework/framework.jar & services.jar (0644, 0:0).
2. Copy runtime files:
   - system/lib64/libnativeforge.so             (0644, 0:0)
   - system_ext/xbin/nativeforgehelper          (0755, 0:0)
   - system_ext/etc/init/init.nativeforge.ext.rc (0644, 0:0)
3. If Settings_patched.apk is included:
   - Replace system_ext/priv-app/Settings/Settings.apk (0644, 0:0)
   - DELETE system_ext/priv-app/Settings/oat/
4. SELinux & metadata (Section 8):
   - Replace system_ext/etc/selinux/system_ext_sepolicy.cil (0644, 0:0)
   - Replace config/system_ext_file_contexts & config/system_ext_fs_config
   - NOTE: precompiled_sepolicy (Section 8.1) requires ARM64 Android `magiskpolicy`:
     magiskpolicy --load precompiled_sepolicy \
       "allow init system_perf_init_exec file { ioctl read getattr lock map execute open watch watch_reads execute_no_trans }" \
       --save precompiled_sepolicy_patched
     (Or remove stale odm/etc/selinux/precompiled_sepolicy* so init recompiles from *.cil on boot.)
5. Remove stale ART/ODEX/VDEX/fsv_meta/prof for framework & services under:
   system/framework/{,arm,arm64,oat} and system_ext/framework/{,oat}.
EOF

    log "[NFR] ✓ Exported Inside-ROM files -> $out_dir"
}

# Packages flashable Magisk / KernelSU / SukiSU / APatch module using NFR's module_template
# plus any optional patched miui-services / miui-framework / PowerKeeper / CN FCM runtime files.
package_nfr_module() {
    local android_ver="$1"
    local api_level="$2"
    local device_name="$3"
    local rom_ver="$4"
    local features_csv="$5"
    local cn_fcm_enabled="${6:-0}"

    local stage="${WORK_DIR}/nfr_module_stage"
    rm -rf "$stage"
    cp -r "$NFR_TEMPLATE_DIR" "$stage"

    local safe_ver_code
    safe_ver_code=$(date -u '+%Y%m%d')
    cat > "$stage/module.prop" <<EOF
id=nativeforgerom_patcher
name=NativeForgeRom Patcher (A${android_ver})
version=${rom_ver}
versionCode=${safe_ver_code}
author=Ahmad Wael / Jefino9488 (built via XiaomiOS_FrameworkPatcher)
description=NFR HyperOS A${android_ver} (${device_name}) — ${features_csv}
minMagisk=20400
minApi=${api_level}
maxApi=${api_level}
requireReboot=true
EOF

    mkdir -p "$stage/system/framework" "$stage/system/lib64" "$stage/system/product/app/NFR-Manager"
    cp "${WORK_DIR}/framework_patched.jar" "$stage/system/framework/framework.jar"
    cp "${WORK_DIR}/services_patched.jar" "$stage/system/framework/services.jar"
    cp "${NFR_FILES_DIR}/libnativeforge.so" "$stage/system/lib64/libnativeforge.so"
    cp "${NFR_FILES_DIR}/NFR-Manager.apk" "$stage/system/product/app/NFR-Manager/NFR-Manager.apk"

    # Optional XiaomiOS extra patched JARs / PowerKeeper / CN FCM runtime layer
    if [ -f "${WORK_DIR}/miui-services_patched.jar" ]; then
        mkdir -p "$stage/system/system_ext/framework"
        cp "${WORK_DIR}/miui-services_patched.jar" "$stage/system/system_ext/framework/miui-services.jar"
    fi
    if [ -f "${WORK_DIR}/miui-framework_patched.jar" ]; then
        mkdir -p "$stage/system/system_ext/framework"
        cp "${WORK_DIR}/miui-framework_patched.jar" "$stage/system/system_ext/framework/miui-framework.jar"
    fi
    if [ -f "${WORK_DIR}/PowerKeeper_patched.apk" ]; then
        mkdir -p "$stage/system/priv-app/PowerKeeper"
        cp "${WORK_DIR}/PowerKeeper_patched.apk" "$stage/system/priv-app/PowerKeeper/PowerKeeper.apk"
    fi
    if [ -f "${WORK_DIR}/Settings_patched.apk" ]; then
        mkdir -p "$stage/system/system_ext/priv-app/Settings"
        cp "${WORK_DIR}/Settings_patched.apk" "$stage/system/system_ext/priv-app/Settings/Settings.apk"
    fi

    if [ "$cn_fcm_enabled" = "1" ] && [ -f "${PROJECT_ROOT}/templates/cn-fcm/cn_fcm_boot.sh" ]; then
        cp "${PROJECT_ROOT}/templates/cn-fcm/cn_fcm_boot.sh" "$stage/cn_fcm_boot.sh"
        chmod 0755 "$stage/cn_fcm_boot.sh"
        cat >> "$stage/service.sh" <<'EOF'

# China ROM Notification & FCM Push Fix (PowerKeeper GMS disarm, Doze/AppOps, Lockscreen/AOD)
if [ -f "${MODDIR:-${0%/*}}/cn_fcm_boot.sh" ]; then
    sh "${MODDIR:-${0%/*}}/cn_fcm_boot.sh" &
fi
EOF
        local fcm_assets="${WORK_DIR}/cn_fcm_assets"
        if [ -f "${fcm_assets}/.surgical_applied" ]; then
            [ -f "${fcm_assets}/common.sh" ] && sed 's/\*fcm_notification_fix(/*nativeforgerom_patcher(/g' "${fcm_assets}/common.sh" > "$stage/common.sh"
            if [ -d "${fcm_assets}/webroot" ]; then
                cp -r "${fcm_assets}/webroot" "$stage/webroot"
                for wfile in "$stage/webroot/app.js" "$stage/webroot/cgi-bin/exec"; do
                    [ -f "$wfile" ] && sed -i \
                        -e 's|/data/adb/modules/fcm_notification_fix|/data/adb/modules/nativeforgerom_patcher|g' \
                        -e 's|/data/adb/modules_update/fcm_notification_fix|/data/adb/modules_update/nativeforgerom_patcher|g' \
                        "$wfile"
                done
                chmod 0755 "$stage/webroot/cgi-bin/exec" 2>/dev/null || true
            fi
        fi
    fi

    # Add PowerKeeper partition auto-match + miui-services/framework dalvik cleanup to NFR customize.sh
    cat >> "$stage/customize.sh" <<'EOF'

if [ -f "$MODPATH/system/priv-app/PowerKeeper/PowerKeeper.apk" ]; then
  for _cand in \
    /system/priv-app/PowerKeeper/PowerKeeper.apk \
    /system/app/PowerKeeper/PowerKeeper.apk \
    /system_ext/priv-app/PowerKeeper/PowerKeeper.apk \
    /system_ext/app/PowerKeeper/PowerKeeper.apk \
    /product/priv-app/PowerKeeper/PowerKeeper.apk \
    /product/app/PowerKeeper/PowerKeeper.apk; do
    if [ -f "$_cand" ]; then
      _dst="$MODPATH/system${_cand#/system}"
      if [ "$_dst" != "$MODPATH/system/priv-app/PowerKeeper/PowerKeeper.apk" ]; then
        mkdir -p "$(dirname "$_dst")"
        mv -f "$MODPATH/system/priv-app/PowerKeeper/PowerKeeper.apk" "$_dst"
        rmdir "$MODPATH/system/priv-app/PowerKeeper" 2>/dev/null || true
      fi
      ui_print "- Matched PowerKeeper mount path: $_cand"
      break
    fi
  done
fi
EOF

    find "$stage" -type d -exec chmod 0755 {} +
    find "$stage" -type f -exec chmod 0644 {} +
    chmod 0755 \
        "$stage/META-INF/com/google/android/update-binary" \
        "$stage/customize.sh" \
        "$stage/post-fs-data.sh" \
        "$stage/service.sh" \
        "$stage/properties.sh" \
        "$stage/uninstall.sh" \
        "$stage/bin/nativeforgehelper" 2>/dev/null || true
    [ -f "$stage/cn_fcm_boot.sh" ] && chmod 0755 "$stage/cn_fcm_boot.sh"
    [ -f "$stage/webroot/cgi-bin/exec" ] && chmod 0755 "$stage/webroot/cgi-bin/exec"

    local safe_dev safe_ver zip_path
    safe_dev=$(printf "%s" "$device_name" | sed 's/[^a-zA-Z0-9._-]/_/g')
    safe_ver=$(printf "%s" "$rom_ver" | sed 's/[^a-zA-Z0-9._-]/-/g')
    zip_path="${WORK_DIR}/NativeForgeRom-A${android_ver}-${safe_dev}-${safe_ver}.zip"
    rm -f "$zip_path"

    (cd "$stage" && zip -q -r -X "$zip_path" .) || {
        err "[NFR] Failed to pack module ZIP: $zip_path"
        return 1
    }
    zip -T "$zip_path" >/dev/null || {
        err "[NFR] ZIP integrity check failed: $zip_path"
        return 1
    }
    rm -rf "$stage"
    log "[NFR] ✓ Created flashable module: $(basename "$zip_path")"
    echo "$zip_path"
}
