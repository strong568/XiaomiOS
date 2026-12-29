import re


def apply(root):
    # ---- 4) PowerkeeperFix 上游空指针补丁（部分 ROM 无 Millet 类）----
    pp = root / "app/src/main/java/com/kooritea/fcmfix/xposed/PowerkeeperFix.java"
    t = pp.read_text()
    def guard(m):
        var = m.group(1)
        return m.group(0) + '\n            if (' + var + ' == null) { printLog("PowerkeeperFix: class not found, skip"); return; }'
    t2 = re.sub(r'Class<\?>\s+(\w+)\s*=\s*XposedHelpers\.findClassIfExists\([^;]+;', guard, t)
    assert t2 != t, "PowerkeeperFix findClassIfExists not found"
    pp.write_text(t2)
    print("patched PowerkeeperFix.java (null guard)")

    # ---- 5) ReconnectManagerFix$7 诊断按钮（GMS Chimera 化后 getWindow 失效，静默化）----
    rm = root / "app/src/main/java/com/kooritea/fcmfix/xposed/ReconnectManagerFix.java"
    t = rm.read_text()
    pat = re.compile(r'(\s*)ViewGroup viewGroup = \(\(Window\)XposedHelpers\.callMethod\(param\.thisObject, "getWindow"\)\)\.getDecorView\(\)\.findViewById\(android\.R\.id\.content\);')
    def repl(m):
        ind = m.group(1)
        return '\n'.join([
            ind + 'ViewGroup viewGroup = null;',
            ind + 'try {',
            ind + '    viewGroup = ((Window)XposedHelpers.callMethod(param.thisObject, "getWindow")).getDecorView().findViewById(android.R.id.content);',
            ind + '} catch (Throwable ignored) {',
            ind + '    return;',
            ind + '}',
        ])
    t2, n = pat.subn(repl, t, count=1)
    assert n == 1, "ReconnectManagerFix getWindow anchor not found"
    rm.write_text(t2)
    print("patched ReconnectManagerFix.java (diagnostics button guard)")
