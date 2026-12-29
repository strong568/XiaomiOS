    private void hookListAppsBlacklist(ClassLoader cl) {
        String blackField = "SYSTEM_BLACK_LIST";
        try {
            Class.forName("com.miui.server.greeze.power.ListAppsManager", false, cl)
                    .getDeclaredField("SYSTEM_BLACK_LIST");
        } catch (Throwable ignored) {
            blackField = "mSystemBlackList";
        }
        hookBlacklistField(cl, "com.miui.server.greeze.power.ListAppsManager",
                blackField, "ListAppsManager." + blackField);
        try {
            Class<?> lam = Class.forName("com.miui.server.greeze.power.ListAppsManager", false, cl);
            Method m = lam.getDeclaredMethod("isInWhiteList", String.class);
            String whiteField = "USE_DATA_WHITE_LIST";
            try {
                lam.getDeclaredField("USE_DATA_WHITE_LIST");
            } catch (Throwable ignored) {
                whiteField = "mUseDataWhiteList";
            }
            Field fUseData = lam.getDeclaredField(whiteField);
            fUseData.setAccessible(true);
            final boolean staticWhite = java.lang.reflect.Modifier.isStatic(fUseData.getModifiers());
            deoptimize(m);
            hook(m).intercept(chain -> {
                try {
                    Object set = fUseData.get(staticWhite ? null : chain.getThisObject());
                    if (set instanceof java.util.Set) {
                        ((java.util.Set<Object>) set).add(GMS);
                        hit("useDataWhiteList");
                    }
                } catch (Throwable ignored) {
                }
                return chain.proceed();
            });
            installedCount++;
        } catch (Throwable t) {
            logError("ListAppsManager#isInWhiteList", t);
        }
    }

    private void hookAwareResource(ClassLoader cl) {
        hookBlacklistField(cl, "com.miui.server.greeze.power.AwareResourceControl",
                "mNoNetworkBlackUids", "AwareResourceControl.mNoNetworkBlackUids");
    }

    private void hookBlacklistField(ClassLoader cl, String clsName, String fieldName, String section) {
        try {
            Class<?> cls = Class.forName(clsName, false, cl);
            Field f = cls.getDeclaredField(fieldName);
            f.setAccessible(true);
            boolean hooked = false;
            for (Constructor<?> ctor : cls.getDeclaredConstructors()) {
                deoptimize(ctor);
                hook(ctor).intercept(chain -> {
                    Object result = chain.proceed();
                    try {
                        Object value = f.get(java.lang.reflect.Modifier.isStatic(f.getModifiers()) ? null : chain.getThisObject());
                        if (value instanceof List) {
                            if (((List<Object>) value).remove(GMS)) hit("blacklistRemove");
                        }
                    } catch (Throwable t) {
                        logError(section, t);
                    }
                    return result;
                });
                hooked = true;
            }
            if (hooked) installedCount++;
        } catch (Throwable t) {
            logError(section, t);
        }
    }

    private void hookProcessPolicy(ClassLoader cl) {
        try {
            Method m = Class.forName("com.android.server.am.ProcessPolicy", false, cl)
                    .getDeclaredMethod("getWhiteList", int.class);
            deoptimize(m);
            hook(m).intercept(chain -> {
                Object result = chain.proceed();
                Object flagObj = chain.getArg(0);
                if (flagObj instanceof Integer && (((Integer) flagObj) & 1) != 0 && result instanceof List) {
                    List<Object> list = (List<Object>) result;
                    boolean changed = false;
                    if (!list.contains(GMS)) {
                        list.add(GMS);
                        changed = true;
                    }
                    if (!list.contains(GMS_PERSISTENT)) {
                        list.add(GMS_PERSISTENT);
                        changed = true;
                    }
                    if (changed) hit("whiteListInject");
                }
                return result;
            });
            installedCount++;
        } catch (Throwable t) {
            logError("ProcessPolicy.getWhiteList", t);
        }
    }
