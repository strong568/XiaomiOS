#!/usr/bin/env bash
# scripts/core/tools.sh - Tool checks & auto-download of pinned apktool

init_env() {
    : "${TOOLS_DIR:=${PROJECT_ROOT}/tools}"
    : "${WORK_DIR:=${PWD}}"
    : "${BACKUP_DIR:=${WORK_DIR}/backup}"
    mkdir -p "$TOOLS_DIR" "$BACKUP_DIR"
}

ensure_apktool() {
    local apktool_jar="${TOOLS_DIR}/apktool.jar"
    local lock_file="${TOOLS_DIR}/versions.lock"

    if [ ! -f "$apktool_jar" ] && [ -f "$lock_file" ]; then
        local url sha
        url=$(python3 -c "import json; print(json.load(open('$lock_file'))['apktool']['url'])")
        sha=$(python3 -c "import json; print(json.load(open('$lock_file'))['apktool']['sha256'])")
        log "Downloading apktool.jar from $url..."
        curl -fsSL -o "$apktool_jar" "$url" || {
            err "Failed to download apktool.jar"
            return 1
        }
        local actual_sha
        actual_sha=$(sha256sum "$apktool_jar" | awk '{print $1}')
        if [ "$actual_sha" != "$sha" ]; then
            err "apktool.jar SHA-256 mismatch! Expected $sha, got $actual_sha"
            rm -f "$apktool_jar"
            return 1
        fi
        log "✓ Verified apktool.jar"
    fi

    if [ ! -f "$apktool_jar" ]; then
        err "apktool.jar not found at $apktool_jar"
        return 1
    fi
    return 0
}

ensure_tools() {
    for bin in java python3 unzip zip curl; do
        if ! command -v "$bin" >/dev/null 2>&1; then
            err "Required tool not found in PATH: $bin"
            return 1
        fi
    done
    return 0
}
