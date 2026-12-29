#!/usr/bin/env python3
"""Unified Signature Verification Bypass (CorePatch) for MIUI / HyperOS Android 12-17+."""

from __future__ import annotations

import argparse
import re
import sys
from pathlib import Path

from smali_utils import (
    find_smali_file,
    find_smali_files_containing,
    force_method_return_const,
    force_method_return_void,
    force_move_result_after_invoke,
    insert_line_before_all,
)


def _patch_strict_jar_file(file_path: Path) -> int:
    """Bypass StrictJarFile.<init> signature enforcement without corrupting registers."""
    lines = file_path.read_text(encoding="utf-8", errors="ignore").splitlines()
    changed = 0
    for i, line in enumerate(lines):
        if "->findEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;" in line:
            # Look ahead for if-eqz / if-nez guarding manifest verification
            for k in range(1, 12):
                if i + k >= len(lines):
                    break
                st = lines[i + k].strip()
                m = re.match(r"^if-eqz\s+([vp]\d+),\s*(:cond_[0-9a-zA-Z_]+)$", st)
                if m:
                    indent = re.match(r"^\s*", lines[i + k]).group(0)
                    lines[i + k] = f"{indent}goto {m.group(2)}"
                    changed += 1
                    break
                if st.startswith("goto :cond_"):
                    break
    if changed:
        file_path.write_text("\n".join(lines) + "\n", encoding="utf-8")
    return changed


def _patch_reconcile_clinit(file_path: Path) -> int:
    """Flip ALLOW_NON_PRELOADS_SYSTEM_SHAREDUIDS from false (0x0) to true (0x1) in <clinit>."""
    lines = file_path.read_text(encoding="utf-8", errors="ignore").splitlines()
    in_clinit = False
    changed = 0
    for i, line in enumerate(lines):
        st = line.strip()
        if st.startswith(".method ") and "<clinit>()V" in st:
            in_clinit = True
        elif st.startswith(".end method"):
            in_clinit = False
        elif in_clinit:
            m = re.match(r"^const/4\s+([vp]\d+),\s*0x0$", st)
            if m:
                indent = re.match(r"^\s*", line).group(0)
                lines[i] = f"{indent}const/4 {m.group(1)}, 0x1"
                changed += 1
                break
    if changed:
        file_path.write_text("\n".join(lines) + "\n", encoding="utf-8")
    return changed


def _patch_shared_user_guard(file_path: Path, anchor: str, force_val: int) -> int:
    """Force the branch register near an anchor string/invoke to `force_val`."""
    lines = file_path.read_text(encoding="utf-8", errors="ignore").splitlines()
    changed = 0
    for i, line in enumerate(lines):
        if anchor not in line:
            continue
        # Search backward or forward up to 15 lines for if-eqz / if-nez
        for delta in list(range(1, 15)) + list(range(-1, -15, -1)):
            idx = i + delta
            if idx < 0 or idx >= len(lines):
                continue
            st = lines[idx].strip()
            m = re.match(r"^if-(?:eq|ne)z\s+([vp]\d+),\s*:", st)
            if m:
                reg = m.group(1)
                indent = re.match(r"^\s*", lines[idx]).group(0)
                const_line = f"{indent}const/4 {reg}, 0x{force_val:x}"
                prev_nonblank = ""
                for j in range(idx - 1, max(-1, idx - 4), -1):
                    if lines[j].strip():
                        prev_nonblank = lines[j].strip()
                        break
                if prev_nonblank != const_line.strip():
                    lines.insert(idx, const_line)
                    changed += 1
                break
        if changed:
            break
    if changed:
        file_path.write_text("\n".join(lines) + "\n", encoding="utf-8")
    return changed


def _force_invoke_last_arg_const(
    file_path: Path,
    invoke_substr: str,
    required_param_suffix: str,
    const_val: int,
) -> int:
    """Register-agnostically force the last argument register of matching invoke-* calls to const_val."""
    lines = file_path.read_text(encoding="utf-8", errors="ignore").splitlines()
    out: list[str] = []
    changed = 0

    for line in lines:
        st = line.strip()
        if invoke_substr in st and st.startswith("invoke-"):
            # Verify parameter list ends with expected type (e.g. 'I)' or 'Z)')
            sig_m = re.search(r"->[^(]+\([^)]*\)", st)
            if not sig_m or not sig_m.group(0).endswith(required_param_suffix):
                out.append(line)
                continue

            reg = None
            m_list = re.match(r"^invoke-[a-z-]+(?:/[a-z]+)?\s+\{([^}]*)\}", st)
            if m_list:
                body = m_list.group(1).strip()
                if ".." in body:
                    reg = body.split("..")[-1].strip()
                elif body:
                    reg = body.split(",")[-1].strip()

            if reg and re.match(r"^[vp]\d+$", reg):
                reg_num = int(reg[1:])
                opcode = "const/4" if reg_num < 16 and -8 <= const_val <= 7 else "const/16"
                const_line = f"{opcode} {reg}, 0x{const_val:x}"
                prev_nonblank = ""
                for prev in reversed(out):
                    if prev.strip():
                        prev_nonblank = prev.strip()
                        break
                if prev_nonblank != const_line:
                    indent = re.match(r"^\s*", line).group(0)
                    out.append(f"{indent}{const_line}")
                    changed += 1
        out.append(line)

    if changed:
        file_path.write_text("\n".join(out) + "\n", encoding="utf-8")
    return changed


def patch_framework(decompile_dir: Path, api: int, mode: str = "corepatch") -> int:
    total = 0
    print(f"[INFO] [SignatureBypass] Patching framework.jar (API {api}, mode={mode})...")

    if mode == "corepatch":
        # 1. ApkSignatureVerifier (register-agnostic last-arg forcing on verifyFull Z)
        f = find_smali_file(decompile_dir, "android/util/apk/ApkSignatureVerifier.smali")
        if f:
            total += force_method_return_const(f, "getMinimumSignatureSchemeVersionForTargetSdk", 0)
            for verify_fn in (
                "ApkSignatureVerifier;->verifyV1Signature",
                "ApkSignatureVerifier;->verifyV2Signature",
                "ApkSignatureVerifier;->verifyV3Signature",
                "ApkSignatureVerifier;->verifyV3AndBelowSignatures",
            ):
                total += _force_invoke_last_arg_const(f, verify_fn, "Z)", 0)
        else:
            print("[WARN] ApkSignatureVerifier.smali not found")

        # 2. V2 / V3 / SigningBlock digest checks (register-agnostic!)
        for rel in (
            "android/util/apk/ApkSignatureSchemeV2Verifier.smali",
            "android/util/apk/ApkSignatureSchemeV3Verifier.smali",
            "android/util/apk/ApkSigningBlockUtils.smali",
        ):
            f = find_smali_file(decompile_dir, rel)
            if f:
                total += force_move_result_after_invoke(f, "Ljava/security/MessageDigest;->isEqual([B[B)Z", 1)

    # 3. StrictJarVerifier & StrictJarFile (required for both corepatch & apk_protection_remove)
    f = find_smali_file(decompile_dir, "android/util/jar/StrictJarVerifier.smali")
    if f:
        total += force_method_return_const(f, "verifyMessageDigest", 1)

    f = find_smali_file(decompile_dir, "android/util/jar/StrictJarFile.smali")
    if f:
        total += _patch_strict_jar_file(f)

    # 4. SigningDetails & PackageParser$SigningDetails
    for rel in (
        "android/content/pm/SigningDetails.smali",
        "android/content/pm/PackageParser$SigningDetails.smali",
    ):
        f = find_smali_file(decompile_dir, rel)
        if f:
            total += force_method_return_const(f, "checkCapability", 1)
            total += force_method_return_const(f, "checkCapabilityRecover", 1)
            total += force_method_return_const(f, "hasAncestorOrSelf", 1)

    # 5. PackageParser & ParsingPackageUtils
    f = find_smali_file(decompile_dir, "android/content/pm/PackageParser.smali")
    if f:
        if mode == "corepatch":
            total += _force_invoke_last_arg_const(
                f,
                "ApkSignatureVerifier;->unsafeGetCertsWithoutVerification(",
                "I)",
                1,
            )
        total += _patch_shared_user_guard(f, "<manifest> specifies bad sharedUserId name", 1)

    if mode == "corepatch":
        f = find_smali_file(decompile_dir, "android/content/pm/PackageParser$PackageParserException.smali")
        if f:
            total += insert_line_before_all(
                f,
                "iput p1, p0, Landroid/content/pm/PackageParser$PackageParserException;->error:I",
                "const/4 p1, 0x0",
            )

    for rel in (
        "com/android/internal/pm/pkg/parsing/ParsingPackageUtils.smali",
        "android/content/pm/parsing/ParsingPackageUtils.smali",
    ):
        f = find_smali_file(decompile_dir, rel)
        if f:
            total += _patch_shared_user_guard(f, "<manifest> specifies bad sharedUserId name", 0)

    # 6. Android 13 (API <= 33): allow hidden API whitelist check (from PenguinOS COREPATCH a13)
    if mode == "corepatch" and api <= 33:
        for f in find_smali_files_containing(decompile_dir, " isPackageWhitelistedForHiddenApis("):
            total += force_method_return_const(f, "isPackageWhitelistedForHiddenApis", 1)

    print(f"[INFO] [SignatureBypass] framework.jar complete ({total} edits)")
    return total


def patch_services(decompile_dir: Path, api: int, mode: str = "corepatch") -> int:
    total = 0
    print(f"[INFO] [SignatureBypass] Patching services.jar (API {api}, mode={mode})...")

    if mode == "corepatch":
        # 1. PackageManagerServiceUtils + checkDowngrade across all com/android/server/pm/ classes
        pm_patched: set[Path] = set()
        f = find_smali_file(decompile_dir, "com/android/server/pm/PackageManagerServiceUtils.smali")
        if f:
            total += force_method_return_void(f, "checkDowngrade")
            total += force_method_return_const(f, "verifySignatures", 0)
            total += force_method_return_const(f, "matchSignaturesCompat", 1)
            pm_patched.add(f.resolve())
        else:
            print("[WARN] PackageManagerServiceUtils.smali not found")

        for hit in find_smali_files_containing(decompile_dir, " checkDowngrade("):
            norm = str(hit).replace("\\", "/")
            if "/com/android/server/pm/" in norm and hit.resolve() not in pm_patched:
                total += force_method_return_void(hit, "checkDowngrade")
                pm_patched.add(hit.resolve())

        # 2. KeySetManagerService.shouldCheckUpgradeKeySetLocked
        f = find_smali_file(decompile_dir, "com/android/server/pm/KeySetManagerService.smali")
        if not f:
            hits = find_smali_files_containing(decompile_dir, "shouldCheckUpgradeKeySetLocked(")
            f = hits[0] if hits else None
        if f:
            total += force_method_return_const(f, "shouldCheckUpgradeKeySetLocked", 0)

    # 3. ReconcilePackageUtils.<clinit> (Android 13-17) — allows modified system/sharedUid apps inside ROM
    f = find_smali_file(decompile_dir, "com/android/server/pm/ReconcilePackageUtils.smali")
    if f:
        total += _patch_reconcile_clinit(f)

    # 4. InstallPackageHelper / PackageManagerService shared-user guard (Android 12-17)
    iph = find_smali_file(decompile_dir, "com/android/server/pm/InstallPackageHelper.smali")
    if not iph:
        hits = find_smali_files_containing(decompile_dir, "->isLeavingSharedUser()Z")
        iph = hits[0] if hits else None
    if iph:
        total += _patch_shared_user_guard(iph, "->isLeavingSharedUser()Z", 1)

    # 5. Android 13 (API <= 33): bypass AndroidPackage.isPersistent() check in pm/ (register-agnostic)
    if mode == "corepatch" and api <= 33:
        for hit in find_smali_files_containing(decompile_dir, "AndroidPackage;->isPersistent()Z"):
            norm = str(hit).replace("\\", "/")
            if "/com/android/server/pm/" in norm:
                total += force_move_result_after_invoke(hit, "AndroidPackage;->isPersistent()Z", 0)

    print(f"[INFO] [SignatureBypass] services.jar complete ({total} edits)")
    return total


def patch_miui_services(decompile_dir: Path, api: int, mode: str = "corepatch") -> int:
    total = 0
    print(f"[INFO] [SignatureBypass] Patching miui-services.jar (API {api}, mode={mode})...")

    methods = (
        ("verifyIsolationViolation", "canBeUpdate", "checkSystemSelfProtection")
        if mode == "corepatch"
        else ("checkSystemSelfProtection",)
    )
    for method in methods:
        for f in find_smali_files_containing(decompile_dir, f" {method}("):
            total += force_method_return_void(f, method)

    print(f"[INFO] [SignatureBypass] miui-services.jar complete ({total} edits)")
    return total


def main() -> int:
    parser = argparse.ArgumentParser(description="MIUI/HyperOS A12-A17+ Signature Verification Bypass")
    parser.add_argument("--target", required=True, choices=["framework", "services", "miui-services"])
    parser.add_argument("--dir", required=True, type=Path)
    parser.add_argument("--api", type=int, default=35)
    parser.add_argument("--mode", choices=["corepatch", "apk_protection_remove"], default="corepatch")
    args = parser.parse_args()

    if not args.dir.is_dir():
        print(f"[ERROR] Decompile directory not found: {args.dir}", file=sys.stderr)
        return 1

    if args.target == "framework":
        patch_framework(args.dir, args.api, mode=args.mode)
    elif args.target == "services":
        patch_services(args.dir, args.api, mode=args.mode)
    elif args.target == "miui-services":
        patch_miui_services(args.dir, args.api, mode=args.mode)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
