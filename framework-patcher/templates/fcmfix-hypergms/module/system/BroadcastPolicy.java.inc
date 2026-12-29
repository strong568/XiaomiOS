    private void hookAurogonImmobulus(ClassLoader cl) {
        try {
            Class<?> aim = Class.forName("com.miui.server.greeze.AurogonImmobulusMode", false, cl);
            try {
                Method m = aim.getDeclaredMethod("removeAurogonAllowList", String.class);
                deoptimize(m);
                hook(m).intercept(chain -> {
                    Object a = chain.getArg(0);
                    if (GMS.equals(a)) {
                        hit("aurRemoveBlock");
                        return null;
                    }
                    return chain.proceed();
                });
                installedCount++;
            } catch (Throwable t) {
                logError("AurogonImmobulusMode#removeAurogonAllowList", t);
            }
        } catch (Throwable t) {
            logError("AurogonImmobulusMode", t);
        }
    }

    private void hookDomesticPolicy(ClassLoader cl) {
        try {
            Method m = Class.forName("com.miui.server.greeze.DomesticPolicyManager", false, cl)
                    .getDeclaredMethod("deferBroadcast", String.class);
            deoptimize(m);
            hook(m).intercept(chain -> {
                hit("deferDomestic");
                return Boolean.FALSE;
            });
            installedCount++;
        } catch (Throwable t) {
            logError("DomesticPolicyManager.deferBroadcast", t);
        }
    }
