
    private TextView hypergmsStatus;
    private final Handler hypergmsHandler = new Handler();
    private boolean configLoaded = false;

    private String moduleVersion() {
        try {
            return getPackageManager().getPackageInfo(getPackageName(), 0).versionName;
        } catch (Throwable t) {
            return "";
        }
    }

    private String versionLabel;
    private String hitDetails = "";

    private void initHyperGmsStatusView() {
        hypergmsStatus = findViewById(R.id.hypergms_status);
        versionLabel = moduleVersion();
        hypergmsStatus.setOnClickListener(v -> {
            refreshHyperGmsStatus();
            new AlertDialog.Builder(this)
                    .setTitle("最近保存的 Hook 统计")
                    .setMessage(hitDetails)
                    .setPositiveButton("关闭", null).show();
        });
    }

    @Override
    protected void onStart() {
        super.onStart();
        hypergmsHandler.removeCallbacks(statusRunnable);
        statusRunnable.run();
    }

    @Override
    protected void onStop() {
        active = false;
        hypergmsHandler.removeCallbacks(retryLoad);
        hypergmsHandler.removeCallbacks(statusRunnable);
        super.onStop();
    }

    private final Runnable statusRunnable = new Runnable() {
        @Override
        public void run() {
            refreshHyperGmsStatus();
            hypergmsHandler.postDelayed(this, 2000);
        }
    };

    private static final String[][] SYS_ORDER = {
            { "c2dmAllowlist", "C2DM 广播观测" },
            { "isAllowBroadcast", "广播放行" },
            { "aurRemoveBlock", "Aurogon 移除拦截" },
            { "blacklistRemove", "冻结名单移除" },
            { "deferGreeze", "广播不延迟" },
            { "deferDomestic", "国产拦截绕过" },
            { "whiteListInject", "进程白名单" },
            { "triggerLimit", "GMS限流拦截" },
            { "gmsNetStatus", "GMS网络限制" },
            { "unlockCngms", "系统特性处理" },
            { "useDataWhiteList", "流量白名单检查" },
    };
    private static final String[][] PK_ORDER = {
            { "netdAccept", "保活网链ACCEPT" },
            { "gmsObserver", "闹钟/网络/锁保护" },
            { "dozeWhiteList", "Doze白名单" },
    };

    private JSONObject readSnapshot(String key) {
        try {
            String raw = Settings.Global.getString(getContentResolver(), key);
            return raw == null ? null : new JSONObject(raw);
        } catch (Exception ignored) {
            return null;
        }
    }

    private String registered(JSONObject data, int expected) {
        int n = data == null ? -1 : data.optInt("installed", -1);
        if (n < 0) return "暂无记录";
        if (n == expected) return n + "/" + expected + " ✓";
        return n + " 项（与 OS4 基线不同）";
    }

    private String age(JSONObject data, String key) {
        long ts = data == null ? 0 : data.optLong(key, 0);
        if (ts <= 0) return "暂无记录";
        long delta = System.currentTimeMillis() - ts;
        if (delta < 0) return "请检查系统时间";
        long seconds = delta / 1000;
        if (seconds < 90) return seconds + " 秒前";
        if (seconds < 3600) return seconds / 60 + " 分钟前";
        return seconds / 3600 + " 小时前";
    }

    private void refreshHyperGmsStatus() {
        JSONObject sys = readSnapshot("hypergms_status_sys");
        JSONObject pk = readSnapshot("hypergms_status_pk");
        String summary = "FCMFix × HyperGMS  " + versionLabel + "    查看统计 ›"
                + "\n注册快照    系统 " + registered(sys, 12) + "    省电 " + registered(pk, 3)
                + "\n最近观测到 C2DM 广播    " + age(sys, "c2dm");
        if (!summary.contentEquals(hypergmsStatus.getText())) hypergmsStatus.setText(summary);
        hitDetails = formatHits(sys, SYS_ORDER, "系统")
                + "\n" + formatHits(pk, PK_ORDER, "省电")
                + "\n快照可能来自上次启动。计数为记录的命中次数，未记录的项显示为 0。"
                + "观测到广播不能证明临时豁免成功或通知已送达。";
    }

    private String formatHits(JSONObject data, String[][] order, String label) {
        JSONObject hits = data == null ? null : data.optJSONObject("hits");
        if (hits == null) return label + " · 暂无统计快照\n";
        StringBuilder sb = new StringBuilder(label).append(" · 最近命中 ").append(age(data, "ts")).append("\n");
        for (String[] pair : order) {
            sb.append(pair[1]).append("   ").append(hits.optInt(pair[0], 0)).append("\n");
        }
        return sb.toString();
    }

    private boolean active;
    private XposedService loadedService;
    private int attempts;
    private final Runnable retryLoad = this::reloadConfigNow;

    private boolean canEdit() {
        return active && configLoaded && loadedService != null
                && loadedService == xposedService && appListAdapter != null;
    }

    private void startConfigLoad() {
        if (!active || isDestroyed() || isFinishing()) return;
        attempts = 0;
        reloadConfigNow();
    }

    private void reloadConfigNow() {
        hypergmsHandler.removeCallbacks(retryLoad);
        if (!active || isDestroyed() || isFinishing()) return;
        RecyclerView list = findViewById(R.id.recycler_view);
        configLoaded = false;
        XposedService service = xposedService;
        try {
            if (service != null && loadConfigFromRemotePreferences() && service == xposedService) {
                AppListAdapter next = new AppListAdapter();
                list.setAdapter(next);
                appListAdapter = next;
                loadedService = service;
                configLoaded = true;
            }
        } catch (Exception e) {
            Log.e("FCMFix", "读取配置或创建应用列表失败", e);
            attempts = 30; // 避免反复扫描应用列表，交给用户重试。
        }
        boolean ready = canEdit();
        boolean waiting = !ready && attempts++ < 30;
        list.setVisibility(ready ? View.VISIBLE : View.GONE);
        findViewById(R.id.progress_bar).setVisibility(waiting ? View.VISIBLE : View.GONE);
        findViewById(R.id.retry_config).setVisibility(!ready && !waiting ? View.VISIBLE : View.GONE);
        invalidateOptionsMenu();
        if (waiting) hypergmsHandler.postDelayed(retryLoad, 500);
    }

    @Override
    protected void onDestroy() {
        super.onDestroy();
        hypergmsHandler.removeCallbacksAndMessages(null);
    }
