#!/usr/bin/env bash
# scripts/core/vendor_boot.sh
# Patch vendor_boot.img header cmdline safely & idempotently using official magiskboot.
# Selected & hardened from remove_avb-ngz0pb.sh (fixes unanchored 'bootconfig' sed replacement).

MAGISK_APK_NAME="Magisk-v31.1.apk"
MAGISK_APK_URL="${MAGISK_APK_URL:-https://github.com/topjohnwu/Magisk/releases/download/v31.1/${MAGISK_APK_NAME}}"
MAGISK_APK_FALLBACK_URL="${MAGISK_APK_FALLBACK_URL:-https://github.com/strong568/XiaomiOS_FrameworkPatcher/releases/download/materials/${MAGISK_APK_NAME}}"
MAGISK_APK_SHA256="${MAGISK_APK_SHA256:-89cefac0a318afa39fb3880c45c87b036c05bc1ebf02a7a715b7f8d7c26ac6e7}"

VENDOR_BOOT_DEFAULT_CMDLINE="androidboot.flash.locked=1 androidboot.verifiedbootstate=green androidboot.vbmeta.device_state=locked"

_vb_sha256() {
    local f="$1"
    if command -v sha256sum >/dev/null 2>&1; then
        sha256sum "$f" | awk '{print $1}'
    elif command -v shasum >/dev/null 2>&1; then
        shasum -a 256 "$f" | awk '{print $1}'
    else
        python3 -c 'import hashlib,sys; print(hashlib.sha256(open(sys.argv[1],"rb").read()).hexdigest())' "$f"
    fi
}

_vb_download_verified() {
    local url="$1"
    local expected_sha="$2"
    local dest="$3"
    local tmp="${dest}.part"

    rm -f "$tmp"
    if ! curl -fsSL -L -o "$tmp" "$url" || [ ! -s "$tmp" ]; then
        rm -f "$tmp"
        warn "Failed to download ${MAGISK_APK_NAME} from $url"
        return 1
    fi
    local got_sha
    got_sha=$(_vb_sha256 "$tmp")
    if [ "$got_sha" != "$expected_sha" ]; then
        rm -f "$tmp"
        warn "SHA-256 mismatch for ${MAGISK_APK_NAME} from $url (expected ${expected_sha}, got ${got_sha})"
        return 1
    fi
    mv -f "$tmp" "$dest"
    return 0
}

ensure_magiskboot() {
    local tools_dir="${TOOLS_DIR:-${PROJECT_ROOT:-$PWD}/tools}"
    mkdir -p "$tools_dir"

    if [ -n "${MAGISKBOOT_BIN:-}" ] && [ -x "$MAGISKBOOT_BIN" ]; then
        return 0
    fi
    if command -v magiskboot >/dev/null 2>&1; then
        MAGISKBOOT_BIN="$(command -v magiskboot)"
        return 0
    fi
    local cached="${tools_dir}/magiskboot"
    if [ -x "$cached" ] && [ -s "$cached" ]; then
        MAGISKBOOT_BIN="$cached"
        return 0
    fi

    local arch
    arch=$(uname -m)
    local apk_lib=""
    case "$arch" in
        x86_64|amd64) apk_lib="lib/x86_64/libmagiskboot.so" ;;
        aarch64|arm64) apk_lib="lib/arm64-v8a/libmagiskboot.so" ;;
        *)
            err "Unsupported host arch for auto-downloaded magiskboot: $arch (set MAGISKBOOT_BIN manually)"
            return 1
            ;;
    esac

    local tmp_apk="${tools_dir}/.magisk_v31.1.apk"
    local ok=0
    rm -f "$tmp_apk"
    log "Downloading magiskboot (from official topjohnwu/Magisk v31.1)..."
    if _vb_download_verified "$MAGISK_APK_URL" "$MAGISK_APK_SHA256" "$tmp_apk"; then
        ok=1
    elif [ -n "$MAGISK_APK_FALLBACK_URL" ] && [ "$MAGISK_APK_FALLBACK_URL" != "$MAGISK_APK_URL" ]; then
        log "Trying fallback mirror for ${MAGISK_APK_NAME} (release materials)..."
        if _vb_download_verified "$MAGISK_APK_FALLBACK_URL" "$MAGISK_APK_SHA256" "$tmp_apk"; then
            log "✓ Verified ${MAGISK_APK_NAME} from fallback mirror (${MAGISK_APK_SHA256:0:12}...)"
            ok=1
        fi
    fi

    if [ "$ok" -eq 0 ]; then
        err "Failed to obtain verified ${MAGISK_APK_NAME} from primary or fallback mirror"
        return 1
    fi

    unzip -p "$tmp_apk" "$apk_lib" > "$cached" || {
        rm -f "$tmp_apk" "$cached"
        err "Failed to extract $apk_lib from Magisk APK"
        return 1
    }
    rm -f "$tmp_apk"
    chmod +x "$cached"
    MAGISKBOOT_BIN="$cached"
    log "✓ Extracted magiskboot (${MAGISK_APK_SHA256:0:12}...)"
    return 0
}

# Patch ONLY the '^cmdline=' line in an unpacked vendor_boot header file.
# Merges VENDOR_BOOT_DEFAULT_CMDLINE with optional extra_cmdline flags (extra overrides defaults).
patch_vendor_boot_header_cmdline() {
    local header_file="$1"
    local extra_cmdline="${2:-}"

    if [ ! -f "$header_file" ]; then
        err "vendor_boot header file not found: $header_file"
        return 1
    fi

    python3 - "$header_file" "$VENDOR_BOOT_DEFAULT_CMDLINE" "$extra_cmdline" <<'PY'
import sys
from pathlib import Path

header_path = Path(sys.argv[1])
default_flags = sys.argv[2].split()
extra_flags = sys.argv[3].split()

# Build ordered list of desired flags; extra overrides defaults by key (for key=val tokens).
desired_order = []
desired_map = {}
for tok in default_flags + extra_flags:
    key = tok.split("=", 1)[0] if "=" in tok else tok
    if key not in desired_map:
        desired_order.append(key)
    desired_map[key] = tok
desired_keys = set(desired_map.keys())
desired_tokens = [desired_map[k] for k in desired_order]

lines = header_path.read_text(encoding="utf-8", errors="ignore").splitlines()
found_cmdline = False
new_lines = []

for line in lines:
    if not line.strip():
        continue
    if line.startswith("cmdline="):
        found_cmdline = True
        raw_val = line[len("cmdline="):].strip()
        tokens = raw_val.split() if raw_val else []

        # Remove any existing occurrences of keys we are setting
        filtered = []
        for tok in tokens:
            key = tok.split("=", 1)[0] if "=" in tok else tok
            if key in desired_keys:
                continue
            filtered.append(tok)

        # Insert before literal 'bootconfig' token if present on the cmdline= line itself
        if "bootconfig" in filtered:
            idx = filtered.index("bootconfig")
            merged = filtered[:idx] + desired_tokens + filtered[idx:]
        else:
            merged = filtered + desired_tokens

        new_lines.append("cmdline=" + " ".join(merged))
    else:
        new_lines.append(line)

if not found_cmdline:
    new_lines.append("cmdline=" + " ".join(desired_tokens))

header_path.write_text("\n".join(new_lines) + "\n", encoding="utf-8")
PY
}

# Patch fstab.* regular files inside an unpacked ramdisk cpio archive using magiskboot cpio
# and scripts/patches/vendor_fstab.py (preserves original octal permissions).
# Usage: patch_vendor_boot_ramdisk_fstabs <cpio_file> <remove_avb:0|1> <dfe:0|1> <full_rw:0|1> [report_file]
patch_vendor_boot_ramdisk_fstabs() {
    local cpio_file="$1"
    local remove_avb="${2:-1}"
    local dfe="${3:-0}"
    local full_rw="${4:-0}"
    local report_file="${5:-}"
    local fstab_py="${PROJECT_ROOT:-$PWD}/scripts/patches/vendor_fstab.py"

    if [ ! -f "$cpio_file" ]; then
        return 0
    fi
    if [ ! -f "$fstab_py" ]; then
        err "vendor_fstab.py not found at $fstab_py"
        return 1
    fi

    local ls_out
    ls_out=$("$MAGISKBOOT_BIN" cpio "$cpio_file" "ls -r" 2>/dev/null) || {
        warn "magiskboot cpio ls failed for $(basename "$cpio_file"); skipping ramdisk fstab patch"
        return 0
    }

    local entries
    entries=$(python3 - "$ls_out" <<'PY'
import sys

def perm_to_octal(perm: str) -> str:
    if len(perm) < 10:
        return "0644"
    val = 0
    for i, ch in enumerate(perm[1:10]):
        if ch != "-":
            val |= 1 << (8 - i)
    return f"0{val:03o}"

for line in sys.argv[1].splitlines():
    parts = line.split("\t")
    if len(parts) < 6:
        continue
    perm, entry_path = parts[0].strip(), parts[-1].strip()
    if not perm.startswith("-"):
        continue  # skip directories and symlinks
    base = entry_path.rsplit("/", 1)[-1]
    if base.startswith("fstab."):
        print(f"{perm_to_octal(perm)}\t{entry_path}")
PY
)

    if [ -z "$entries" ]; then
        log "• No fstab.* files found inside $(basename "$cpio_file")"
        return 0
    fi

    local f_args=()
    if [ "$remove_avb" = "1" ]; then
        f_args+=(--remove-avb)
    else
        f_args+=(--no-remove-avb)
    fi
    [ "$dfe" = "1" ] && f_args+=(--dfe)
    [ "$full_rw" = "1" ] && f_args+=(--full-rw)

    local tmp_dir
    tmp_dir=$(mktemp -d "${WORK_DIR:-/tmp}/vb_fstab.XXXXXX")
    local patched_count=0

    while IFS=$'\t' read -r mode entry_path; do
        [ -z "$entry_path" ] && continue
        local safe_name
        safe_name=$(printf "%s" "$entry_path" | tr '/' '_')
        local orig_f="${tmp_dir}/${safe_name}.orig"
        local new_f="${tmp_dir}/${safe_name}.new"

        if ! "$MAGISKBOOT_BIN" cpio "$cpio_file" "extract ${entry_path} ${orig_f}" >/dev/null 2>&1 || [ ! -s "$orig_f" ]; then
            warn "Failed to extract ${entry_path} from $(basename "$cpio_file"); skipping"
            continue
        fi

        python3 "$fstab_py" --in "$orig_f" --out "$new_f" "${f_args[@]}" >/dev/null || {
            rm -rf "$tmp_dir"
            err "vendor_fstab.py failed on ramdisk entry ${entry_path}"
            return 1
        }

        if ! cmp -s "$orig_f" "$new_f"; then
            "$MAGISKBOOT_BIN" cpio "$cpio_file" "add ${mode} ${entry_path} ${new_f}" >/dev/null 2>&1 || {
                rm -rf "$tmp_dir"
                err "magiskboot cpio add failed for ${entry_path}"
                return 1
            }
            patched_count=$((patched_count + 1))
            log "✓ Patched ramdisk fstab: $(basename "$cpio_file"):${entry_path} (mode ${mode})"
            if [ -n "$report_file" ]; then
                {
                    echo ""
                    echo "=== RAMDISK $(basename "$cpio_file"):${entry_path} (mode ${mode}) ==="
                    diff -u "$orig_f" "$new_f" || true
                } >> "$report_file"
            fi
        else
            log "• Ramdisk fstab unchanged: $(basename "$cpio_file"):${entry_path}"
        fi
    done <<< "$entries"

    rm -rf "$tmp_dir"
    log "✓ Ramdisk $(basename "$cpio_file") fstab pass complete (${patched_count} file(s) modified)"
    return 0
}

# Unpack vendor_boot.img, patch header cmdline (and optionally ramdisk fstab.*), and repack to out_img.
# Optional args:
#   $3: extra_cmdline
#   $4: report_file (writes BEFORE/AFTER cmdline + ramdisk fstab diff)
#   $5: patch_ramdisk_fstab (1|0, default 0)
#   $6: fstab_remove_avb (1|0, default 1)
#   $7: fstab_dfe (1|0, default 0)
#   $8: fstab_full_rw (1|0, default 0)
patch_vendor_boot_image() {
    local in_img="$1"
    local out_img="$2"
    local extra_cmdline="${3:-}"
    local report_file="${4:-}"
    local patch_rd_fstab="${5:-0}"
    local rd_remove_avb="${6:-1}"
    local rd_dfe="${7:-0}"
    local rd_full_rw="${8:-0}"

    if [ ! -f "$in_img" ]; then
        err "vendor_boot image not found: $in_img"
        return 1
    fi

    ensure_magiskboot || return 1

    local work
    work=$(mktemp -d "${WORK_DIR:-/tmp}/vb_patch.XXXXXX")
    local orig_img_abs out_img_abs
    orig_img_abs=$(realpath "$in_img")
    out_img_abs=$(realpath -m "$out_img")
    mkdir -p "$(dirname "$out_img_abs")"

    cp -f "$orig_img_abs" "$work/vendor_boot.img"

    local before_line="" after_line=""
    if ! (
        cd "$work" || exit 1
        "$MAGISKBOOT_BIN" unpack -h vendor_boot.img
    ); then
        rm -rf "$work"
        err "magiskboot unpack failed for $in_img"
        return 1
    fi

    if [ ! -f "$work/header" ]; then
        rm -rf "$work"
        err "magiskboot did not produce header file for $in_img"
        return 1
    fi

    before_line=$(grep "^cmdline=" "$work/header" || true)
    patch_vendor_boot_header_cmdline "$work/header" "$extra_cmdline" || {
        rm -rf "$work"
        return 1
    }
    after_line=$(grep "^cmdline=" "$work/header" || true)

    if [ -n "$report_file" ]; then
        mkdir -p "$(dirname "$report_file")"
        {
            echo "BEFORE: ${before_line}"
            echo "AFTER:  ${after_line}"
        } > "$report_file"
    fi

    if [ "$patch_rd_fstab" = "1" ]; then
        local cpio_found=0
        for cpio_f in "$work"/*.cpio; do
            [ -f "$cpio_f" ] || continue
            cpio_found=1
            patch_vendor_boot_ramdisk_fstabs "$cpio_f" "$rd_remove_avb" "$rd_dfe" "$rd_full_rw" "$report_file" || {
                rm -rf "$work"
                return 1
            }
        done
        if [ "$cpio_found" -eq 0 ]; then
            log "• No *.cpio ramdisk found inside $(basename "$in_img"); skipped ramdisk fstab pass"
        fi
    fi

    if ! (
        cd "$work" || exit 1
        "$MAGISKBOOT_BIN" repack vendor_boot.img new-vendor_boot.img
    ); then
        rm -rf "$work"
        err "magiskboot repack failed for $in_img"
        return 1
    fi

    if [ ! -s "$work/new-vendor_boot.img" ]; then
        rm -rf "$work"
        err "magiskboot repack did not produce new-vendor_boot.img"
        return 1
    fi

    mv -f "$work/new-vendor_boot.img" "$out_img_abs"
    rm -rf "$work"

    log "✓ Patched vendor_boot.img -> $(basename "$out_img_abs")"
    log "  BEFORE: ${before_line}"
    log "  AFTER:  ${after_line}"
    return 0
}
