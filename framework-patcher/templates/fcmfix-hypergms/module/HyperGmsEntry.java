package com.kooritea.fcmfix.hypergms;

import android.content.Context;
import android.content.Intent;
import android.content.pm.ApplicationInfo;
import android.os.Build;
import android.os.Bundle;
import android.provider.Settings;
import android.util.Log;

import java.lang.reflect.Constructor;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.Arrays;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.ScheduledThreadPoolExecutor;
import java.util.concurrent.TimeUnit;

import io.github.libxposed.api.XposedModule;
import io.github.libxposed.api.XposedModuleInterface.PackageReadyParam;
import io.github.libxposed.api.XposedModuleInterface.SystemServerStartingParam;

@SuppressWarnings("unchecked")
public final class HyperGmsEntry extends XposedModule {

    private static final String TAG = "HyperGMS";

    // 热路径 deopt 开关（性能实验）：AMS.broadcastIntentWithFeature 与
    // GreezeManagerService.isAllowBroadcast 方法体大、调用点多，不会被 ART 内联，
    // deopt 的净效果是让每次广播都退化成解释执行。现置 false 观察 hook 是否仍触发；
    // 若面板 c2dmAllowlist / isAllowBroadcast 计数不再增长，改回 true。
    private static final boolean DEOPT_HOT_PATHS = false;
    private static final String GMS = "com.google.android.gms";
    private static final String GMS_PERSISTENT = "com.google.android.gms.persistent";
    private static final String C2DM_RECEIVE = "com.google.android.c2dm.intent.RECEIVE";
    private static final String FEATURE_CN_GMS = "cn.google.services";
    private static final String FEATURE_SERVICES_UPDATER = "com.google.android.feature.services_updater";
    private static final List<String> GMS_ACTIONS = Arrays.asList(
            "com.google.android.gcm.CONNECTED",
            "com.google.android.gms.gcm.HEARTBEAT_ALARM",
            "com.google.android.intent.action.GCM_RECONNECT",
            "com.google.android.gcm.DISCONNECTED");

    private Object powerExemptionManager;
    private int installedCount;
    private int installedPkCount;
    private int installedCurrent;
    private String statusKey = "hypergms_status_sys";
    private final Map<String, Integer> hits = new LinkedHashMap<>();
    private long lastHitTs;
    private long lastC2dmTs;
    private long lastWriteTs;
    private volatile Context sysContext;
    // system_server only. Never keep a periodic timer or a wakelock.
    private ScheduledThreadPoolExecutor statusWriter;
    private boolean flushPending;
    private boolean systemReady;

    @Override
    public void onPackageReady(PackageReadyParam param) {
        if (!param.isFirstPackage()) return;
        if (!"com.miui.powerkeeper".equals(param.getPackageName())) return;
        statusKey = "hypergms_status_pk";
        hookPowerkeeper(param.getClassLoader());
        installedCurrent = installedPkCount;
        writeStatus(true);
        log(Log.INFO, TAG, "HyperGMS injected into powerkeeper, hooks=" + installedPkCount);
    }

    @Override
    public void onSystemServerStarting(SystemServerStartingParam param) {
        statusKey = "hypergms_status_sys";
        ClassLoader cl = param.getClassLoader();
        hookGreeze(cl);
        hookAurogonImmobulus(cl);
        hookDomesticPolicy(cl);
        hookListAppsBlacklist(cl);
        hookAwareResource(cl);
        hookProcessPolicy(cl);
        hookAmsBroadcast(cl);
        hookSystemConfig(cl);
        synchronized (hits) {
            installedCurrent = installedCount;
        }
        writeStatus(true);
        synchronized (hits) {
            systemReady = true;
        }
        log(Log.INFO, TAG, "HyperGMS injected into system_server, hooks=" + installedCount);
    }

    // @include status/Statistics.java.inc

    // @include powerkeeper/PowerKeeper.java.inc

    // @include system/Greeze.java.inc

    // @include system/BroadcastPolicy.java.inc

    // @include system/ProcessLists.java.inc

    // @include system/AmsBroadcast.java.inc

    // @include system/SystemConfig.java.inc

    private static Method findMethodWithIntentParam(Class<?> cls, String name) {
        Method best = null;
        for (Method m : cls.getDeclaredMethods()) {
            if (m.getName().equals(name)) {
                for (Class<?> p : m.getParameterTypes()) {
                    if (p == Intent.class) {
                        if (best == null || m.getParameterCount() > best.getParameterCount()) {
                            best = m;
                        }
                        break;
                    }
                }
            }
        }
        return best;
    }

    private static int indexOfIntentParam(Method m) {
        Class<?>[] ps = m.getParameterTypes();
        for (int i = 0; i < ps.length; i++) {
            if (ps[i] == Intent.class) return i;
        }
        return -1;
    }
}
