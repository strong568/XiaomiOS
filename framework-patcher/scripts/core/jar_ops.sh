#!/usr/bin/env bash
# scripts/core/jar_ops.sh - JAR backup, apktool decompile/recompile, and res/*.mime.types guard

backup_original_jar() {
    local jar_file="$1"
    local base_name
    base_name=$(basename "$jar_file" .jar)
    mkdir -p "$BACKUP_DIR/$base_name"
    unzip -o "$jar_file" "META-INF/*" "res/*" -d "$BACKUP_DIR/$base_name" >/dev/null 2>&1 || true
    cp -a "$jar_file" "$BACKUP_DIR/${base_name}.orig.jar"
}

decompile_jar() {
    local jar_file="$1"
    local base_name
    base_name=$(basename "$jar_file" .jar)
    local output_dir="${WORK_DIR}/${base_name}_decompile"

    log "Decompiling $(basename "$jar_file") -> $output_dir (apktool)"
    rm -rf "$output_dir"
    mkdir -p "$output_dir"

    backup_original_jar "$jar_file"

    java -jar "${TOOLS_DIR}/apktool.jar" d -q -f "$jar_file" -o "$output_dir" || {
        err "apktool failed to decompile $jar_file"
        return 1
    }

    mkdir -p "$output_dir/unknown"
    cp -r "$BACKUP_DIR/$base_name/res" "$output_dir/unknown/" 2>/dev/null || true
    cp -r "$BACKUP_DIR/$base_name/META-INF" "$output_dir/unknown/" 2>/dev/null || true

    echo "$output_dir"
}

# Preserve stock res/*.mime.types byte-for-byte to prevent MediaProvider crash on HyperOS/A15+
preserve_stock_mime_types() {
    local orig_jar="$1"
    local patched_jar="$2"
    python3 - "$orig_jar" "$patched_jar" <<'PY'
import sys, zipfile
from pathlib import Path

orig_path, patched_path = Path(sys.argv[1]), Path(sys.argv[2])
if not orig_path.is_file() or not patched_path.is_file():
    sys.exit(0)

stock_mimes = {}
with zipfile.ZipFile(orig_path, "r") as zf:
    for info in zf.infolist():
        if info.filename.startswith("res/") and info.filename.endswith(".mime.types"):
            stock_mimes[info.filename] = (info, zf.read(info))

if not stock_mimes:
    sys.exit(0)

# Verify if any mime.types changed or went missing; restore verbatim if needed
needs_fix = False
with zipfile.ZipFile(patched_path, "r") as zf:
    names = set(zf.namelist())
    for name, (_, raw) in stock_mimes.items():
        if name not in names or zf.read(name) != raw:
            needs_fix = True
            break

if not needs_fix:
    sys.exit(0)

tmp_path = patched_path.with_suffix(".jar.tmp")
with zipfile.ZipFile(patched_path, "r") as zin, zipfile.ZipFile(tmp_path, "w") as zout:
    written = set()
    for info in zin.infolist():
        if info.filename in stock_mimes:
            s_info, s_raw = stock_mimes[info.filename]
            new_info = zipfile.ZipInfo(s_info.filename)
            new_info.compress_type = s_info.compress_type
            zout.writestr(new_info, s_raw)
            written.add(info.filename)
        else:
            zout.writestr(info, zin.read(info))
    for name, (s_info, s_raw) in stock_mimes.items():
        if name not in written:
            new_info = zipfile.ZipInfo(s_info.filename)
            new_info.compress_type = s_info.compress_type
            zout.writestr(new_info, s_raw)

tmp_path.replace(patched_path)
print(f"[INFO] Restored {len(stock_mimes)} stock res/*.mime.types file(s) in {patched_path.name}")
PY
}

recompile_jar() {
    local jar_file="$1"
    local base_name
    base_name=$(basename "$jar_file" .jar)
    local output_dir="${WORK_DIR}/${base_name}_decompile"
    local patched_jar="${WORK_DIR}/${base_name}_patched.jar"

    log "Recompiling $output_dir -> $(basename "$patched_jar")"
    java -jar "${TOOLS_DIR}/apktool.jar" b -q -f "$output_dir" -o "$patched_jar" || {
        err "apktool build failed for $output_dir"
        return 1
    }

    preserve_stock_mime_types "$BACKUP_DIR/${base_name}.orig.jar" "$patched_jar"
    echo "$patched_jar"
}
