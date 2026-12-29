#!/usr/bin/env bash
# scripts/core/lunaris_dolby.sh
# LunarisDolby (ProjectZK) integration for MIUI / HyperOS Android 13+ (API 33+)
#   - package: org.lunaris.dolby (versionCode 36, versionName ProjectZK)
#   - minSdk 33 / targetSdk 36 / compileSdk 36, no sharedUserId
#   - Requires existing vendor Dolby HAL (UUID: 9d4921da-8225-4f29-aefa-39537a04bcaa)

LUNARIS_DOLBY_GDRIVE_ID="${LUNARIS_DOLBY_GDRIVE_ID:-1UPYGlYTGKD4_vKm9tTYJ6N2w96kIT0MZ}"
LUNARIS_DOLBY_ZIP_NAME="${LUNARIS_DOLBY_ZIP_NAME:-LunarisDolby_ProjectZK.zip}"
LUNARIS_DOLBY_DEFAULT_URL="https://drive.usercontent.google.com/download?id=${LUNARIS_DOLBY_GDRIVE_ID}&export=download&confirm=t"
LUNARIS_DOLBY_FALLBACK_URL="${LUNARIS_DOLBY_FALLBACK_URL:-https://github.com/strong568/XiaomiOS_FrameworkPatcher/releases/download/materials/${LUNARIS_DOLBY_ZIP_NAME}}"
LUNARIS_DOLBY_ZIP_SHA256="069a52fca8e8620b40d2b8eb99bc2eff682e0dbf53f440362bfca09184b88ac3"
LUNARIS_DOLBY_FALLBACK_SHA256="${LUNARIS_DOLBY_FALLBACK_SHA256:-8d43f2ed4d4b92627adb7a5db21c4faedc1a7bc405f5073758e7412b659e048a}"
LUNARIS_DOLBY_APK_SHA256="4c5e648ef6c4ca6db742a1a7dd8d9854865d37506b2bf4441113d50d2d26d60c"
LUNARIS_DOLBY_PRIVAPP_XML_SHA256="2698f7936d1bf06d67d5436e53a7be535d560f90689618075872fe2367c1b9c3"
LUNARIS_DOLBY_HIDDENAPI_XML_SHA256="f30b0d1a9c94abf24cd61edeeb18a3dab65cf4b46336dcbe1074dc0028e6bdf9"

_ld_sha256() {
    local f="$1"
    if command -v sha256sum >/dev/null 2>&1; then
        sha256sum "$f" | awk '{print $1}'
    elif command -v shasum >/dev/null 2>&1; then
        shasum -a 256 "$f" | awk '{print $1}'
    else
        python3 -c 'import hashlib,sys; print(hashlib.sha256(open(sys.argv[1],"rb").read()).hexdigest())' "$f"
    fi
}

_ld_download() {
    local url="$1"
    local out="$2"
    mkdir -p "$(dirname "$out")"
    local tmp="${out}.part"
    rm -f "$tmp"
    if printf "%s" "$url" | grep -q "drive.google.com" && command -v gdown >/dev/null 2>&1; then
        local fid
        fid=$(printf "%s" "$url" | sed -n 's|.*/d/\([^/?]*\).*|\1|p')
        if [ -n "$fid" ]; then
            gdown -O "$tmp" "$fid"
        else
            gdown -O "$tmp" "$url"
        fi
    else
        curl -fsSL -L -o "$tmp" "$url"
    fi
    if [ ! -s "$tmp" ]; then
        rm -f "$tmp"
        return 1
    fi
    mv -f "$tmp" "$out"
}

_ld_extract_entry() {
    local zip_path="$1"
    local entry="$2"
    local out="$3"
    local expected_sha="$4"
    local verify_pin="$5"

    local src_entry="$entry"
    if ! unzip -l "$zip_path" "$entry" >/dev/null 2>&1; then
        if unzip -l "$zip_path" "system/${entry}" >/dev/null 2>&1; then
            src_entry="system/${entry}"
        fi
    fi

    mkdir -p "$(dirname "$out")"
    if ! unzip -p "$zip_path" "$src_entry" > "$out" 2>/dev/null || [ ! -s "$out" ]; then
        rm -f "$out"
        err "[LunarisDolby] Entry '${entry}' (or 'system/${entry}') missing or empty in $zip_path"
        return 1
    fi
    if [ "$verify_pin" -eq 1 ] && [ -n "$expected_sha" ]; then
        local actual_sha
        actual_sha=$(_ld_sha256 "$out")
        if [ "$actual_sha" != "$expected_sha" ]; then
            rm -f "$out"
            err "[LunarisDolby] SHA-256 mismatch for ${src_entry} (expected ${expected_sha}, got ${actual_sha})"
            return 1
        fi
    fi
    return 0
}

# Usage: install_lunaris_dolby <api_level> <out_dir> [zip_path_or_url]
# Populates <out_dir>/product/{priv-app/LunarisDolby/LunarisDolby.apk,etc/permissions/privapp-permissions-dolby.xml,etc/sysconfig/hiddenapi-whitelist-dolby.xml}
# Exit codes: 0=installed, 2=unsupported SDK (<33), 1=error
install_lunaris_dolby() {
    local api_level="${1:-0}"
    local out_dir="${2:-}"
    local src_override="${3:-${LUNARIS_DOLBY_ZIP:-}}"
    local tools_dir="${TOOLS_DIR:-${PWD}/tools}"
    local use_default_pins=0

    case "$api_level" in
        ''|*[!0-9]*)
            err "[LunarisDolby] Invalid API level: $api_level"
            return 1
            ;;
    esac

    if [ "$api_level" -lt 33 ]; then
        warn "[LunarisDolby] Requires Android 13+ (API >= 33), got API ${api_level}. Skipping."
        return 2
    fi

    if [ -z "$out_dir" ]; then
        err "[LunarisDolby] Output directory is required"
        return 1
    fi

    local zip_path=""
    if [ -n "$src_override" ]; then
        case "$src_override" in
            http://*|https://*|file://*)
                zip_path="${WORK_DIR:-/tmp}/${LUNARIS_DOLBY_ZIP_NAME%.zip}_download.zip"
                log "[LunarisDolby] Downloading from custom URL..."
                _ld_download "$src_override" "$zip_path" || {
                    err "[LunarisDolby] Download failed: $src_override"
                    return 1
                }
                [ "$src_override" = "$LUNARIS_DOLBY_DEFAULT_URL" ] && use_default_pins=1
                ;;
            *)
                if [ ! -f "$src_override" ]; then
                    err "[LunarisDolby] Local zip not found: $src_override"
                    return 1
                fi
                zip_path="$src_override"
                local local_sha
                local_sha=$(_ld_sha256 "$zip_path")
                if [ "$local_sha" = "$LUNARIS_DOLBY_ZIP_SHA256" ] || [ "$local_sha" = "$LUNARIS_DOLBY_FALLBACK_SHA256" ]; then
                    use_default_pins=1
                fi
                ;;
        esac
    else
        local cached_zip="${tools_dir}/${LUNARIS_DOLBY_ZIP_NAME}"
        local cached_sha=""
        [ -f "$cached_zip" ] && cached_sha=$(_ld_sha256 "$cached_zip")
        if [ -f "$cached_zip" ] && { [ "$cached_sha" = "$LUNARIS_DOLBY_ZIP_SHA256" ] || [ "$cached_sha" = "$LUNARIS_DOLBY_FALLBACK_SHA256" ]; }; then
            zip_path="$cached_zip"
            use_default_pins=1
            log "[LunarisDolby] Using cached verified zip: $cached_zip"
        else
            local dl_url="${LUNARIS_DOLBY_URL:-$LUNARIS_DOLBY_DEFAULT_URL}"
            local got_sha=""
            local primary_ok=0
            mkdir -p "$tools_dir"

            log "[LunarisDolby] Downloading LunarisDolby (ProjectZK)..."
            if _ld_download "$dl_url" "$cached_zip"; then
                got_sha=$(_ld_sha256 "$cached_zip")
                if [ "$dl_url" = "$LUNARIS_DOLBY_DEFAULT_URL" ] && [ "$got_sha" != "$LUNARIS_DOLBY_ZIP_SHA256" ]; then
                    warn "[LunarisDolby] SHA-256 mismatch on primary download (expected ${LUNARIS_DOLBY_ZIP_SHA256}, got ${got_sha})"
                    rm -f "$cached_zip"
                else
                    primary_ok=1
                fi
            else
                warn "[LunarisDolby] Failed to download from primary URL: $dl_url"
            fi

            if [ "$primary_ok" -eq 0 ] && [ -n "$LUNARIS_DOLBY_FALLBACK_URL" ] && [ "$LUNARIS_DOLBY_FALLBACK_URL" != "$dl_url" ]; then
                log "[LunarisDolby] Trying fallback mirror (release materials)..."
                if _ld_download "$LUNARIS_DOLBY_FALLBACK_URL" "$cached_zip"; then
                    got_sha=$(_ld_sha256 "$cached_zip")
                    if [ "$got_sha" != "$LUNARIS_DOLBY_FALLBACK_SHA256" ]; then
                        rm -f "$cached_zip"
                        err "[LunarisDolby] SHA-256 mismatch on fallback mirror (expected ${LUNARIS_DOLBY_FALLBACK_SHA256}, got ${got_sha})"
                        return 1
                    fi
                    log "[LunarisDolby] ✓ Verified module zip from fallback mirror (${got_sha:0:12}...)"
                    primary_ok=1
                else
                    warn "[LunarisDolby] Failed to download from fallback mirror: $LUNARIS_DOLBY_FALLBACK_URL"
                fi
            fi

            if [ "$primary_ok" -eq 0 ]; then
                err "[LunarisDolby] Failed to download LunarisDolby (ProjectZK) from primary or fallback mirror"
                return 1
            fi
            if [ "$got_sha" = "$LUNARIS_DOLBY_ZIP_SHA256" ] || [ "$got_sha" = "$LUNARIS_DOLBY_FALLBACK_SHA256" ]; then
                use_default_pins=1
            fi
            zip_path="$cached_zip"
        fi
    fi

    rm -rf "$out_dir"
    local apk_rel="product/priv-app/LunarisDolby/LunarisDolby.apk"
    local privapp_rel="product/etc/permissions/privapp-permissions-dolby.xml"
    local hiddenapi_rel="product/etc/sysconfig/hiddenapi-whitelist-dolby.xml"

    _ld_extract_entry "$zip_path" "$apk_rel"       "${out_dir}/${apk_rel}"       "$LUNARIS_DOLBY_APK_SHA256"           "$use_default_pins" || return 1
    _ld_extract_entry "$zip_path" "$privapp_rel"   "${out_dir}/${privapp_rel}"   "$LUNARIS_DOLBY_PRIVAPP_XML_SHA256"   "$use_default_pins" || return 1
    _ld_extract_entry "$zip_path" "$hiddenapi_rel" "${out_dir}/${hiddenapi_rel}" "$LUNARIS_DOLBY_HIDDENAPI_XML_SHA256" "$use_default_pins" || return 1

    if ! unzip -l "${out_dir}/${apk_rel}" AndroidManifest.xml >/dev/null 2>&1; then
        rm -rf "$out_dir"
        err "[LunarisDolby] Extracted ${apk_rel} is not a valid APK"
        return 1
    fi

    log "[LunarisDolby] ✓ Prepared LunarisDolby (ProjectZK, API >= 33) -> product/priv-app/LunarisDolby/"
    log "[LunarisDolby]   Note: Requires existing vendor Dolby HAL (UUID: 9d4921da-8225-4f29-aefa-39537a04bcaa)."
    return 0
}
