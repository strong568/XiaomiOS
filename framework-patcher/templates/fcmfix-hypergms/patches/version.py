import os
import re


def apply(root):
    # ---- 1) 版本号提升（环境变量注入，不硬编码）----
    vc = os.environ.get("MODULE_VERSION_CODE", "").strip()
    vn = os.environ.get("MODULE_VERSION_NAME", "").strip()
    assert vc and vn, "MODULE_VERSION_CODE / MODULE_VERSION_NAME not set"
    bg = root / "app/build.gradle"
    t = bg.read_text()
    t2, n = re.subn(r'versionCode\s+\d+', f'versionCode {vc}', t, count=1)
    assert n == 1, "versionCode anchor not found"
    t = t2
    t2, n = re.subn(r'versionName\s+"[^"]*"', f'versionName "{vn}"', t, count=1)
    assert n == 1, "versionName anchor not found"
    bg.write_text(t2)
    print(f"patched app/build.gradle: versionCode={vc} versionName={vn}")
