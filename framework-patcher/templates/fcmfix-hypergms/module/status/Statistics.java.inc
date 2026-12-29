    private void hit(String key) {
        boolean schedule = false;
        synchronized (hits) {
            hits.put(key, hits.getOrDefault(key, 0) + 1);
            lastHitTs = System.currentTimeMillis();
            if ("c2dmAllowlist".equals(key)) lastC2dmTs = lastHitTs;
            if ("hypergms_status_sys".equals(statusKey)) {
                if (!systemReady || flushPending) return;
                flushPending = true;
                schedule = true;
            }
        }
        if (!schedule) {
            // Keep PowerKeeper's existing event-driven write cadence.
            if (System.currentTimeMillis() - lastWriteTs > 10000) writeStatus(false);
            return;
        }
        // Only the first hit per batch submits work, never under the counter lock.
        try {
            if (statusWriter == null) {
                ScheduledThreadPoolExecutor writer = new ScheduledThreadPoolExecutor(1, task -> {
                    Thread thread = new Thread(task, "FCMFix-status");
                    thread.setDaemon(true);
                    return thread;
                });
                writer.setKeepAliveTime(60, TimeUnit.SECONDS);
                writer.allowCoreThreadTimeOut(true);
                statusWriter = writer;
            }
            statusWriter.schedule(() -> writeStatus(false), 10, TimeUnit.SECONDS);
        } catch (RuntimeException e) {
            synchronized (hits) { flushPending = false; }
        }
    }

    private void writeStatus(boolean force) {
        final Map<String, Integer> snapshot;
        final long hitTime, c2dmTime;
        final int registered;
        synchronized (hits) {
            if ("hypergms_status_sys".equals(statusKey)) {
                if (!force) flushPending = false;
            } else {
                long now = System.currentTimeMillis();
                if (!force && now - lastWriteTs < 5000) return;
                lastWriteTs = now;
            }
            snapshot = new LinkedHashMap<>(hits);
            hitTime = lastHitTs;
            c2dmTime = lastC2dmTs;
            registered = installedCurrent;
        }
        try {
            Context ctx = getSysContext();
            if (ctx == null) return;
            StringBuilder sb = new StringBuilder(384).append("{\"installed\":").append(registered)
                    .append(",\"ts\":").append(hitTime)
                    .append(",\"c2dm\":").append(c2dmTime)
                    .append(",\"hits\":{");
            boolean first = true;
            for (Map.Entry<String, Integer> e : snapshot.entrySet()) {
                if (!first) sb.append(',');
                sb.append('"').append(e.getKey()).append("\":").append(e.getValue());
                first = false;
            }
            sb.append("}}");
            Settings.Global.putString(ctx.getContentResolver(), statusKey, sb.toString());
        } catch (Throwable ignored) {
            // Diagnostics must never prevent delivery.
        }
    }

    private Context getSysContext() {
        if (sysContext != null) return sysContext;
        try {
            Class<?> at = Class.forName("android.app.ActivityThread");
            Object thread = at.getMethod("currentActivityThread").invoke(null);
            if (thread != null) {
                Object ctx = at.getMethod("getSystemContext").invoke(thread);
                if (ctx instanceof Context) sysContext = (Context) ctx;
            }
        } catch (Throwable t) {
            log(Log.ERROR, TAG, "getSystemContext failed: " + t);
        }
        return sysContext;
    }

    private void logError(String section, Throwable t) {
        log(Log.ERROR, TAG, "Failed to hook " + section + ": " + t);
    }
