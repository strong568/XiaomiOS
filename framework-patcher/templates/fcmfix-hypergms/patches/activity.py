def apply(root, project):
    # ---- 3) MainActivity：注入中文状态卡 + 系统侧观测显示 + 配置补丁 ----
    p = root / "app/src/main/java/com/kooritea/fcmfix/MainActivity.java"
    t = p.read_text()
    assert t.count("package com.kooritea.fcmfix;") == 1
    t = t.replace("package com.kooritea.fcmfix;",
                  "package com.kooritea.fcmfix;\nimport android.provider.Settings;")

    anchor1 = "JSONObject config = new JSONObject();"
    assert t.count(anchor1) == 1, "field anchor not found"
    idx = t.index(anchor1) + len(anchor1)
    status_block = (project / "module/MainActivityStatus.java.inc").read_text(encoding="utf-8")
    t = t[:idx] + status_block + t[idx:]

    # 3b–3g：精确匹配单个修改点，避免缩进导致静默跳过。
    def replace_once(old, new):
        nonlocal t
        if t.count(old) != 1:
            raise RuntimeError("MainActivity anchor changed: " + old[:90])
        t = t.replace(old, new, 1)

    def change_block(start, end, new):
        if t.count(start) != 1 or t.count(end) != 1:
            raise RuntimeError("MainActivity block changed: " + start)
        i = t.index(start)
        replace_once(t[i:t.index(end, i)], new)

    replace_once("private static XposedService xposedService;", "private static volatile XposedService xposedService;")
    replace_once("setContentView(R.layout.activity_main);", '''setContentView(R.layout.activity_main);
        initHyperGmsStatusView();
        findViewById(R.id.retry_config).setOnClickListener(v -> startConfigLoad());''')
    change_block("new Handler().postDelayed(() -> {", "}, 1000);", "")
    replace_once("}, 1000);", "// onResume 负责启动有界重试。")
    replace_once("public boolean onCreateOptionsMenu (Menu menu){", '''protected void onResume() {
        super.onResume();
        active = true;
        startConfigLoad();
    }

    @Override
    public boolean onCreateOptionsMenu (Menu menu){''')

    # 服务回调与界面状态都在主线程处理。晚绑定不依赖轮询是否已结束。
    change_block("xposedService = service;", "public void onServiceDied", '''runOnUiThread(() -> {
                        xposedService = service;
                        if (loadedService != service || !configLoaded) startConfigLoad();
                    });
                }

                @Override
                ''')
    replace_once('''if (xposedService == service) {
                        xposedService = null;
                    }''', '''runOnUiThread(() -> {
                        if (xposedService == service) {
                            xposedService = null;
                            configLoaded = false;
                            startConfigLoad();
                        }
                    });''')

    # 完整读取后再发布快照。保留 Patch I 的空名单保护，禁止未加载时写入。
    change_block("private void loadConfigFromRemotePreferences()", "private class AppInfo", '''private boolean loadConfigFromRemotePreferences() throws JSONException {
        ensureDefaultConfigValues();
        SharedPreferences pref = getRemotePreferencesOrNull();
        if (pref == null) return false;
        Set<String> next = new HashSet<>(pref.getStringSet("allowList", new HashSet<>()));
        JSONObject snapshot = new JSONObject();
        snapshot.put("allowList", new JSONArray(next));
        snapshot.put("disableAutoCleanNotification", pref.getBoolean("disableAutoCleanNotification", false));
        snapshot.put("includeIceBoxDisableApp", pref.getBoolean("includeIceBoxDisableApp", false));
        snapshot.put("noResponseNotification", pref.getBoolean("noResponseNotification", false));
        allowList = next;
        config = snapshot;
        return true;
    }

    ''')

    # 保存时只修改候选副本。失败保留上次确认的界面和配置，允许主动清空最后一项。
    change_block("private void addAppInAllowList(", "boolean saved = pref.edit()", '''private boolean saveConfig(Set<String> selected, String toggle) {
        if (!canEdit()) return false;
        ensureDefaultConfigValues();
        try {
            SharedPreferences pref = getRemotePreferencesOrNull();
            if (pref == null) throw new IllegalStateException("配置服务未连接");
            JSONObject next = new JSONObject(config.toString());
            if (toggle != null) next.put(toggle, !next.getBoolean(toggle));
            next.put("allowList", new JSONArray(selected));
            ''')
    replace_once('.putStringSet("allowList", new HashSet<>(this.allowList))',
                 '.putStringSet("allowList", new HashSet<>(selected))')
    for key in ("disableAutoCleanNotification", "includeIceBoxDisableApp", "noResponseNotification"):
        replace_once('.putBoolean("' + key + '", this.config.getBoolean("' + key + '"))',
                     '.putBoolean("' + key + '", next.getBoolean("' + key + '"))')
    change_block('this.sendBroadcast(new Intent("com.kooritea.fcmfix.update.config"));', 'protected void onResume()', '''config = next;
            allowList = selected;
        } catch (Exception e) {
            Log.e("FCMFix", "保存失败", e);
            new AlertDialog.Builder(this).setTitle("保存失败，已保留原设置")
                    .setMessage(e.getMessage()).setPositiveButton("关闭", null).show();
            return false;
        }
        try {
            sendBroadcast(new Intent("com.kooritea.fcmfix.update.config"));
        } catch (RuntimeException e) {
            Log.e("FCMFix", "配置已保存，刷新通知发送失败", e);
            android.widget.Toast.makeText(this, "配置已保存，通知模块刷新失败", android.widget.Toast.LENGTH_LONG).show();
        }
        for (AppInfo app : appListAdapter.mAppList) app.isAllow = selected.contains(app.packageName);
        appListAdapter.notifyDataSetChanged();
        invalidateOptionsMenu();
        return true;
    }

    @Override
    ''')
    change_block("AppInfo appInfo = mAppList.get(position);\n                if(appInfo.isAllow){", "return holder;", '''if (!canEdit() || position == RecyclerView.NO_POSITION || appListAdapter != this) return;
                AppInfo appInfo = mAppList.get(position);
                Set<String> selected = new HashSet<>(allowList);
                if (!selected.remove(appInfo.packageName)) selected.add(appInfo.packageName);
                saveConfig(selected, null);
            });
            ''')
    replace_once("MenuItem item = menu.getItem(i);", '''MenuItem item = menu.getItem(i);
            if (item.isCheckable() || "全选包含 FCM 的应用".equals(item.getTitle())) {
                item.setEnabled(canEdit());
            }''')
    change_block("for(AppInfo appInfo : appListAdapter.mAppList){", 'if("打开FCM Diagnostics".equals(item.getTitle()))', '''if (!canEdit()) return true;
                    Set<String> selected = new HashSet<>(allowList);
                    for (AppInfo app : appListAdapter.mAppList) {
                        if (app.includeFcm) selected.add(app.packageName);
                    }
                    if (!selected.equals(allowList)) saveConfig(selected, null);
                    return true;
                });
            }
            ''')
    for key in ("disableAutoCleanNotification", "includeIceBoxDisableApp", "noResponseNotification"):
        replace_once('''try {
                this.config.put("''' + key + '''", !menuItem.isChecked());
                this.updateConfig();
            } catch (JSONException e) {
                Log.e("onOptionsItemSelected",e.toString());
            }''', 'saveConfig(new HashSet<>(allowList), "' + key + '");')
    assert t.count("boolean saved = pref.edit()") == 1
    assert t.count("configLoaded = true;") == 1
    assert "this.updateConfig();" not in t

    p.write_text(t)
    print("patched MainActivity.java")
