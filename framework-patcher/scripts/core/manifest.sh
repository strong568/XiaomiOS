#!/usr/bin/env bash
# scripts/core/manifest.sh - Reproducible build-manifest.json generator

generate_manifest() {
    local device="$1"
    local base_rom="$2"
    local android_version="$3"
    local api_level="$4"
    local features_csv="$5"
    local workflow_run_id="${6:-local}"
    local workflow_url="${7:-}"

    local manifest_file="${WORK_DIR:-.}/build-manifest.json"
    local engine_ver git_commit build_time
    engine_ver=$(cat "${PROJECT_ROOT}/VERSION" 2>/dev/null | tr -d '[:space:]' || echo "1.0.0")
    git_commit=$(git -C "$PROJECT_ROOT" rev-parse --short HEAD 2>/dev/null || echo "unknown")
    build_time=$(date -u '+%Y-%m-%dT%H:%M:%SZ')

    python3 - "$manifest_file" "$engine_ver" "$git_commit" "$device" "$base_rom" \
        "$android_version" "$api_level" "$features_csv" "$build_time" "$workflow_run_id" "$workflow_url" "${WORK_DIR:-.}" <<'PY'
import hashlib, json, sys
from pathlib import Path

(
    manifest_path, engine_ver, git_commit, device, base_rom,
    android_ver, api_level, features_csv, build_time, run_id, run_url, work_dir
) = sys.argv[1:]

work = Path(work_dir)
features = [f.strip() for f in features_csv.split(",") if f.strip()]
checksums = {}
for name in ("framework_patched.jar", "services_patched.jar", "miui-services_patched.jar", "miui-framework_patched.jar"):
    p = work / name
    if p.is_file():
        checksums[name] = "sha256:" + hashlib.sha256(p.read_bytes()).hexdigest()

data = {
    "schema_version": "2.0",
    "project": "XiaomiOS_FrameworkPatcher",
    "engine_version": engine_ver,
    "git_commit": git_commit,
    "device": device,
    "rom_version": base_rom,
    "android_version": android_ver,
    "api_level": api_level,
    "features": features,
    "build_time": build_time,
    "checksums": checksums,
    "workflow_run_id": run_id,
    "workflow_url": run_url,
}
Path(manifest_path).write_text(json.dumps(data, indent=2) + "\n", encoding="utf-8")
PY
    log "Wrote build manifest: $manifest_file"
}

update_manifest_with_zip_checksum() {
    local zip_file="$1"
    local manifest_file="${WORK_DIR:-.}/build-manifest.json"
    [ -f "$zip_file" ] && [ -f "$manifest_file" ] || return 0

    python3 - "$manifest_file" "$zip_file" <<'PY'
import hashlib, json, sys
from pathlib import Path

m_path, z_path = Path(sys.argv[1]), Path(sys.argv[2])
data = json.loads(m_path.read_text(encoding="utf-8"))
data.setdefault("checksums", {})["module_zip"] = "sha256:" + hashlib.sha256(z_path.read_bytes()).hexdigest()
m_path.write_text(json.dumps(data, indent=2) + "\n", encoding="utf-8")
PY
}
