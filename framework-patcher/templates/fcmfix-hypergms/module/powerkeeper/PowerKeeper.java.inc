    // ================= powerkeeper =================
    private void hookPowerkeeper(ClassLoader cl) {  // OS4: setGmsDnsBlockerState + updateFrameworkGmsNetStatus
        try {
            Class<?> netd = Class.forName("com.miui.powerkeeper.utils.NetdExecutor", false, cl);
            Method m;
            boolean dnsStyle;
            try {
                m = netd.getDeclaredMethod("setGmsDnsBlockerState", int.class, boolean.class);
                dnsStyle = true;
            } catch (NoSuchMethodException e) {
                m = netd.getDeclaredMethod("initGmsChain", String.class, int.class, String.class);
                dnsStyle = false;
            }
            final boolean dnsFlag = dnsStyle;
            deoptimize(m);
            hook(m).intercept(chain -> {
                Object[] args = chain.getArgs().toArray();
                if (dnsFlag) {
                    args[1] = Boolean.FALSE;
                } else {
                    args[2] = "ACCEPT";
                }
                hit("netdAccept");
                return chain.proceed(args);
            });
            installedPkCount++;
        } catch (Throwable t) {
            logError("NetdExecutor.setGmsDnsBlockerState", t);
        }
        try {
            Class<?> obs = Class.forName("com.miui.powerkeeper.utils.GmsObserver", false, cl);
            Method primary;
            boolean fwStyle;
            try {
                primary = obs.getDeclaredMethod("updateFrameworkGmsNetStatus", boolean.class);
                fwStyle = true;
            } catch (NoSuchMethodException e) {
                primary = obs.getDeclaredMethod("updateGmsAlarm", boolean.class);
                fwStyle = false;
            }
            final boolean fwFlag = fwStyle;
            deoptimize(primary);
            hook(primary).intercept(chain -> {
                Object[] args = chain.getArgs().toArray();
                args[0] = Boolean.FALSE;
                hit("gmsObserver");
                return chain.proceed(args);
            });
            installedPkCount++;
            if (!fwFlag) {
                String[] names = {"updateGmsNetWork", "updateGoogleReletivesWakelock"};
                for (String name : names) {
                    try {
                        Method m2 = obs.getDeclaredMethod(name, boolean.class);
                        deoptimize(m2);
                        hook(m2).intercept(chain -> {
                            Object[] args = chain.getArgs().toArray();
                            args[0] = Boolean.FALSE;
                            hit("gmsObserver");
                            return chain.proceed(args);
                        });
                        installedPkCount++;
                    } catch (Throwable t) {
                        logError("GmsObserver." + name, t);
                    }
                }
            }
        } catch (Throwable t) {
            logError("GmsObserver", t);
        }
        try {
            Class<?> helper = Class.forName("com.miui.powerkeeper.provider.GlobalFeatureConfigureHelper", false, cl);
            Method m = helper.getDeclaredMethod("getDozeWhiteListApps", Bundle.class);
            deoptimize(m);
            hook(m).intercept(chain -> {
                Object result = chain.proceed();
                if (result instanceof List) {
                    List<Object> list = (List<Object>) result;
                    if (!list.contains(GMS)) {
                        list.add(GMS);
                        hit("dozeWhiteList");
                    }
                }
                return result;
            });
            installedPkCount++;
        } catch (Throwable t) {
            logError("getDozeWhiteListApps", t);
        }
    }
