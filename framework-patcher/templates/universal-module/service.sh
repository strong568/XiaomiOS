#!/system/bin/sh
MODDIR="${0%/*}"

until [ "$(getprop sys.boot_completed)" = "1" ]; do
    sleep 1
done

if [ -f "$MODDIR/system/priv-app/KaoriosToolbox/KaoriosToolbox.apk" ]; then
    pm install -r "$MODDIR/system/priv-app/KaoriosToolbox/KaoriosToolbox.apk" >/dev/null 2>&1 || true
fi
