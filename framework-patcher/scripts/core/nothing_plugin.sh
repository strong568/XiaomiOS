#!/usr/bin/env bash
# scripts/core/nothing_plugin.sh
# NothingPlugin FreeStyle 1.0 integration for HyperOS 3 / 3.1 / 4 (Android 15+ / API 35+)
# Author of APK mod: Nothing (t.me/nothingproject_updates)
#   - OS3: MIUISystemUIPlugin.apk v17.1.5.4.0 (versionCode 171050400, minSdk 34, targetSdk 35)
#   - OS4: MIUISystemUIPlugin.apk v18.3.2.57.0 (versionCode 183025700, minSdk 34, targetSdk 36)

NOTHING_PLUGIN_GDRIVE_ID="${NOTHING_PLUGIN_GDRIVE_ID:-11onoC6rv7VzbeQbnI6LPCjNV44x5fWAy}"
NOTHING_PLUGIN_DEFAULT_URL="https://drive.usercontent.google.com/download?id=${NOTHING_PLUGIN_GDRIVE_ID}&export=download&confirm=t"
NOTHING_PLUGIN_FALLBACK_URL="${NOTHING_PLUGIN_FALLBACK_URL:-https://github.com/strong568/XiaomiOS_FrameworkPatcher/releases/download/materials/NothingPlugin_FreeStyle_1.0.zip}"
NOTHING_PLUGIN_ZIP_SHA256="8ec2d0dfb21b7e791ef4ef2e74c28260075495efb1fbd63b86437bd7efb61f96"
NOTHING_PLUGIN_OS3_SHA256="42a2bcfab29ae0a15fce9f22dcea425c8833730dc6805c671a6fd1784ecfdd5d"
NOTHING_PLUGIN_OS4_SHA256="afac89480ddd75d0c823fe094c85f38e94d7e64363c5245321ae563aac1f89a3"

detect_nothing_plugin_os() {
    local version_name="${1:-}"
    local upper
    upper=$(printf "%s" "$version_name" | tr '[:lower:]' '[:upper:]')
    case "$upper" in
        *OS4*) echo "OS4" ;;
        *OS3*) echo "OS3" ;;
        *) echo "" ;;
    esac
}

_np_sha256() {
    local f="$1"
    if command -v sha256sum >/dev/null 2>&1; then
        sha256sum "$f" | awk '{print $1}'
    elif command -v shasum >/dev/null 2>&1; then
        shasum -a 256 "$f" | awk '{print $1}'
    else
        python3 -c 'import hashlib,sys; print(hashlib.sha256(open(sys.argv[1],"rb").read()).hexdigest())' "$f"
    fi
}

_np_download() {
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

# Usage: install_nothing_plugin_freestyle <version_name> <api_level> <out_apk> [zip_path_or_url]
# Exit codes: 0=installed, 2=unsupported OS/SDK (caller may skip or fail), 1=error
install_nothing_plugin_freestyle() {
    local version_name="${1:-}"
    local api_level="${2:-0}"
    local out_apk="${3:-}"
    local src_override="${4:-${NOTHING_PLUGIN_ZIP:-}}"
    local tools_dir="${TOOLS_DIR:-${PWD}/tools}"
    local use_default_pins=0

    case "$api_level" in
        ''|*[!0-9]*)
            err "[NothingPlugin] Invalid API level: $api_level"
            return 1
            ;;
    esac

    if [ "$api_level" -lt 35 ]; then
        warn "[NothingPlugin] Requires Android 15+ (API >= 35), got API ${api_level}. Skipping."
        return 2
    fi

    local os_tag
    os_tag=$(detect_nothing_plugin_os "$version_name")
    if [ -z "$os_tag" ]; then
        warn "[NothingPlugin] Only HyperOS 3 / 3.1 / 4 (*OS3* / *OS4*) are supported, got '${version_name}'. Skipping."
        return 2
    fi

    local zip_path=""
    if [ -n "$src_override" ]; then
        case "$src_override" in
            http://*|https://*)
                zip_path="${WORK_DIR:-/tmp}/NothingPlugin_FreeStyle_download.zip"
                log "[NothingPlugin] Downloading from custom URL..."
                _np_download "$src_override" "$zip_path" || {
                    err "[NothingPlugin] Download failed: $src_override"
                    return 1
                }
                [ "$src_override" = "$NOTHING_PLUGIN_DEFAULT_URL" ] && use_default_pins=1
                ;;
            *)
                if [ ! -f "$src_override" ]; then
                    err "[NothingPlugin] Local zip not found: $src_override"
                    return 1
                fi
                zip_path="$src_override"
                local local_sha
                local_sha=$(_np_sha256 "$zip_path")
                [ "$local_sha" = "$NOTHING_PLUGIN_ZIP_SHA256" ] && use_default_pins=1
                ;;
        esac
    else
        local cached_zip="${tools_dir}/NothingPlugin_FreeStyle_1.0.zip"
        if [ -f "$cached_zip" ] && [ "$(_np_sha256 "$cached_zip")" = "$NOTHING_PLUGIN_ZIP_SHA256" ]; then
            zip_path="$cached_zip"
            use_default_pins=1
            log "[NothingPlugin] Using cached verified zip: $cached_zip"
        else
            local dl_url="${NOTHING_PLUGIN_URL:-$NOTHING_PLUGIN_DEFAULT_URL}"
            local got_sha=""
            local primary_ok=0
            mkdir -p "$tools_dir"

            log "[NothingPlugin] Downloading NothingPlugin FreeStyle 1.0..."
            if _np_download "$dl_url" "$cached_zip"; then
                got_sha=$(_np_sha256 "$cached_zip")
                if [ "$dl_url" = "$NOTHING_PLUGIN_DEFAULT_URL" ] && [ "$got_sha" != "$NOTHING_PLUGIN_ZIP_SHA256" ]; then
                    warn "[NothingPlugin] SHA-256 mismatch on primary download (expected ${NOTHING_PLUGIN_ZIP_SHA256}, got ${got_sha})"
                    rm -f "$cached_zip"
                else
                    primary_ok=1
                fi
            else
                warn "[NothingPlugin] Failed to download from primary URL: $dl_url"
            fi

            if [ "$primary_ok" -eq 0 ] && [ -n "$NOTHING_PLUGIN_FALLBACK_URL" ] && [ "$NOTHING_PLUGIN_FALLBACK_URL" != "$dl_url" ]; then
                log "[NothingPlugin] Trying fallback mirror (release materials)..."
                if _np_download "$NOTHING_PLUGIN_FALLBACK_URL" "$cached_zip"; then
                    got_sha=$(_np_sha256 "$cached_zip")
                    if [ "$got_sha" != "$NOTHING_PLUGIN_ZIP_SHA256" ]; then
                        rm -f "$cached_zip"
                        err "[NothingPlugin] SHA-256 mismatch on fallback mirror (expected ${NOTHING_PLUGIN_ZIP_SHA256}, got ${got_sha})"
                        return 1
                    fi
                    log "[NothingPlugin] ✓ Verified zip from fallback mirror (${got_sha:0:12}...)"
                    primary_ok=1
                else
                    warn "[NothingPlugin] Failed to download from fallback mirror: $NOTHING_PLUGIN_FALLBACK_URL"
                fi
            fi

            if [ "$primary_ok" -eq 0 ]; then
                err "[NothingPlugin] Failed to download NothingPlugin FreeStyle 1.0 from primary or fallback mirror"
                return 1
            fi
            [ "$got_sha" = "$NOTHING_PLUGIN_ZIP_SHA256" ] && use_default_pins=1
            zip_path="$cached_zip"
        fi
    fi

    local entry="files/${os_tag}/MIUISystemUIPlugin.apk"
    mkdir -p "$(dirname "$out_apk")"
    if ! unzip -p "$zip_path" "$entry" > "$out_apk" 2>/dev/null || [ ! -s "$out_apk" ]; then
        rm -f "$out_apk"
        err "[NothingPlugin] Entry '${entry}' missing or empty in $zip_path"
        return 1
    fi

    if [ "$use_default_pins" -eq 1 ]; then
        local expected_apk_sha="$NOTHING_PLUGIN_OS3_SHA256"
        [ "$os_tag" = "OS4" ] && expected_apk_sha="$NOTHING_PLUGIN_OS4_SHA256"
        local actual_apk_sha
        actual_apk_sha=$(_np_sha256 "$out_apk")
        if [ "$actual_apk_sha" != "$expected_apk_sha" ]; then
            rm -f "$out_apk"
            err "[NothingPlugin] ${os_tag} APK SHA-256 mismatch (expected ${expected_apk_sha}, got ${actual_apk_sha})"
            return 1
        fi
    fi

    if ! unzip -l "$out_apk" AndroidManifest.xml >/dev/null 2>&1; then
        rm -f "$out_apk"
        err "[NothingPlugin] Extracted ${entry} is not a valid APK"
        return 1
    fi

    local ver_label="17.1.5.4.0"
    [ "$os_tag" = "OS4" ] && ver_label="18.3.2.57.0"
    log "[NothingPlugin] ✓ Prepared NothingPlugin FreeStyle 1.0 (${os_tag} / v${ver_label}) -> $(basename "$out_apk")"
    log "[NothingPlugin]   Tip: Enable Advanced Texture (Glass Effect) for best look; hold Edit button for mod menu."
    return 0
}
