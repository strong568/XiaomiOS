#!/system/bin/sh
# templates/fps-list/patch_fps_list.sh
# Patches Xiaomi product/etc/device_features/<codename>.xml:
#   --add-fps-90-1         Insert 90 and 1 Hz into <integer-array name="fpsList"> (120, 90, 1, 60)
#   --disable-ota-validate Set <bool name="support_ota_validate">false</bool>
#
# Usage: sh patch_fps_list.sh [--add-fps-90-1] [--disable-ota-validate] <input.xml> <output.xml>
# (If no flags are supplied, defaults to --add-fps-90-1 for backward compatibility.)
# Exit codes:
#   0 = patched and written to <output.xml>
#   2 = none of the requested target tags found (nothing written)
#   3 = already patched / no changes needed (nothing written)
#   1 = error

set -eu

DO_FPS=0
DO_OTA=0
POS_ARGS=0
IN_FILE=""
OUT_FILE=""

while [ $# -gt 0 ]; do
    case "$1" in
        --add-fps-90-1) DO_FPS=1 ;;
        --disable-ota-validate) DO_OTA=1 ;;
        -*) echo "Unknown option: $1" >&2; exit 1 ;;
        *)
            POS_ARGS=$((POS_ARGS + 1))
            if [ "$POS_ARGS" -eq 1 ]; then
                IN_FILE="$1"
            elif [ "$POS_ARGS" -eq 2 ]; then
                OUT_FILE="$1"
            else
                echo "Too many arguments: $1" >&2
                exit 1
            fi
            ;;
    esac
    shift
done

if [ "$DO_FPS" -eq 0 ] && [ "$DO_OTA" -eq 0 ]; then
    DO_FPS=1
fi

if [ -z "$IN_FILE" ] || [ -z "$OUT_FILE" ] || [ ! -f "$IN_FILE" ]; then
    echo "Usage: $0 [--add-fps-90-1] [--disable-ota-validate] <input.xml> <output.xml>" >&2
    exit 1
fi

TMP_FILE="${OUT_FILE}.tmp.$$"
mkdir -p "$(dirname "$OUT_FILE")"

set +e
awk -v do_fps="$DO_FPS" -v do_ota="$DO_OTA" '
BEGIN {
    in_fps = 0
    found_fps = 0
    has_90 = 0
    has_1 = 0
    fps_start = 0
    fps_end = 0
    found_ota = 0
    ota_changed = 0
    n_lines = 0
    item_indent = "        "
}
{
    line = $0
    if (do_ota == 1 && index(line, "name=\"support_ota_validate\"") > 0 && index(line, "<bool") > 0) {
        found_ota = 1
        if (line ~ />[ \t]*true[ \t]*<\/bool>/) {
            sub(/>[ \t]*true[ \t]*<\/bool>/, ">false</bool>", line)
            ota_changed = 1
        }
    }

    lines[++n_lines] = line

    if (do_fps == 1) {
        if (in_fps == 0 && index(line, "name=\"fpsList\"") > 0 && index(line, "<integer-array") > 0) {
            in_fps = 1
            found_fps = 1
            fps_start = n_lines
            if (index(line, "</integer-array>") > 0) {
                in_fps = 0
                fps_end = n_lines
            }
            next
        }
        if (in_fps == 1) {
            if (index(line, "<item>") > 0) {
                pos = index(line, "<item>")
                item_indent = substr(line, 1, pos - 1)
                if (line ~ /<item>[ \t]*90[ \t]*<\/item>/) has_90 = 1
                if (line ~ /<item>[ \t]*1[ \t]*<\/item>/) has_1 = 1
            }
            if (index(line, "</integer-array>") > 0) {
                in_fps = 0
                fps_end = n_lines
            }
        }
    }
}
END {
    fps_found_ok = (do_fps == 1 && found_fps == 1 && fps_end > 0)
    fps_needs_edit = (fps_found_ok && (has_90 == 0 || has_1 == 0))
    ota_found_ok = (do_ota == 1 && found_ota == 1)
    ota_needs_edit = (ota_found_ok && ota_changed == 1)

    if (!fps_found_ok && !ota_found_ok) {
        exit 2
    }
    if (!fps_needs_edit && !ota_needs_edit) {
        exit 3
    }

    after_120 = 0
    before_60 = 0
    if (fps_needs_edit) {
        for (i = fps_start; i <= fps_end; i++) {
            if (lines[i] ~ /<item>[ \t]*120[ \t]*<\/item>/) after_120 = i
            if (before_60 == 0 && lines[i] ~ /<item>[ \t]*60[ \t]*<\/item>/) before_60 = i
        }
    }

    for (i = 1; i <= n_lines; i++) {
        if (fps_needs_edit && after_120 == 0 && before_60 == i) {
            if (has_90 == 0) print item_indent "<item>90</item>"
            if (has_1 == 0) print item_indent "<item>1</item>"
        }
        if (fps_needs_edit && after_120 == 0 && before_60 == 0 && i == fps_end) {
            if (has_90 == 0) print item_indent "<item>90</item>"
            if (has_1 == 0) print item_indent "<item>1</item>"
        }
        print lines[i]
        if (fps_needs_edit && after_120 == i) {
            if (has_90 == 0) print item_indent "<item>90</item>"
            if (has_1 == 0) print item_indent "<item>1</item>"
        }
    }
}
' "$IN_FILE" > "$TMP_FILE"
RC=$?
set -e

if [ "$RC" -eq 0 ]; then
    mv -f "$TMP_FILE" "$OUT_FILE"
    exit 0
fi

rm -f "$TMP_FILE"
exit "$RC"
