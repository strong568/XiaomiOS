    private void hookSystemConfig(ClassLoader cl) {
        try {
            Class<?> sc = Class.forName("com.android.server.SystemConfig", false, cl);
            Method removeFeature = sc.getDeclaredMethod("removeFeature", String.class);
            removeFeature.setAccessible(true);
            boolean hooked = false;
            for (Constructor<?> ctor : sc.getDeclaredConstructors()) {
                ctor.setAccessible(true);
                deoptimize(ctor);
                hook(ctor).intercept(chain -> {
                    Object result = chain.proceed();
                    Object self = chain.getThisObject();
                    if (self != null) removeCnFlags(removeFeature, self);
                    return result;
                });
                hooked = true;
            }
            for (Method m : sc.getDeclaredMethods()) {
                if ("getAvailableFeatures".equals(m.getName())) {
                    m.setAccessible(true);
                    deoptimize(m);
                    hook(m).intercept(chain -> {
                        Object self = chain.getThisObject();
                        if (self != null) removeCnFlags(removeFeature, self);
                        return chain.proceed();
                    });
                    hooked = true;
                }
            }
            if (hooked) installedCount++;
        } catch (Throwable t) {
            logError("SystemConfig", t);
        }
    }

    private void removeCnFlags(Method removeFeature, Object sc) {
        try {
            removeFeature.invoke(sc, FEATURE_CN_GMS);
            removeFeature.invoke(sc, FEATURE_SERVICES_UPDATER);
            hit("unlockCngms");
        } catch (Throwable t) {
            log(Log.ERROR, TAG, "removeFeature failed: " + t);
        }
    }
