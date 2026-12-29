def apply(root):
    package = root / "app/src/main/java/com/kooritea/fcmfix"

    # 8) No GMS diagnostics receiver in this scope. Keep one logcat record, no
    # nested log broadcast and no duplicate XposedBridge.log (also logcat).
    mod = package / "xposed/XposedModule.java"
    t = mod.read_text()
    anchor = 'Log.d(TAG, text);'
    assert t.count(anchor) == 1
    mod.write_text(t.replace(anchor, anchor + '\n        if ("android".equals(getSelfPackageName())) return;'))

    # 9) Single-entry cache for repeated BroadcastRecord.intent lookup.
    # Always resolve other fields and inherited or shadowed fields as before.
    helpers = package / "libxposed/XposedHelpers.java"
    t = helpers.read_text()
    anchor = '''public static Object getObjectField(Object obj, String fieldName) {
        try {
            Field field = findField(obj.getClass(), fieldName);'''
    assert t.count(anchor) == 1
    helpers.write_text(t.replace(anchor, '''private static volatile Field cachedIntentField;

    public static Object getObjectField(Object obj, String fieldName) {
        try {
            Class<?> owner = obj.getClass();
            Field field;
            if ("intent".equals(fieldName)) {
                field = cachedIntentField;
                if (field == null || field.getDeclaringClass() != owner) {
                    field = findField(owner, fieldName);
                    if (field.getDeclaringClass() == owner) cachedIntentField = field;
                }
            } else {
                field = findField(owner, fieldName);
            }'''))
