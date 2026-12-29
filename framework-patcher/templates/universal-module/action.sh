#!/system/bin/sh
if [ -z "$MODDIR" ]; then
    MODDIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
fi
if [ -f "$MODDIR/service.sh" ]; then
    . "$MODDIR/service.sh"
fi
rm -f /data/data/com.google.android.gms/cache/pif.prop /data/data/com.google.android.gms/pif.prop \
      /data/data/com.google.android.gms/cache/pif.json /data/data/com.google.android.gms/pif.json
echo "Clean PIF cache done"
