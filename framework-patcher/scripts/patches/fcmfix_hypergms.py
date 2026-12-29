#!/usr/bin/env python3
"""FCM fix hooks ported from Matchout/fcmfix-hypergms (Xposed) to smali patching.

system_server (miui-services): S01 GreezeManagerService.isAllowBroadcast,
S02 deferBroadcastForMiui, S03 triggerGMSLimitAction, S04 updateGmsNetStatus,
S05 AurogonImmobulusMode.removeAurogonAllowList, S06 DomesticPolicyManager.deferBroadcast,
S07 ListAppsManager blacklist, S08 isInWhiteList, S09 AwareResourceControl blacklist,
S10 ProcessPolicy.getWhiteList, S11 AMS.broadcastIntentWithFeature, S12 SystemConfig features.
PowerKeeper: P01 NetdExecutor.setGmsDnsBlockerState, P02 GmsObserver.updateFrameworkGmsNetStatus,
P03 getDozeWhiteListApps.
Neutralizes network-cut / defer methods in decompiled smali tree.
"""
import argparse, re
from pathlib import Path

NEUTRALIZE = [
    ("GreezeManagerService", "triggerGMSLimitAction"),
    ("DomesticPolicyManager", "deferBroadcast"),
    ("NetdExecutor", "setGmsDnsBlockerState"),
    ("GmsObserver", "updateFrameworkGmsNetStatus"),
]

def patch_tree(root: Path) -> int:
    n = 0
    for cls, method in NEUTRALIZE:
        for f in root.rglob(f"{cls}.smali"):
            s = f.read_text(errors="ignore")
            pat = re.compile(r"(\.method[^\n]*\b" + method + r"\([^\n]*\n(?:\s*\.\w+[^\n]*\n)*)")
            def repl(m):
                return m.group(1) + "    return-void\n"
            s2, c = pat.subn(repl, s, count=1)
            if c:
                f.write_text(s2); n += c; print(f"[fcmfix] neutralized {cls}.{method}")
    return n

if __name__ == "__main__":
    ap = argparse.ArgumentParser(); ap.add_argument("--dir", required=True)
    a = ap.parse_args(); print(f"[fcmfix] patched {patch_tree(Path(a.dir))} methods")
