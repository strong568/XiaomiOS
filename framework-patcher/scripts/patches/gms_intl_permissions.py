#!/usr/bin/env python3
"""Install international GMS permission/sysconfig XMLs (from pudding
serial/global-style build) into a ROM tree and drop the China-only
cn.google.services.xml. Idempotent."""
import shutil, sys
from pathlib import Path

def main(root):
    root = Path(root)
    tpl = Path(__file__).resolve().parents[2] / "templates" / "gms-intl-permissions" / "product"
    n = 0
    for src in tpl.rglob("*"):
        if src.is_file():
            dst = root / "product" / src.relative_to(tpl)
            dst.parent.mkdir(parents=True, exist_ok=True)
            shutil.copy2(src, dst); n += 1
    for cn in root.rglob("cn.google.services.xml"):
        cn.unlink(); print(f"removed {cn}")
    print(f"gms-intl-permissions: installed {n} files")
    return 0

if __name__ == "__main__":
    sys.exit(main(sys.argv[1] if len(sys.argv) > 1 else "."))
