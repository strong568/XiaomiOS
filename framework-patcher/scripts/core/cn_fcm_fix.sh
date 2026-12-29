#!/usr/bin/env bash
# scripts/core/cn_fcm_fix.sh
# Integrates biplobsd/fcm_notification_fix (v1.5, MIT License) for China MIUI/HyperOS ROMs.
# Reference:
#   - https://github.com/biplobsd/fcm_notification_fix/
#   - https://github.com/biplobsd/fcm_notification_fix/releases/download/v1.5/HyperOS_FCM_OnTheFly_Fix-v1.5.zip

FCM_FIX_REPO="${FCM_FIX_REPO:-https://github.com/biplobsd/fcm_notification_fix.git}"
FCM_FIX_TAG="${FCM_FIX_TAG:-v1.5}"
FCM_FIX_DEFAULT_ZIP_URL="https://github.com/biplobsd/fcm_notification_fix/releases/download/v1.5/HyperOS_FCM_OnTheFly_Fix-v1.5.zip"
FCM_FIX_ZIP_URL="${FCM_FIX_ZIP_URL:-${FCM_FIX_DEFAULT_ZIP_URL}}"
FCM_FIX_ZIP_FALLBACK_URL="${FCM_FIX_ZIP_FALLBACK_URL:-https://github.com/strong568/XiaomiOS_FrameworkPatcher/releases/download/materials/HyperOS_FCM_OnTheFly_Fix-v1.5.zip}"
FCM_FIX_ZIP_SHA256="${FCM_FIX_ZIP_SHA256:-bca7785926102109584a3bc1e6161ed99456b0700b90824f878d90c485037b19}"
FCM_DEXLIB2_VER="3.0.9"
FCM_GUAVA_VER="33.4.0-jre"

_fcm_sha256() {
    local f="$1"
    if command -v sha256sum >/dev/null 2>&1; then
        sha256sum "$f" | awk '{print $1}'
    elif command -v shasum >/dev/null 2>&1; then
        shasum -a 256 "$f" | awk '{print $1}'
    else
        python3 -c 'import hashlib,sys; print(hashlib.sha256(open(sys.argv[1],"rb").read()).hexdigest())' "$f"
    fi
}

# Download official HyperOS_FCM_OnTheFly_Fix-v1.5.zip (contains precompiled FcmWakeFilter.dex inside tools/patcher.jar + WebUI)
ensure_fcm_fix_release_zip() {
    local tools_dir="${TOOLS_DIR:-${PROJECT_ROOT}/tools}"
    mkdir -p "$tools_dir"
    local zip_path="${tools_dir}/HyperOS_FCM_OnTheFly_Fix-${FCM_FIX_TAG}.zip"
    local tmp="${zip_path}.part"
    local check_pin=0
    [ "$FCM_FIX_TAG" = "v1.5" ] && [ -n "$FCM_FIX_ZIP_SHA256" ] && check_pin=1

    if [ -s "$zip_path" ]; then
        if [ "$check_pin" -eq 0 ] || [ "$FCM_FIX_ZIP_URL" != "$FCM_FIX_DEFAULT_ZIP_URL" ] || [ "$(_fcm_sha256 "$zip_path")" = "$FCM_FIX_ZIP_SHA256" ]; then
            FCM_RELEASE_ZIP="$zip_path"
            return 0
        fi
        warn "Cached $(basename "$zip_path") SHA-256 mismatch; re-downloading..."
        rm -f "$zip_path"
    fi

    local ok=0
    local got_sha=""
    log "Downloading HyperOS_FCM_OnTheFly_Fix-${FCM_FIX_TAG}.zip from biplobsd/fcm_notification_fix..."
    rm -f "$tmp"
    if curl -fsSL -L -o "$tmp" "$FCM_FIX_ZIP_URL" && [ -s "$tmp" ]; then
        got_sha=$(_fcm_sha256 "$tmp")
        if [ "$check_pin" -eq 1 ] && [ "$FCM_FIX_ZIP_URL" = "$FCM_FIX_DEFAULT_ZIP_URL" ] && [ "$got_sha" != "$FCM_FIX_ZIP_SHA256" ]; then
            warn "SHA-256 mismatch on primary download of $(basename "$zip_path") (expected ${FCM_FIX_ZIP_SHA256}, got ${got_sha})"
            rm -f "$tmp"
        else
            mv -f "$tmp" "$zip_path"
            ok=1
        fi
    else
        warn "Failed to download ${FCM_FIX_ZIP_URL}"
        rm -f "$tmp"
    fi

    if [ "$ok" -eq 0 ] && [ -n "$FCM_FIX_ZIP_FALLBACK_URL" ] && [ "$FCM_FIX_ZIP_FALLBACK_URL" != "$FCM_FIX_ZIP_URL" ]; then
        log "Trying fallback mirror for HyperOS_FCM_OnTheFly_Fix-${FCM_FIX_TAG}.zip (release materials)..."
        rm -f "$tmp"
        if curl -fsSL -L -o "$tmp" "$FCM_FIX_ZIP_FALLBACK_URL" && [ -s "$tmp" ]; then
            got_sha=$(_fcm_sha256 "$tmp")
            if [ "$check_pin" -eq 1 ] && [ "$got_sha" != "$FCM_FIX_ZIP_SHA256" ]; then
                warn "SHA-256 mismatch on fallback mirror for $(basename "$zip_path") (expected ${FCM_FIX_ZIP_SHA256}, got ${got_sha})"
                rm -f "$tmp"
            else
                mv -f "$tmp" "$zip_path"
                log "✓ Verified $(basename "$zip_path") from fallback mirror (${got_sha:0:12}...)"
                ok=1
            fi
        else
            warn "Failed to download fallback mirror ${FCM_FIX_ZIP_FALLBACK_URL}"
            rm -f "$tmp"
        fi
    fi

    if [ "$ok" -eq 0 ]; then
        warn "Failed to obtain HyperOS_FCM_OnTheFly_Fix-${FCM_FIX_TAG}.zip from primary or fallback mirror"
        return 1
    fi
    FCM_RELEASE_ZIP="$zip_path"
    return 0
}

# Build host JVM runner JAR for com.hyperos.fcm.patcher.Main (requires only JDK + Maven JARs, no Android SDK)
ensure_fcm_host_runner() {
    local tools_dir="${TOOLS_DIR:-${PROJECT_ROOT}/tools}"
    local fcm_dir="${tools_dir}/fcm-host"
    local runner_jar="${fcm_dir}/fcm-patcher-host.jar"
    local deps_dir="${fcm_dir}/deps"
    mkdir -p "$deps_dir"

    local dexlib2_jar="${deps_dir}/smali-dexlib2-${FCM_DEXLIB2_VER}.jar"
    local util_jar="${deps_dir}/smali-util-${FCM_DEXLIB2_VER}.jar"
    local guava_jar="${deps_dir}/guava-${FCM_GUAVA_VER}.jar"
    local android_stub="${deps_dir}/android-stub.jar"

    _download_with_mirrors() {
        local dest="$1"
        shift
        local url
        for url in "$@"; do
            if curl -fsSL --retry 2 --retry-delay 2 -L -o "$dest" "$url"; then
                return 0
            fi
            rm -f "$dest"
        done
        return 1
    }

    if [ ! -s "$dexlib2_jar" ]; then
        log "Downloading FCM patcher dep: $(basename "$dexlib2_jar")..."
        _download_with_mirrors "$dexlib2_jar" \
            "https://dl.google.com/dl/android/maven2/com/android/tools/smali/smali-dexlib2/${FCM_DEXLIB2_VER}/smali-dexlib2-${FCM_DEXLIB2_VER}.jar" \
            "https://maven.google.com/com/android/tools/smali/smali-dexlib2/${FCM_DEXLIB2_VER}/smali-dexlib2-${FCM_DEXLIB2_VER}.jar" || {
            warn "Failed to download $(basename "$dexlib2_jar")"
            return 1
        }
    fi
    if [ ! -s "$util_jar" ]; then
        log "Downloading FCM patcher dep: $(basename "$util_jar")..."
        _download_with_mirrors "$util_jar" \
            "https://dl.google.com/dl/android/maven2/com/android/tools/smali/smali-util/${FCM_DEXLIB2_VER}/smali-util-${FCM_DEXLIB2_VER}.jar" \
            "https://maven.google.com/com/android/tools/smali/smali-util/${FCM_DEXLIB2_VER}/smali-util-${FCM_DEXLIB2_VER}.jar" || {
            warn "Failed to download $(basename "$util_jar")"
            return 1
        }
    fi
    if [ ! -s "$guava_jar" ]; then
        log "Downloading FCM patcher dep: $(basename "$guava_jar")..."
        _download_with_mirrors "$guava_jar" \
            "https://maven-central.storage-download.googleapis.com/maven2/com/google/guava/guava/${FCM_GUAVA_VER}/guava-${FCM_GUAVA_VER}.jar" \
            "https://repo1.maven.org/maven2/com/google/guava/guava/${FCM_GUAVA_VER}/guava-${FCM_GUAVA_VER}.jar" \
            "https://repo.maven.apache.org/maven2/com/google/guava/guava/${FCM_GUAVA_VER}/guava-${FCM_GUAVA_VER}.jar" || {
            warn "Failed to download $(basename "$guava_jar")"
            return 1
        }
    fi
    if [ ! -s "$android_stub" ]; then
        log "Downloading FCM patcher dep: $(basename "$android_stub")..."
        _download_with_mirrors "$android_stub" \
            "https://maven-central.storage-download.googleapis.com/maven2/com/google/android/android/4.1.1.4/android-4.1.1.4.jar" \
            "https://repo1.maven.org/maven2/com/google/android/android/4.1.1.4/android-4.1.1.4.jar" \
            "https://repo.maven.apache.org/maven2/com/google/android/android/4.1.1.4/android-4.1.1.4.jar" || {
            warn "Failed to download $(basename "$android_stub")"
            return 1
        }
    fi

    FCM_HOST_CP="${dexlib2_jar}:${util_jar}:${guava_jar}:${android_stub}:${runner_jar}"

    if [ -s "$runner_jar" ]; then
        log "Using cached FCM host runner: $runner_jar"
        return 0
    fi

    if ! command -v javac >/dev/null 2>&1 || ! command -v jar >/dev/null 2>&1; then
        warn "javac/jar not found — cannot compile biplobsd/fcm_notification_fix JVM runner"
        return 1
    fi

    local src_tmp="${WORK_DIR:-/tmp}/.fcm_fix_src"
    rm -rf "$src_tmp"
    log "Cloning biplobsd/fcm_notification_fix (${FCM_FIX_TAG}) to compile JVM runner..."
    if ! git clone --depth 1 --branch "$FCM_FIX_TAG" "$FCM_FIX_REPO" "$src_tmp" 2>/dev/null; then
        git clone --depth 1 "$FCM_FIX_REPO" "$src_tmp" || {
            warn "Failed to clone $FCM_FIX_REPO"
            return 1
        }
    fi

    local cls_dir="${src_tmp}/build_classes"
    mkdir -p "$cls_dir"
    find "${src_tmp}/src/com/hyperos" -name "*.java" > "${src_tmp}/sources.txt"

    local javac_flags=()
    if javac --release 8 -version >/dev/null 2>&1; then
        javac_flags=(--release 8 -Xlint:-options)
    elif javac --release 11 -version >/dev/null 2>&1; then
        javac_flags=(--release 11)
    fi

    javac "${javac_flags[@]}" -cp "${dexlib2_jar}:${util_jar}:${guava_jar}:${android_stub}" \
        @"${src_tmp}/sources.txt" -d "$cls_dir" || {
        warn "Failed to compile biplobsd/fcm_notification_fix JVM runner"
        rm -rf "$src_tmp"
        return 1
    }

    jar cf "$runner_jar" -C "$cls_dir" . || {
        warn "Failed to package $runner_jar"
        rm -rf "$src_tmp"
        return 1
    }

    rm -rf "$src_tmp"
    log "✓ Built biplobsd/fcm_notification_fix JVM host runner: $runner_jar"
    return 0
}

# Apply biplobsd/fcm_notification_fix v1.5 surgical bytecode patcher to services.jar + miui-services.jar.
# Returns 0 if surgical bytecode patch + LinkageVerifier succeeded (and stages WebUI/common.sh);
# Returns non-zero if unsupported ROM layout or missing JARs so caller can gracefully fall back to Smali patcher.
apply_cn_fcm_surgical_engine() {
    local api_level="$1"
    local android_ver="$2"

    local in_sv="${WORK_DIR}/services_patched.jar"
    [ ! -f "$in_sv" ] && in_sv="${WORK_DIR}/services.jar"
    local in_ms="${WORK_DIR}/miui-services_patched.jar"
    [ ! -f "$in_ms" ] && in_ms="${WORK_DIR}/miui-services.jar"

    if [ ! -f "$in_sv" ] || [ ! -f "$in_ms" ]; then
        warn "Surgical FCM bytecode engine requires both services.jar and miui-services.jar; falling back to Smali CN Notification Fix."
        return 1
    fi

    ensure_fcm_fix_release_zip || return 1
    ensure_fcm_host_runner || return 1

    local fcm_stage="${WORK_DIR}/cn_fcm_stage"
    local fcm_assets="${WORK_DIR}/cn_fcm_assets"
    rm -rf "$fcm_stage" "$fcm_assets"
    mkdir -p "$fcm_stage" "$fcm_assets"

    unzip -qo "$FCM_RELEASE_ZIP" -d "$fcm_assets" || {
        warn "Failed to extract $FCM_RELEASE_ZIP"
        return 1
    }

    local dex_patcher_jar="${fcm_assets}/tools/patcher.jar"
    if [ ! -s "$dex_patcher_jar" ]; then
        warn "tools/patcher.jar missing inside $FCM_RELEASE_ZIP"
        return 1
    fi

    local os_hint="hyperos"
    if [ "$android_ver" -le 13 ]; then
        os_hint="miui14"
    fi

    log "Running biplobsd/fcm_notification_fix (${FCM_FIX_TAG}) surgical engine (sdk=${api_level}, os=${os_hint}, region=cn)..."
    if java -Xmx1024m -cp "$FCM_HOST_CP" com.hyperos.fcm.patcher.Main \
        --services "$in_sv" \
        --miui-services "$in_ms" \
        --out-dir "$fcm_stage" \
        --patcher "$dex_patcher_jar" \
        --sdk "$api_level" \
        --os "$os_hint" \
        --region cn; then
        if [ -s "$fcm_stage/services.jar" ] && [ -s "$fcm_stage/miui-services.jar" ]; then
            cp "$fcm_stage/services.jar" "${WORK_DIR}/services_patched.jar"
            cp "$fcm_stage/miui-services.jar" "${WORK_DIR}/miui-services_patched.jar"
            touch "${fcm_assets}/.surgical_applied"
            rm -rf "$fcm_stage"
            log "✓ Surgical FCM bytecode patches + LinkageVerifier succeeded (WebUI & FcmWakeFilter ready)"
            return 0
        fi
    fi

    warn "biplobsd/fcm_notification_fix surgical engine did not match this ROM layout — falling back safely to Smali CN/FCM patcher."
    rm -rf "$fcm_stage"
    return 1
}
