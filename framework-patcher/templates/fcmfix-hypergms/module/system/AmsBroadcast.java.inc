    private void hookAmsBroadcast(ClassLoader cl) {
        try {
            Class<?> ams = Class.forName("com.android.server.am.ActivityManagerService", false, cl);
            String wantName = Build.VERSION.SDK_INT >= 31
                    ? "broadcastIntentWithFeature" : "broadcastIntent";
            Method m = findMethodWithIntentParam(ams, wantName);
            if (m == null) return;
            int intentIdx = indexOfIntentParam(m);
            if (intentIdx < 0) return;
            Class<?> iapp = Class.forName("android.app.IApplicationThread", false, cl);
            Method mGetRecord = Build.VERSION.SDK_INT >= 31
                    ? ams.getDeclaredMethod("getRecordForAppLOSP", iapp)
                    : ams.getDeclaredMethod("getRecordForAppLocked", iapp);
            Class<?> pr = Class.forName("com.android.server.am.ProcessRecord", false, cl);
            Field fInfo = pr.getDeclaredField("info");
            fInfo.setAccessible(true);
            Field fCtx = ams.getDeclaredField("mContext");
            fCtx.setAccessible(true);
            if (DEOPT_HOT_PATHS) {
                boolean ok = deoptimize(m);
                log(Log.INFO, TAG, "deopt AMS." + wantName + "=" + ok);
            } else {
                log(Log.INFO, TAG, "skip deopt AMS." + wantName + " (hot-path deopt disabled)");
            }
            hook(m).intercept(chain -> {
                Object intentObj = chain.getArg(intentIdx);
                if (intentObj instanceof Intent
                        && C2DM_RECEIVE.equals(((Intent) intentObj).getAction())) {
                    Intent intent = (Intent) intentObj;
                    try {
                        Object caller = getInvoker(mGetRecord).invoke(chain.getThisObject(),
                                new Object[]{chain.getArg(0)});
                        Object appInfo = caller == null ? null : fInfo.get(caller);
                        if (appInfo instanceof ApplicationInfo
                                && GMS.equals(((ApplicationInfo) appInfo).packageName)) {
                            hit("c2dmAllowlist");
                            if (Build.VERSION.SDK_INT >= 31) {
                                String pkg = intent.getPackage();
                                if (pkg != null) {
                                    Object ctxObj = fCtx.get(chain.getThisObject());
                                    if (ctxObj instanceof Context) {
                                        if (sysContext == null) sysContext = (Context) ctxObj;
                                        if (powerExemptionManager == null) {
                                            Class<?> pem = Class.forName("android.os.PowerExemptionManager");
                                            powerExemptionManager = pem.getConstructor(Context.class)
                                                    .newInstance((Context) ctxObj);
                                        }
                                        powerExemptionManager.getClass().getMethod(
                                                "addToTemporaryAllowList",
                                                String.class, int.class, String.class, long.class)
                                                .invoke(powerExemptionManager, pkg, 0x66, "GOOGLE_C2DM", 2000L);
                                    }
                                }
                            }
                            if ((intent.getFlags() & 0x20) == 0) intent.addFlags(0x20);
                        }
                    } catch (Throwable t) {
                        log(Log.ERROR, TAG, "Failed in AMS broadcast handling: " + t);
                    }
                }
                return chain.proceed();
            });
            installedCount++;
        } catch (Throwable t) {
            logError("ActivityManagerService.broadcastIntent", t);
        }
    }
