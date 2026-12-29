#!/usr/bin/env bash
# scripts/core/kaorios_2064.sh
# KaoriosToolbox 2.0.6.4+ integration using hzzmonetvn/Kaorios-Patcher CLI
# Reference:
#   - https://github.com/hzzmonetvn/Kaorios-Toolbox
#   - https://github.com/hzzmonetvn/Kaorios-Toolbox/blob/main/docs/guide/manual.md
#   - https://github.com/hzzmonetvn/Kaorios-Patcher

KAORIOS_PATCHER_REPO="${KAORIOS_PATCHER_REPO:-https://github.com/hzzmonetvn/Kaorios-Patcher.git}"
KAORIOS_PATCHER_REF="${KAORIOS_PATCHER_REF:-main}"
KAORIOS_TOOLBOX_REPO="${KAORIOS_TOOLBOX_REPO:-hzzmonetvn/Kaorios-Toolbox}"
KAORIOS_TOOLBOX_TAG="${KAORIOS_TOOLBOX_TAG:-2.0.6.4}"

# Map Android API level (31..37) or version number (12..17) to Kaorios CLI --android value
resolve_kaorios_android_version() {
    local input="$1"
    case "$input" in
        12|31|32) echo "12" ;;
        13|33)    echo "13" ;;
        14|34)    echo "14" ;;
        15|35)    echo "15" ;;
        16|36)    echo "16" ;;
        17|37)    echo "17" ;;
        *)
            err "Unsupported Android version / API level for Kaorios 2.0.6.4: $input (supported: Android 12-17 / API 31-37)"
            return 1
            ;;
    esac
}

# Ensure kaorios-patcher-all.jar exists (use env/cache or build :cli:jarAll from hzzmonetvn/Kaorios-Patcher)
ensure_kaorios_patcher_cli() {
    local tools_dir="${TOOLS_DIR:-${PWD}/tools}"
    mkdir -p "$tools_dir"

    if [ -n "${KAORIOS_PATCHER_JAR:-}" ] && [ -f "$KAORIOS_PATCHER_JAR" ]; then
        log "Using KAORIOS_PATCHER_JAR: $KAORIOS_PATCHER_JAR"
        KAORIOS_CLI_JAR="$KAORIOS_PATCHER_JAR"
        return 0
    fi

    local cached_jar="${tools_dir}/kaorios-patcher-all.jar"
    if [ -f "$cached_jar" ] && [ -s "$cached_jar" ]; then
        log "Using cached Kaorios-Patcher CLI: $cached_jar"
        KAORIOS_CLI_JAR="$cached_jar"
        return 0
    fi

    if ! command -v git >/dev/null 2>&1; then
        err "git is required to build kaorios-patcher-all.jar from ${KAORIOS_PATCHER_REPO}"
        return 1
    fi

    if ! command -v java >/dev/null 2>&1; then
        err "java (JDK 17+) is required to build/run kaorios-patcher-all.jar"
        return 1
    fi

    local build_src="${WORK_DIR:-/tmp}/.kaorios_patcher_src"
    rm -rf "$build_src"
    log "Cloning Kaorios-Patcher (${KAORIOS_PATCHER_REPO} @ ${KAORIOS_PATCHER_REF})..."
    if ! git clone --depth 1 --branch "$KAORIOS_PATCHER_REF" "$KAORIOS_PATCHER_REPO" "$build_src" 2>/dev/null; then
        git clone --depth 1 "$KAORIOS_PATCHER_REPO" "$build_src" || {
            err "Failed to clone $KAORIOS_PATCHER_REPO"
            return 1
        }
        if [ "$KAORIOS_PATCHER_REF" != "main" ]; then
            (cd "$build_src" && git fetch --depth 1 origin "$KAORIOS_PATCHER_REF" && git checkout FETCH_HEAD) || {
                err "Failed to checkout ref $KAORIOS_PATCHER_REF"
                return 1
            }
        fi
    fi

    log "Building :cli:jarAll (Kaorios-Patcher standalone fat JAR with embedded 2.0.6.4 payload)..."
    chmod +x "$build_src/gradlew"
    (cd "$build_src" && ./gradlew --no-daemon :cli:jarAll) || {
        err "Failed to build :cli:jarAll from $KAORIOS_PATCHER_REPO"
        return 1
    }

    local built_jar="$build_src/cli/build/libs/kaorios-patcher-all.jar"
    if [ ! -s "$built_jar" ]; then
        err "Expected built JAR not found: $built_jar"
        return 1
    fi

    cp "$built_jar" "$cached_jar"
    rm -rf "$build_src"
    KAORIOS_CLI_JAR="$cached_jar"

    local cli_ver
    cli_ver=$(java -jar "$KAORIOS_CLI_JAR" version 2>/dev/null || echo "unknown")
    log "✓ Built Kaorios-Patcher CLI: $cli_ver"
    return 0
}

# Fetch KaoriosToolbox 2.0.6.4 APK (miuix or standard) and verify SHA256SUMS.txt
fetch_kaorios_2064_apk() {
    local variant="${1:-miuix}"
    local dest_apk="$2"

    if [ "$variant" = "none" ]; then
        log "KaoriosToolbox APK bundling disabled (--kaorios-apk-variant none)"
        return 0
    fi

    # Allow local pre-supplied APK override
    if [ -n "${KAORIOS_2064_APK_PATH:-}" ] && [ -f "$KAORIOS_2064_APK_PATH" ]; then
        mkdir -p "$(dirname "$dest_apk")"
        cp "$KAORIOS_2064_APK_PATH" "$dest_apk"
        log "✓ Using local KaoriosToolbox 2.0.6.4 APK: $KAORIOS_2064_APK_PATH"
        return 0
    fi

    if [ -f "kaorios_toolbox_2064/KaoriosToolbox.apk" ]; then
        mkdir -p "$(dirname "$dest_apk")"
        cp "kaorios_toolbox_2064/KaoriosToolbox.apk" "$dest_apk"
        log "✓ Using bundled kaorios_toolbox_2064/KaoriosToolbox.apk"
        return 0
    fi

    local api_url="https://api.github.com/repos/${KAORIOS_TOOLBOX_REPO}/releases/tags/${KAORIOS_TOOLBOX_TAG}"
    log "Fetching KaoriosToolbox ${KAORIOS_TOOLBOX_TAG} (${variant}) metadata from ${KAORIOS_TOOLBOX_REPO}..."

    local release_json
    release_json=$(curl -fsSL -H "Accept: application/vnd.github+json" "$api_url" 2>/dev/null) || {
        warn "Could not query GitHub release ${KAORIOS_TOOLBOX_TAG} on ${KAORIOS_TOOLBOX_REPO}; skipping APK bundling"
        return 0
    }

    local apk_info
    apk_info=$(python3 -c '
import json, sys

variant = sys.argv[1].lower()
data = json.load(sys.stdin)
assets = data.get("assets", [])

apk_url = ""
apk_name = ""
sums_url = ""

for a in assets:
    name = a.get("name", "")
    url = a.get("browser_download_url", "")
    if name == "SHA256SUMS.txt":
        sums_url = url
    elif name.endswith(".apk") and "KaoriosToolbox" in name:
        is_miuix = "miuix" in name.lower()
        if variant == "miuix" and is_miuix:
            apk_url, apk_name = url, name
        elif variant == "standard" and not is_miuix:
            apk_url, apk_name = url, name

if not apk_url:
    for a in assets:
        name = a.get("name", "")
        if name.endswith(".apk") and "KaoriosToolbox" in name:
            apk_url, apk_name = a.get("browser_download_url", ""), name
            break

print(f"{apk_name}\t{apk_url}\t{sums_url}")
' "$variant" <<< "$release_json")

    local apk_name apk_url sums_url
    IFS=$'\t' read -r apk_name apk_url sums_url <<< "$apk_info"

    if [ -z "$apk_url" ]; then
        warn "No KaoriosToolbox ${KAORIOS_TOOLBOX_TAG} APK asset found; skipping APK bundling"
        return 0
    fi

    mkdir -p "$(dirname "$dest_apk")"
    log "Downloading ${apk_name}..."
    curl -fsSL -o "$dest_apk" "$apk_url" || {
        warn "Failed to download ${apk_name}; skipping APK bundling"
        rm -f "$dest_apk"
        return 0
    }

    if [ -n "$sums_url" ]; then
        local expected_sha actual_sha
        expected_sha=$(curl -fsSL "$sums_url" 2>/dev/null | awk -v f="$apk_name" '$2 == f || $2 == "*"f {print $1; exit}')
        if [ -n "$expected_sha" ]; then
            actual_sha=$(sha256sum "$dest_apk" | awk '{print $1}')
            if [ "$actual_sha" != "$expected_sha" ]; then
                err "SHA-256 mismatch for ${apk_name}! Expected ${expected_sha}, got ${actual_sha}"
                rm -f "$dest_apk"
                return 1
            fi
            log "✓ Verified ${apk_name} SHA-256 (${actual_sha:0:12}...)"
        fi
    fi

    return 0
}

# Apply KaoriosToolbox 2.0.6.4 patches to framework.jar and services.jar
# Inputs:
#   $1: api_level_or_android (e.g. 36 or 16)
# Optional env flags:
#   KAORIOS_HIDE_APP (default 1)
#   KAORIOS_HIDE_DEV (default 1)
#   KAORIOS_SPOOF_INSTALLER (default 1)
#   KAORIOS_DISABLE_SECURE_FLAG (default 0)
#   KAORIOS_REMOVE_HOOKS (default 0)
#   KAORIOS_REDIVISION (default 0)
#   KAORIOS_BACKEND_ZIP (optional custom backend .zip path)
#   KAORIOS_FAKEGAPPS (default 0)
#   KAORIOS_APK_VARIANT (default miuix; options: miuix|standard|none)
apply_kaorios_2064_patches() {
    local api_or_android="$1"
    local android_ver
    android_ver=$(resolve_kaorios_android_version "$api_or_android") || return 1

    log "========================================="
    log "Applying KaoriosToolbox 2.0.6.4 Patches (Android ${android_ver})"
    log "========================================="

    ensure_kaorios_patcher_cli || return 1

    # Prefer already-patched JARs so Kaorios 2.0.6.4 composes cleanly with signature/CN/secure-flag patches
    local in_fw=""
    local in_sv=""
    if [ -f "framework_patched.jar" ]; then
        in_fw="framework_patched.jar"
    elif [ -f "${WORK_DIR:-.}/framework.jar" ]; then
        in_fw="${WORK_DIR:-.}/framework.jar"
    fi

    if [ -f "services_patched.jar" ]; then
        in_sv="services_patched.jar"
    elif [ -f "${WORK_DIR:-.}/services.jar" ]; then
        in_sv="${WORK_DIR:-.}/services.jar"
    fi

    if [ -z "$in_fw" ] || [ ! -f "$in_fw" ]; then
        err "KaoriosToolbox 2.0.6.4 requires framework.jar (not found)"
        return 1
    fi
    if [ -z "$in_sv" ] || [ ! -f "$in_sv" ]; then
        err "KaoriosToolbox 2.0.6.4 requires services.jar (not found — needed for SystemServer.run & services hooks)"
        return 1
    fi

    local k_out="${WORK_DIR:-.}/kaorios_2064_out"
    local k_payload="${WORK_DIR:-.}/kaorios_2064_payload"
    rm -rf "$k_out" "$k_payload"
    mkdir -p "$k_out" "$k_payload"

    local cli_args=(
        patch
        --framework "$in_fw"
        --services "$in_sv"
        --android "$android_ver"
        --out "$k_out"
    )

    [ "${KAORIOS_HIDE_APP:-1}" -eq 0 ] && cli_args+=(--no-hide-app)
    [ "${KAORIOS_HIDE_DEV:-1}" -eq 0 ] && cli_args+=(--no-hide-dev)
    [ "${KAORIOS_SPOOF_INSTALLER:-1}" -eq 0 ] && cli_args+=(--no-spoof-installer)
    [ "${KAORIOS_DISABLE_SECURE_FLAG:-0}" -eq 1 ] && cli_args+=(--disable-secure-flag)
    [ "${KAORIOS_REMOVE_HOOKS:-0}" -eq 1 ] && cli_args+=(--remove-hooks)
    [ "${KAORIOS_REDIVISION:-0}" -eq 1 ] && cli_args+=(--redivision)
    if [ -n "${KAORIOS_BACKEND_ZIP:-}" ] && [ -f "${KAORIOS_BACKEND_ZIP}" ]; then
        cli_args+=(--backend "${KAORIOS_BACKEND_ZIP}")
    fi

    log "Running Kaorios-Patcher CLI: java -jar $KAORIOS_CLI_JAR ${cli_args[*]}"
    java -jar "$KAORIOS_CLI_JAR" "${cli_args[@]}" || {
        err "Kaorios-Patcher CLI failed during patch"
        return 1
    }

    local out_fw="$k_out/framework.jar"
    local out_sv="$k_out/services.jar"
    if [ ! -s "$out_fw" ] || [ ! -s "$out_sv" ]; then
        err "Kaorios-Patcher CLI did not produce expected patched framework.jar and services.jar in $k_out"
        return 1
    fi

    # Optional standalone FakeGApps patch (for microG users)
    if [ "${KAORIOS_FAKEGAPPS:-0}" -eq 1 ]; then
        log "Applying optional FakeGApps patch to services.jar..."
        java -jar "$KAORIOS_CLI_JAR" fakegapps --services "$out_sv" --out "$out_sv" --api "$api_or_android" || {
            err "FakeGApps patch failed"
            return 1
        }
    fi

    log "Verifying Kaorios 2.0.6.4 patched JARs..."
    java -jar "$KAORIOS_CLI_JAR" verify --framework "$out_fw" --services "$out_sv" || {
        err "Kaorios-Patcher verify failed — aborting to prevent bootloop"
        return 1
    }

    cp "$out_fw" "framework_patched.jar"
    cp "$out_sv" "services_patched.jar"

    log "Extracting embedded Kaorios 2.0.6.4 payload (4-ABI libkaoripif.so, sepolicy.rule, permissions, scripts)..."
    java -jar "$KAORIOS_CLI_JAR" extract-payload --out "$k_payload" || {
        err "Failed to extract Kaorios 2.0.6.4 payload"
        return 1
    }

    # If a custom backend zip was provided, overlay its native libs into k_payload
    if [ -n "${KAORIOS_BACKEND_ZIP:-}" ] && [ -f "${KAORIOS_BACKEND_ZIP}" ]; then
        log "Applying custom backend ZIP native libraries if present..."
        python3 - "$KAORIOS_BACKEND_ZIP" "$k_payload" <<'PY'
import sys, zipfile
from pathlib import Path

zip_path, out_dir = Path(sys.argv[1]), Path(sys.argv[2])
mappings = {
    "system/lib64/libkaoripif.so": "system/lib64/libkaoripif.so",
    "arm64-v8a/libkaoripif.so": "system/lib64/libkaoripif.so",
    "system/lib/libkaoripif.so": "system/lib/libkaoripif.so",
    "armeabi-v7a/libkaoripif.so": "system/lib/libkaoripif.so",
    "kaoripif/x86_64/libkaoripif.so": "kaoripif/x86_64/libkaoripif.so",
    "x86_64/libkaoripif.so": "kaoripif/x86_64/libkaoripif.so",
    "kaoripif/x86/libkaoripif.so": "kaoripif/x86/libkaoripif.so",
    "x86/libkaoripif.so": "kaoripif/x86/libkaoripif.so",
}
with zipfile.ZipFile(zip_path) as zf:
    for info in zf.infolist():
        if info.is_dir():
            continue
        norm = info.filename.lstrip("./")
        for suffix, dest_rel in mappings.items():
            if norm == suffix or norm.endswith("/" + suffix):
                dest = out_dir / dest_rel
                dest.parent.mkdir(parents=True, exist_ok=True)
                dest.write_bytes(zf.read(info))
                break
PY
    fi

    # Optionally download KaoriosToolbox 2.0.6.4 APK for module bundling
    fetch_kaorios_2064_apk "${KAORIOS_APK_VARIANT:-miuix}" "$k_payload/KaoriosToolbox.apk" || return 1

    # Record CLI version metadata
    java -jar "$KAORIOS_CLI_JAR" version > "$k_payload/version.txt" 2>/dev/null || echo "2.0.6.4" > "$k_payload/version.txt"

    rm -rf "$k_out"
    log "✓ KaoriosToolbox 2.0.6.4 patches verified and payload staged at $k_payload"
    return 0
}
