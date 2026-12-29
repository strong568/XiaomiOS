#!/usr/bin/env bash
# scripts/core/kaorios_2062.sh
# KaoriosToolbox 2.0.6.2 (stable) asset fetcher & payload staging.
# Uses official hzzmonetvn/Kaorios-Toolbox v2.0.6.2 release artifacts with pinned SHA-256 checksums.
# Reference:
#   - https://github.com/lth1503ahihi/PenguinOS/tree/hyperos4-test/bin/package/KouseiPatcher
#   - https://github.com/hzzmonetvn/Kaorios-Toolbox/releases/tag/v2.0.6.2
#
# Note: libkaoripif-arm64-v8a.so and libkaoripif-armeabi-v7a.so from PenguinOS KouseiPatcher
# are byte-for-byte identical to the pinned v2.0.6.2 release binaries below.

KAORIOS_2062_RELEASE_BASE="${KAORIOS_2062_RELEASE_BASE:-https://github.com/hzzmonetvn/Kaorios-Toolbox/releases/download/v2.0.6.2}"
KAORIOS_2062_FALLBACK_BASE="${KAORIOS_2062_FALLBACK_BASE:-https://github.com/strong568/XiaomiOS_FrameworkPatcher/releases/download/materials}"

KAORIOS_2062_DEX_NAME="classes.dex"
KAORIOS_2062_DEX_URL="${KAORIOS_2062_DEX_URL:-${KAORIOS_2062_RELEASE_BASE}/${KAORIOS_2062_DEX_NAME}}"
KAORIOS_2062_DEX_FALLBACK_URL="${KAORIOS_2062_DEX_FALLBACK_URL:-${KAORIOS_2062_FALLBACK_BASE}/${KAORIOS_2062_DEX_NAME}}"
KAORIOS_2062_DEX_SHA256="7fa7835bbc3c4bc4decc54f179ee21a471c6ef4aa4ce5c1de50686cc4448fffa"

KAORIOS_2062_APK_NAME="kaoriostoolbox-release.1.apk"
KAORIOS_2062_APK_FALLBACK_NAME="${KAORIOS_2062_APK_FALLBACK_NAME:-kaoriostoolbox-v2.0.6.2-release.apk}"
KAORIOS_2062_APK_URL="${KAORIOS_2062_APK_URL:-${KAORIOS_2062_RELEASE_BASE}/${KAORIOS_2062_APK_NAME}}"
KAORIOS_2062_APK_FALLBACK_URL="${KAORIOS_2062_APK_FALLBACK_URL:-${KAORIOS_2062_FALLBACK_BASE}/${KAORIOS_2062_APK_FALLBACK_NAME}}"
KAORIOS_2062_APK_SHA256="cb4515ccf36d534da2f28f2e37243c2e26a501c02f36d57a7d2d2a0ad914dd66"

KAORIOS_2062_LIB64_NAME="libkaoripif-arm64-v8a.so"
KAORIOS_2062_LIB64_URL="${KAORIOS_2062_LIB64_URL:-${KAORIOS_2062_RELEASE_BASE}/${KAORIOS_2062_LIB64_NAME}}"
KAORIOS_2062_LIB64_FALLBACK_URL="${KAORIOS_2062_LIB64_FALLBACK_URL:-${KAORIOS_2062_FALLBACK_BASE}/${KAORIOS_2062_LIB64_NAME}}"
KAORIOS_2062_LIB64_SHA256="01545baca35c0b2f95a78d7a27d4a1f632b97a66114e6ba1cc87474c687c0d84"

KAORIOS_2062_LIB32_NAME="libkaoripif-armeabi-v7a.so"
KAORIOS_2062_LIB32_URL="${KAORIOS_2062_LIB32_URL:-${KAORIOS_2062_RELEASE_BASE}/${KAORIOS_2062_LIB32_NAME}}"
KAORIOS_2062_LIB32_FALLBACK_URL="${KAORIOS_2062_LIB32_FALLBACK_URL:-${KAORIOS_2062_FALLBACK_BASE}/${KAORIOS_2062_LIB32_NAME}}"
KAORIOS_2062_LIB32_SHA256="153ebe54d3b0ec3e4835521c5c172ec0c4f7ea10c6cb36eecdda6065ea9b7edc"

_k2062_sha256() {
    local f="$1"
    if command -v sha256sum >/dev/null 2>&1; then
        sha256sum "$f" | awk '{print $1}'
    elif command -v shasum >/dev/null 2>&1; then
        shasum -a 256 "$f" | awk '{print $1}'
    else
        python3 -c 'import hashlib,sys; print(hashlib.sha256(open(sys.argv[1],"rb").read()).hexdigest())' "$f"
    fi
}

_k2062_download_one() {
    local label="$1"
    local url="$2"
    local expected_sha="$3"
    local dest="$4"
    local tmp="${dest}.part"

    rm -f "$tmp"
    if ! curl -fsSL -L -o "$tmp" "$url"; then
        rm -f "$tmp"
        warn "Failed to download ${label} from $url"
        return 1
    fi
    if [ -n "$expected_sha" ]; then
        local got_sha
        got_sha=$(_k2062_sha256 "$tmp")
        if [ "$got_sha" != "$expected_sha" ]; then
            rm -f "$tmp"
            warn "SHA-256 mismatch for ${label} from $url (expected ${expected_sha}, got ${got_sha})"
            return 1
        fi
    fi
    mv -f "$tmp" "$dest"
    return 0
}

_k2062_fetch_verified() {
    local label="$1"
    local url="$2"
    local fallback_url="$3"
    local expected_sha="$4"
    local dest="$5"
    local override_path="${6:-}"

    mkdir -p "$(dirname "$dest")"

    if [ -n "$override_path" ] && [ -f "$override_path" ]; then
        cp -f "$override_path" "$dest"
        log "✓ Using local ${label}: $override_path"
        return 0
    fi

    if [ -f "$dest" ] && [ -s "$dest" ]; then
        if [ -z "$expected_sha" ] || [ "$(_k2062_sha256 "$dest")" = "$expected_sha" ]; then
            log "✓ Using cached ${label}: $dest"
            return 0
        fi
        warn "Cached ${label} SHA-256 mismatch; re-downloading..."
        rm -f "$dest"
    fi

    log "Downloading KaoriosToolbox 2.0.6.2 ${label}..."
    if _k2062_download_one "$label" "$url" "$expected_sha" "$dest"; then
        log "✓ Verified ${label} (${expected_sha:0:12}...)"
        return 0
    fi

    if [ -n "$fallback_url" ] && [ "$fallback_url" != "$url" ]; then
        log "Trying fallback mirror for ${label} (release materials)..."
        if _k2062_download_one "$label" "$fallback_url" "$expected_sha" "$dest"; then
            log "✓ Verified ${label} from fallback mirror (${expected_sha:0:12}...)"
            return 0
        fi
    fi

    err "Failed to obtain verified ${label} from primary or fallback mirror"
    return 1
}

# Downloads/verifies KaoriosToolbox 2.0.6.2 assets, stages them under WORK_DIR/kaorios_2062_payload,
# and disassembles classes.dex into WORK_DIR/kaorios_2062_payload_smali.
# Optional env:
#   KAORIOS_APK_VARIANT=none  (skip APK bundling)
#   KAORIOS_2062_DEX_PATH / KAORIOS_2062_APK_PATH / KAORIOS_2062_LIB64_PATH / KAORIOS_2062_LIB32_PATH
prepare_kaorios_2062_assets() {
    local tools_dir="${TOOLS_DIR:-${PROJECT_ROOT}/tools}"
    local cache_dir="${tools_dir}/kaorios-2.0.6.2"
    local payload_dir="${WORK_DIR}/kaorios_2062_payload"
    local smali_dir="${WORK_DIR}/kaorios_2062_payload_smali"

    mkdir -p "$cache_dir" "$payload_dir/system/lib64" "$payload_dir/system/lib"
    rm -rf "$smali_dir"

    local local_dir="${PROJECT_ROOT}/kaorios_toolbox_2062"
    local dex_override="${KAORIOS_2062_DEX_PATH:-}"
    local apk_override="${KAORIOS_2062_APK_PATH:-}"
    local lib64_override="${KAORIOS_2062_LIB64_PATH:-}"
    local lib32_override="${KAORIOS_2062_LIB32_PATH:-}"

    [ -z "$apk_override" ] && [ -f "$local_dir/KaoriosToolbox.apk" ] && apk_override="$local_dir/KaoriosToolbox.apk"
    [ -z "$lib64_override" ] && [ -f "$local_dir/libkaoripif-arm64-v8a.so" ] && lib64_override="$local_dir/libkaoripif-arm64-v8a.so"
    [ -z "$lib32_override" ] && [ -f "$local_dir/libkaoripif-armeabi-v7a.so" ] && lib32_override="$local_dir/libkaoripif-armeabi-v7a.so"

    _k2062_fetch_verified "libkaoripif-arm64-v8a.so" "$KAORIOS_2062_LIB64_URL" "$KAORIOS_2062_LIB64_FALLBACK_URL" "$KAORIOS_2062_LIB64_SHA256" \
        "$cache_dir/libkaoripif-arm64-v8a.so" "$lib64_override" || return 1
    _k2062_fetch_verified "libkaoripif-armeabi-v7a.so" "$KAORIOS_2062_LIB32_URL" "$KAORIOS_2062_LIB32_FALLBACK_URL" "$KAORIOS_2062_LIB32_SHA256" \
        "$cache_dir/libkaoripif-armeabi-v7a.so" "$lib32_override" || return 1

    cp -f "$cache_dir/libkaoripif-arm64-v8a.so" "$payload_dir/system/lib64/libkaoripif.so"
    cp -f "$cache_dir/libkaoripif-armeabi-v7a.so" "$payload_dir/system/lib/libkaoripif.so"

    if [ "${KAORIOS_APK_VARIANT:-standard}" != "none" ]; then
        _k2062_fetch_verified "KaoriosToolbox.apk" "$KAORIOS_2062_APK_URL" "$KAORIOS_2062_APK_FALLBACK_URL" "$KAORIOS_2062_APK_SHA256" \
            "$cache_dir/KaoriosToolbox.apk" "$apk_override" || return 1
        cp -f "$cache_dir/KaoriosToolbox.apk" "$payload_dir/KaoriosToolbox.apk"
    else
        log "KaoriosToolbox 2.0.6.2 APK bundling disabled (--kaorios-apk-variant none)"
    fi

    if [ -z "$dex_override" ] && [ -f "$local_dir/smali/android/security/kaorios/KaoriosHook.smali" ]; then
        log "✓ Using vendored KaoriosToolbox 2.0.6.2 smali payload: $local_dir/smali"
        export KAORIOS_2062_SMALI_DIR="$local_dir/smali"
        export KAORIOS_2062_PAYLOAD_DIR="$payload_dir"
        echo "2.0.6.2" > "$payload_dir/version.txt"
        return 0
    fi

    [ -z "$dex_override" ] && [ -f "$local_dir/classes.dex" ] && dex_override="$local_dir/classes.dex"
    _k2062_fetch_verified "classes.dex" "$KAORIOS_2062_DEX_URL" "$KAORIOS_2062_DEX_FALLBACK_URL" "$KAORIOS_2062_DEX_SHA256" \
        "$cache_dir/classes.dex" "$dex_override" || return 1

    # Wrap classes.dex into a temporary JAR and disassemble via apktool
    local dex_jar="${WORK_DIR}/.kaorios_2062_classes.jar"
    python3 - "$cache_dir/classes.dex" "$dex_jar" <<'PY'
import sys, zipfile
with zipfile.ZipFile(sys.argv[2], "w", compression=zipfile.ZIP_STORED) as zf:
    zf.write(sys.argv[1], "classes.dex")
PY

    log "Disassembling KaoriosToolbox 2.0.6.2 classes.dex payload..."
    java -jar "${tools_dir}/apktool.jar" d -q -f "$dex_jar" -o "$smali_dir" || {
        rm -f "$dex_jar"
        err "Failed to disassemble KaoriosToolbox 2.0.6.2 classes.dex"
        return 1
    }
    rm -f "$dex_jar"
    echo "2.0.6.2" > "$payload_dir/version.txt"

    export KAORIOS_2062_SMALI_DIR="$smali_dir"
    export KAORIOS_2062_PAYLOAD_DIR="$payload_dir"
    log "✓ KaoriosToolbox 2.0.6.2 assets staged and disassembled"
    return 0
}
