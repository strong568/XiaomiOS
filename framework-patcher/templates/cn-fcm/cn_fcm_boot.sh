#!/system/bin/sh
# cn_fcm_boot.sh — China MIUI / HyperOS FCM & GMS Push Notification Runtime Fix
# Adapted from biplobsd/fcm_notification_fix (MIT License).
# Executed after sys.boot_completed=1 by module service.sh.

MODDIR="${MODDIR:-${0%/*}}"
[ -f "$MODDIR/common.sh" ] && . "$MODDIR/common.sh"

STOCK_CONF="$MODDIR/stock_settings.conf"

# 1. Backup stock lockscreen/AOD settings once, then enable notification wake-up & full visibility
_SETTINGS_LIST="
secure:notification_animation_style
system:wake_up_for_notification
secure:lock_screen_wake_up_for_notification
system:wakeup_for_keyguard_notification
secure:full_screen_aod_notification
secure:lock_screen_show_notifications
secure:lock_screen_allow_private_notifications
system:pref_key_enable_notification_body
secure:lock_screen_show_only_unseen_notifications
"

if [ ! -f "$STOCK_CONF" ]; then
    _tmp="$MODDIR/stock_settings.conf.tmp.$$"
    : > "$_tmp"
    for _entry in $_SETTINGS_LIST; do
        [ -z "$_entry" ] && continue
        _ns="${_entry%%:*}"
        _k="${_entry#*:}"
        _val=$(settings get "$_ns" "$_k" 2>/dev/null | tr -d '\r')
        [ -z "$_val" ] && _val="null"
        echo "${_ns}:${_k}=${_val}" >> "$_tmp"
    done
    chmod 0600 "$_tmp" 2>/dev/null
    mv -f "$_tmp" "$STOCK_CONF" 2>/dev/null
fi

if [ ! -f "$MODDIR/.cn_notif_defaults_applied" ]; then
    _ok=1
    settings put secure notification_animation_style screen_on 2>/dev/null || _ok=0
    settings put system wake_up_for_notification 1 2>/dev/null || _ok=0
    settings put secure lock_screen_wake_up_for_notification 1 2>/dev/null || _ok=0
    settings put system wakeup_for_keyguard_notification 1 2>/dev/null || _ok=0
    settings put secure full_screen_aod_notification 1 2>/dev/null || _ok=0
    settings put secure lock_screen_show_notifications 1 2>/dev/null || _ok=0
    settings put secure lock_screen_allow_private_notifications 1 2>/dev/null || _ok=0
    settings put system pref_key_enable_notification_body 1 2>/dev/null || _ok=0
    settings put secure lock_screen_show_only_unseen_notifications 0 2>/dev/null || _ok=0
    [ "$_ok" -eq 1 ] && touch "$MODDIR/.cn_notif_defaults_applied" 2>/dev/null
fi

# 2. GMS / GSF / Play Store Doze Whitelist, AppOps, Cgroup Unfreeze & MCS Socket Reconnect
for _pkg in com.google.android.gms com.google.android.gsf com.android.vending; do
    _uid=$(dumpsys package "$_pkg" 2>/dev/null | awk -F= '/userId=/{print $2; exit}' | tr -dc '0-9')
    if [ -n "$_uid" ]; then
        cmd deviceidle whitelist "+${_pkg}" >/dev/null 2>&1 || true
        cmd appops set "$_pkg" RUN_IN_BACKGROUND allow 2>/dev/null || true
        cmd appops set "$_pkg" RUN_ANY_IN_BACKGROUND allow 2>/dev/null || true
        cmd appops set "$_pkg" 10008 allow 2>/dev/null || true
        cmd appops set "$_pkg" WAKE_LOCK allow 2>/dev/null || true

        for _fz in "/sys/fs/cgroup/apps/uid_${_uid}/cgroup.freeze" \
                   "/sys/fs/cgroup/uid_${_uid}/cgroup.freeze" \
                   "/sys/fs/cgroup/apps/uid_${_uid}"/*/cgroup.freeze \
                   "/sys/fs/cgroup/uid_${_uid}"/*/cgroup.freeze \
                   "/dev/freezer/apps/uid_${_uid}/freezer.state"; do
            if [ -f "$_fz" ]; then
                case "$_fz" in
                    *freezer.state) echo "THAWED" > "$_fz" 2>/dev/null || true ;;
                    *)              echo 0 > "$_fz" 2>/dev/null || true ;;
                esac
            fi
        done

        if [ "$_pkg" = "com.google.android.gms" ]; then
            am broadcast -a com.google.android.intent.action.GCM_RECONNECT \
                -p com.google.android.gms >/dev/null 2>&1 || true
        fi
    fi
done

# 3. Disarm China ROM PowerKeeper GMS Firewall & DNS Blocker (retried at 0s, +5s, +15s)
#    Respects runtime toggles persist.sys.notiffix.enable & persist.sys.notiffix.keep_gms (default true).
_notiffix_prop_enabled() {
    local _k="$1"
    local _v
    _v=$(getprop "$_k" 2>/dev/null | tr '[:upper:]' '[:lower:]')
    case "$_v" in
        false|0) return 1 ;;
        *)       return 0 ;;
    esac
}

_disarm_powerkeeper_cn() {
    if ! _notiffix_prop_enabled persist.sys.notiffix.enable || ! _notiffix_prop_enabled persist.sys.notiffix.keep_gms; then
        return 0
    fi
    for _delay in 0 5 15; do
        [ "$_delay" -gt 0 ] && sleep "$_delay"
        if command -v content >/dev/null 2>&1; then
            content call --uri content://com.miui.powerkeeper.configure/SimpleSettings/misc \
                --method PUT_misc --arg gms_control --extra value:s:false 2>/dev/null || true
            content update --uri content://com.miui.powerkeeper.configure/userTable \
                --bind bgControl:s:miuiAuto --where "pkgName='com.android.vending' AND userId=0" 2>/dev/null || true
            content update --uri content://com.miui.powerkeeper.configure/userTable \
                --bind bgControl:s:noRestrict --where "pkgName='com.google.android.gms' AND userId=0" 2>/dev/null || true
        fi
        iptables -F gms_wall 2>/dev/null || true
        ip6tables -F gms_wall 2>/dev/null || true
    done
}

# 4. Initialize /data/system/fcm_wake.conf & sync WebUI channel permissions if bundled
_CONF_FILE="/data/system/fcm_wake.conf"
if [ ! -f "$_CONF_FILE" ]; then
    cat <<'EOF' > "$_CONF_FILE"
# HyperOS FCM Dynamic Wake Filter Configuration
# Modes: MODE=ALL | MODE=WHITELIST | MODE=BLACKLIST
MODE=ALL
EOF
fi
chmod 0644 "$_CONF_FILE" 2>/dev/null || true
chown system:system "$_CONF_FILE" 2>/dev/null || true
chcon u:object_r:system_data_file:s0 "$_CONF_FILE" 2>/dev/null || true

if [ -f "$MODDIR/webroot/cgi-bin/exec" ]; then
    chmod 0755 "$MODDIR/webroot/cgi-bin/exec" 2>/dev/null || true
    ( sleep 5; sh "$MODDIR/webroot/cgi-bin/exec" boot_sync >/dev/null 2>&1 ) &
fi

_disarm_powerkeeper_cn &
