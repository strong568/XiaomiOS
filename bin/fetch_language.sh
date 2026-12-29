#!/usr/bin/env bash
# Fetch language overlay zip from XiaomiOS releases and install into ROM tree.
# Usage: fetch_language.sh <vn-only|multilanguage> <rom_images_dir>
set -euo pipefail
MODE="${1:-none}"; ROM="${2:?rom dir}"
[ "$MODE" = "none" ] && exit 0
# Release tag: Lang_VI_* (vn-only) / Lang_ALL_* (multilanguage); quét mọi trang, lấy mới nhất
PREFIX="Lang_VI_"; [ "$MODE" = "multilanguage" ] && PREFIX="Lang_ALL_"
URL=""
for page in $(seq 1 20); do
  JSON=$(curl -s ${GITHUB_TOKEN:+-H "Authorization: Bearer $GITHUB_TOKEN"} "https://api.github.com/repos/strong568/XiaomiOS/releases?per_page=100&page=$page")
  [ "$JSON" = "[]" ] && break
  URL=$(echo "$JSON" | grep -oE '"browser_download_url": "[^"]+"' | cut -d'"' -f4 | grep "/download/${PREFIX}" | grep -iE "HyperOS4-Lang" | head -1 || true)
  [ -n "$URL" ] && break
done
if [ -z "${URL:-}" ]; then echo "[FP] Không tìm thấy zip ngôn ngữ ($MODE) trong release XiaomiOS"; exit 0; fi
echo "[FP] language=$MODE zip=$URL"
TMP=$(mktemp -d); curl -sL "$URL" -o "$TMP/lang.zip"
unzip -qo "$TMP/lang.zip" -d "$TMP/out"
# Copy overlay APKs into product/overlay (vn-only: only *vi*/*VN*; multilanguage: all)
mkdir -p "$ROM/product/overlay"
if [ "$MODE" = "vn-only" ]; then
  find "$TMP/out" -iname "*vi*.apk" -o -iname "*VN*.apk" | while read -r f; do cp -f "$f" "$ROM/product/overlay/"; done
else
  find "$TMP/out" -iname "*.apk" | while read -r f; do cp -f "$f" "$ROM/product/overlay/"; done
fi
echo "[FP] language overlay installed ($MODE)"
