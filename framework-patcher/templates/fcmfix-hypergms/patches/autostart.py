def apply(root):
    # ---- 6) AutoStartFix：checkReceiverIfRestricted 外层 setResult(false) 会跳过
    #         isRestrictReceiver 内部的 thawUidAsync → 冻结应用拿到“已放行”但投递不进去。
    #         在放行前主动解冻目标 UID（thawUid(IILjava/lang/String;)Z）。----
    asf = root / "app/src/main/java/com/kooritea/fcmfix/xposed/AutoStartFix.java"
    t = asf.read_text()
    anchor = 'printLog("BroadcastQueueModernStubImpl.checkReceiverIfRestricted'
    idx = t.find(anchor)
    assert idx > 0, "AutoStartFix checkReceiverIfRestricted anchor not found"
    line_end = t.find('\n', idx)
    thaw_lines = [
        'try {',
        '    Object appRec = methodHookParam.args[2];',
        '    int calleeUid = ((Integer) XposedHelpers.getObjectField(appRec, "uid")).intValue();',
        '    Class<?> gmiCls = XposedHelpers.findClass("com.miui.server.greeze.GreezeManagerInternal", classLoader);',
        '    Object gmiInst = XposedHelpers.callStaticMethod(gmiCls, "getInstance");',
        '    if (gmiInst != null) {',
        '        XposedHelpers.callMethod(gmiInst, "thawUid", calleeUid, 1000, "broadcast");',
        '        printLog("[thaw] " + target + " uid=" + calleeUid, false);',
        '    }',
        '} catch (Throwable ignored) {',
        '}',
    ]
    thaw_block = ''.join('\n' + ' ' * 20 + ln for ln in thaw_lines)
    t = t[:line_end] + thaw_block + t[line_end:]
    asf.write_text(t)
    print("patched AutoStartFix.java (thaw uid before setResult(false))")

    # 7) Remove two high-volume success logs only. Keep error and thaw diagnostics.
    t = asf.read_text()
    for line in (
        'printLog("[" + intent.getAction() + "]AutoStartManagerServiceStubImpl.isAllowStartService package_name: " + target, true);',
        'printLog("[" + intent.getAction() + "]checkApplicationAutoStart package_name: " + target, true);',
    ):
        assert t.count(line) == 1, line
        t = t.replace(line, '// No per-start diagnostic log in system_server.')
    asf.write_text(t)
