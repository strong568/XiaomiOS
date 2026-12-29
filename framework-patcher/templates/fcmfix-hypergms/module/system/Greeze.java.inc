    private void hookGreeze(ClassLoader cl) {
        try {
            Class<?> cls = Class.forName("com.miui.server.greeze.GreezeManagerService", false, cl);
            try {
                Method mAllow = cls.getDeclaredMethod(
                        "isAllowBroadcast", int.class, String.class, int.class, String.class, String.class);
                Method mGetPkg = cls.getDeclaredMethod("getPackageNameFromUid", int.class);
                mGetPkg.setAccessible(true);
                if (DEOPT_HOT_PATHS) {
                    boolean ok = deoptimize(mAllow);
                    log(Log.INFO, TAG, "deopt Greeze.isAllowBroadcast=" + ok);
                } else {
                    log(Log.INFO, TAG, "skip deopt Greeze.isAllowBroadcast (hot-path deopt disabled)");
                }
                hook(mAllow).intercept(chain -> {
                    Object action = chain.getArg(4);
                    if (C2DM_RECEIVE.equals(action)) {
                        if (!GMS.equals(chain.getArg(1))) return chain.proceed();
                        hit("isAllowBroadcast");
                        return Boolean.TRUE;
                    }
                    if (!(action instanceof String) || !GMS_ACTIONS.contains(action)) {
                        return chain.proceed();
                    }
                    // Only the four GMS lifecycle actions need UID resolution.
                    String callee = null;
                    try {
                        Object uid = chain.getArg(2);
                        if (uid instanceof Integer) {
                            Object res = getInvoker(mGetPkg).invoke(
                                    chain.getThisObject(), new Object[]{uid});
                            if (res instanceof String) callee = (String) res;
                        }
                    } catch (Throwable t) {
                        log(Log.ERROR, TAG, "Failed to get callee package name: " + t);
                    }
                    Object arg3 = chain.getArg(3);
                    if (callee == null && arg3 instanceof String) callee = (String) arg3;
                    if (GMS.equals(callee) || GMS_PERSISTENT.equals(callee)) {
                        hit("isAllowBroadcast");
                        return Boolean.TRUE;
                    }
                    return chain.proceed();
                });
                installedCount++;
            } catch (Throwable t) {
                logError("GreezeManagerService#isAllowBroadcast", t);
            }
            try {
                Method m = cls.getDeclaredMethod("deferBroadcastForMiui", String.class);
                deoptimize(m);
                hook(m).intercept(chain -> {
                    Object a = chain.getArg(0);
                    if (a instanceof String && GMS_ACTIONS.contains(a)) {
                        hit("deferGreeze");
                        return Boolean.FALSE;
                    }
                    return chain.proceed();
                });
                installedCount++;
            } catch (Throwable t) {
                logError("GreezeManagerService#deferBroadcastForMiui", t);
            }
            try {
                Method m;
                try {
                    m = cls.getDeclaredMethod("triggerGMSLimitAction", boolean.class);
                } catch (NoSuchMethodException e) {
                    m = cls.getDeclaredMethod("triggerGMSLimitAction");
                }
                Field fLimitTmp = null;
                try {
                    fLimitTmp = cls.getDeclaredField("mGmsLimitEnabled");
                    fLimitTmp.setAccessible(true);
                } catch (Throwable ignored) {
                }
                final Field fLimit = fLimitTmp;
                deoptimize(m);
                hook(m).intercept(chain -> {
                    hit("triggerLimit");
                    if (fLimit != null) {
                        try {
                            fLimit.setBoolean(chain.getThisObject(), false);
                        } catch (Throwable ignored) {
                        }
                    }
                    if (!chain.getArgs().isEmpty()) {
                        Object[] args = chain.getArgs().toArray();
                        args[0] = Boolean.FALSE;
                        return chain.proceed(args);
                    }
                    return null;
                });
                installedCount++;
            } catch (java.lang.NoSuchMethodException nsme) {
                log(Log.INFO, TAG, "triggerGMSLimitAction not present on this ROM");
            } catch (Throwable t) {
                logError("GreezeManagerService#triggerGMSLimitAction", t);
            }
            try {
                Method m = cls.getDeclaredMethod("updateGmsNetStatus", boolean.class);
                deoptimize(m);
                hook(m).intercept(chain -> {
                    hit("gmsNetStatus");
                    Object[] args = chain.getArgs().toArray();
                    args[0] = Boolean.FALSE;
                    return chain.proceed(args);
                });
                installedCount++;
            } catch (java.lang.NoSuchMethodException nsme) {
                log(Log.INFO, TAG, "updateGmsNetStatus not present on this ROM");
            } catch (Throwable t) {
                logError("GreezeManagerService#updateGmsNetStatus", t);
            }
        } catch (Throwable t) {
            logError("GreezeManagerService", t);
        }
    }
