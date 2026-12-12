#!/usr/bin/env python3
import argparse
import concurrent.futures
from datetime import datetime
import os
import re
import subprocess
import tempfile
import zipfile
import xml.etree.ElementTree as ET
from pathlib import Path

ET.register_namespace("android", "http://schemas.android.com/apk/res/android")
ET.register_namespace("xliff", "urn:oasis:names:tc:xliff:document:1.2")

# Các thư mục chứa APK hệ thống trên HyperOS
SCAN_SUBDIRS = [
    "framework",
    "app",
    "priv-app",
    "system/framework",
    "system/app",
    "system/priv-app",
    "product/framework",
    "product/app",
    "product/priv-app",
    "system_ext/framework",
    "system_ext/app",
    "system_ext/priv-app",
    "mi_ext/product/app",
    "mi_ext/product/priv-app",
]

# Bỏ qua các gói Google/3rd-party không cần tạo RRO ngôn ngữ
BLACKLIST_PKGS = (
    "com.google.",
    "com.facebook.",
    "com.netflix.",
    "com.spotify.",
    "com.zhiliaoapp.",
    "com.amazon.",
    "com.microsoft.",
    "com.android.chrome",
    "com.android.vending",
    "com.android.webview",
)

# Chỉ lấy 3 loại tệp chứa văn bản dịch
TARGET_XML_FILES = {"strings.xml", "plurals.xml", "arrays.xml"}

# Tham chiếu tài nguyên nội bộ cần bỏ để tránh lỗi unresolved reference
UNSAFE_REF_RE = re.compile(r"^@(?!android:)[a-zA-Z0-9_.-]+/")

# Khớp thư mục ngôn ngữ chuẩn ISO/BCP-47
ALL_LANG_DIR_RE = re.compile(
    r"^values-(?:([a-z]{2})(?:-r[A-Z]{2})?|(fil|ast|kab|mai|sat)(?:-r[A-Z]{2})?|b\+[a-z]{2,3}(?:\+[A-Za-z0-9]+)*)$"
)

CN_EN_DEFAULT_DIRS = {"values-zh-rCN", "values-en", "values-en-rUS"}


def run_cmd(cmd, timeout=180):
    return subprocess.run(
        cmd, stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True, timeout=timeout
    )


def parse_langs(lang_arg: str):
    cleaned = lang_arg.strip().lower()
    if cleaned == "all":
        return None
    return [x.strip() for x in cleaned.split(",") if x.strip()]


def is_target_lang_dir(dir_name: str, target_langs, keep_cn_en: bool) -> bool:
    if target_langs is None:
        if keep_cn_en and dir_name in CN_EN_DEFAULT_DIRS:
            return False
        return bool(ALL_LANG_DIR_RE.match(dir_name))
    for lang in target_langs:
        if re.match(rf"^values-{re.escape(lang)}(-r[A-Z]{{2}})?$", dir_name):
            return True
        if dir_name.startswith(f"values-b+{lang}+"):
            return True
    return False


def find_system_apks(rom_dir: Path):
    apks = []
    seen = set()
    for part in ("system", "system_ext", "product", "mi_ext"):
        part_root = rom_dir / part
        if not part_root.exists():
            continue
        for sub in SCAN_SUBDIRS:
            target = part_root / sub
            if not target.exists():
                continue
            for apk in target.rglob("*.apk"):
                if "overlay" in apk.parts:
                    continue
                real = apk.resolve()
                if real not in seen:
                    seen.add(real)
                    apks.append(apk)
    return apks


def install_frameworks(rom_dir: Path, apktool_jar: Path, fw_dir: Path):
    """Cài sẵn framework 1 lần duy nhất trước khi chạy đa luồng để tránh xung đột file 1.apk."""
    fw_dir.mkdir(parents=True, exist_ok=True)
    candidates = [
        "framework-res.apk",
        "framework-ext-res.apk",
        "miui-framework.apk",
        "miuisystem.apk",
    ]
    for name in candidates:
        for fw_apk in rom_dir.rglob(name):
            print(f"[INFO] Installing framework for apktool: {fw_apk.name}")
            run_cmd(["java", "-jar", str(apktool_jar), "if", str(fw_apk), "-p", str(fw_dir)], timeout=60)
            break


def get_package_name(aapt2: Path, apk_path: Path):
    res = run_cmd([str(aapt2), "dump", "badging", str(apk_path)], timeout=30)
    if res.returncode != 0:
        return None
    m = re.search(r"package:\s+name='([^']+)'", res.stdout)
    return m.group(1) if m else None


def has_language_config(aapt2: Path, apk_path: Path, target_langs) -> bool:
    res = run_cmd([str(aapt2), "dump", "configurations", str(apk_path)], timeout=30)
    if res.returncode != 0:
        return False
    lines = [line.strip() for line in res.stdout.splitlines() if line.strip()]
    if target_langs is None:
        return any(re.search(r"(^|-)[a-z]{2}(-r[A-Z]{2})?($|-)", l) for l in lines)
    for lang in target_langs:
        pattern = re.compile(rf"(^|-){re.escape(lang)}(-|$)")
        if any(pattern.search(l) for l in lines):
            return True
    return False


def is_unsafe_text(text: str) -> bool:
    if not text:
        return False
    s = text.strip()
    return bool(UNSAFE_REF_RE.match(s)) or s.startswith("?")


def sanitize_xml_file(src_xml: Path, dst_xml: Path) -> int:
    """Lọc bỏ các tham chiếu không hợp lệ và key trùng lặp. Trả về số lượng phần tử hợp lệ."""
    try:
        tree = ET.parse(src_xml)
        root = tree.getroot()
    except ET.ParseError:
        return 0

    new_root = ET.Element("resources")
    seen_names = set()
    valid_count = 0

    for child in list(root):
        tag = child.tag
        if tag not in ("string", "plurals", "string-array", "array"):
            continue
        if child.attrib.get("translatable") == "false":
            continue

        name = child.attrib.get("name")
        if not name or (tag, name) in seen_names:
            continue

        if tag == "string":
            if is_unsafe_text(child.text):
                continue
            full_text = "".join(child.itertext())
            if "%" in full_text and "formatted" not in child.attrib:
                child.set("formatted", "false")
            new_root.append(child)
            seen_names.add((tag, name))
            valid_count += 1

        elif tag in ("plurals", "string-array", "array"):
            items = child.findall("item")
            if len(items) == 0 or any(is_unsafe_text(item.text) for item in items):
                continue
            new_root.append(child)
            seen_names.add((tag, name))
            valid_count += 1

    if valid_count > 0:
        dst_xml.parent.mkdir(parents=True, exist_ok=True)
        ET.ElementTree(new_root).write(dst_xml, encoding="utf-8", xml_declaration=True)
    return valid_count


def get_arsc_size(apk_path: Path) -> int:
    try:
        with zipfile.ZipFile(apk_path, "r") as zf:
            info = zf.getinfo("resources.arsc")
            return info.file_size
    except Exception:
        return 0


def build_single_rro(
    apk_path: Path,
    target_langs,
    lang_tag: str,
    keep_cn_en: bool,
    tools_dir: Path,
    fw_dir: Path,
    out_dir: Path,
):
    aapt2 = tools_dir / "aapt2"
    zipalign = tools_dir / "zipalign"
    apksigner = tools_dir / "apksigner"
    android_jar = tools_dir / "android.jar"
    apktool_jar = tools_dir / "apktool.jar"
    keystore = tools_dir / "rro.jks"

    pkg = get_package_name(aapt2, apk_path)
    if not pkg:
        return ("skip", apk_path.name, "Không đọc được package name")
    if any(pkg.startswith(b) for b in BLACKLIST_PKGS):
        return ("skip", pkg, "Nằm trong danh sách loại trừ")
    if not has_language_config(aapt2, apk_path, target_langs):
        return ("skip", pkg, f"Không có cấu hình ngôn ngữ ({lang_tag})")

    safe_pkg = re.sub(r"[^a-zA-Z0-9_]", "_", pkg)
    overlay_pkg = f"com.hyperos.cn2global.lang.{lang_tag}.{safe_pkg}"
    overlay_apk_name = f"Lang_{lang_tag.upper()}_{safe_pkg}.apk"

    with tempfile.TemporaryDirectory(prefix=f"rro_{safe_pkg}_") as tmp:
        tmp_path = Path(tmp)
        dec_dir = tmp_path / "decoded"
        rro_dir = tmp_path / "rro"
        rro_res = rro_dir / "res"
        flat_dir = tmp_path / "flat"
        flat_dir.mkdir(parents=True, exist_ok=True)

        # 1. Giải nén tài nguyên bằng apktool (dùng chung fw_dir đã cài sẵn)
        dec = run_cmd(
            [
                "java", "-jar", str(apktool_jar),
                "d", "--no-src", "-f",
                "-p", str(fw_dir),
                str(apk_path), "-o", str(dec_dir),
            ],
            timeout=180,
        )
        if dec.returncode != 0:
            err_tail = (dec.stderr or dec.stdout).strip()[-250:]
            return ("fail", pkg, f"apktool d lỗi: {err_tail}")

        # 2. Tìm và lọc các thư mục values-* phù hợp
        res_dir = dec_dir / "res"
        if not res_dir.exists():
            return ("skip", pkg, "Không có thư mục res")

        total_items = 0
        matched_dirs = 0
        for vdir in res_dir.iterdir():
            if not vdir.is_dir() or not is_target_lang_dir(vdir.name, target_langs, keep_cn_en):
                continue
            dir_items = 0
            for xml_name in TARGET_XML_FILES:
                src_xml = vdir / xml_name
                if src_xml.exists():
                    dst_xml = rro_res / vdir.name / xml_name
                    dir_items += sanitize_xml_file(src_xml, dst_xml)
            if dir_items > 0:
                matched_dirs += 1
                total_items += dir_items

        if total_items == 0:
            return ("skip", pkg, f"Không có chuỗi hợp lệ ({lang_tag})")

        # 3. Sinh AndroidManifest.xml (minSdkVersion 24, targetSdkVersion 38)
        version_name = datetime.now().strftime("%Y.%m.%d")
        manifest_path = rro_dir / "AndroidManifest.xml"
        manifest_xml = f"""<?xml version="1.0" encoding="utf-8"?>
<manifest xmlns:android="http://schemas.android.com/apk/res/android"
    package="{overlay_pkg}"
    android:versionCode="17"
    android:versionName="{version_name}">
    <uses-sdk
        android:minSdkVersion="24"
        android:targetSdkVersion="38" />
    <application android:hasCode="false" />
    <overlay
        android:targetPackage="{pkg}"
        android:isStatic="true"
        android:priority="999" />
</manifest>
"""
        manifest_path.write_text(manifest_xml, encoding="utf-8")

        # 4. Biên dịch từng tệp XML sang .flat bằng aapt2 compile
        xml_files = sorted(rro_res.rglob("*.xml"))
        for xf in xml_files:
            c_res = run_cmd([str(aapt2), "compile", str(xf), "-o", str(flat_dir)])
            if c_res.returncode != 0:
                err_tail = (c_res.stderr or c_res.stdout).strip()[-250:]
                return ("fail", pkg, f"aapt2 compile lỗi ({xf.parent.name}/{xf.name}): {err_tail}")

        flat_files = sorted(flat_dir.glob("*.flat"))
        if not flat_files:
            return ("fail", pkg, "Không tạo được tệp .flat sau khi compile")

        # 5. Đóng gói bằng aapt2 link với --no-resource-removal (giữ nguyên values-* không có values/ gốc)
        #    và -0 arsc (giữ resources.arsc không nén cho Android 11+)
        unsigned_apk = tmp_path / "unsigned.apk"
        link_cmd = [
            str(aapt2), "link",
            "-o", str(unsigned_apk),
            "-I", str(android_jar),
            "--manifest", str(manifest_path),
            "--min-sdk-version", "24",
            "--target-sdk-version", "38",
            "--no-resource-removal",
            "--auto-add-overlay",
            "-0", "arsc",
        ] + [str(f) for f in flat_files]

        l_res = run_cmd(link_cmd)
        if l_res.returncode != 0:
            err_tail = (l_res.stderr or l_res.stdout).strip()[-250:]
            return ("fail", pkg, f"aapt2 link lỗi: {err_tail}")

        # Kiểm tra resources.arsc thực sự có dữ liệu
        arsc_size = get_arsc_size(unsigned_apk)
        if arsc_size < 256:
            return ("fail", pkg, f"resources.arsc rỗng ({arsc_size} bytes)")

        # 6. Zipalign (căn chỉnh 4-byte) và ký APK
        aligned_apk = tmp_path / "aligned.apk"
        z_res = run_cmd([str(zipalign), "-f", "-p", "4", str(unsigned_apk), str(aligned_apk)])
        if z_res.returncode != 0:
            err_tail = (z_res.stderr or z_res.stdout).strip()[-250:]
            return ("fail", pkg, f"zipalign lỗi: {err_tail}")

        final_apk = out_dir / overlay_apk_name
        s_res = run_cmd([
            str(apksigner), "sign",
            "--ks", str(keystore),
            "--ks-pass", "pass:android",
            "--key-pass", "pass:android",
            "--out", str(final_apk),
            str(aligned_apk),
        ])
        if s_res.returncode != 0:
            err_tail = (s_res.stderr or s_res.stdout).strip()[-250:]
            return ("fail", pkg, f"apksigner lỗi: {err_tail}")

        # Xóa tệp .idsig dư thừa sinh ra bởi apksigner (nếu có)
        idsig_path = Path(f"{final_apk}.idsig")
        if idsig_path.exists():
            idsig_path.unlink(missing_ok=True)

        apk_kb = final_apk.stat().st_size / 1024
        arsc_kb = arsc_size / 1024
        return (
            "ok",
            pkg,
            f"{matched_dirs} ngôn ngữ, {total_items} chuỗi, arsc {arsc_kb:.1f} KB, apk {apk_kb:.1f} KB -> {overlay_apk_name}",
        )


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--rom-dir", required=True)
    parser.add_argument("--out-dir", required=True)
    parser.add_argument("--lang", default="all")
    parser.add_argument("--keep-cn-en", action="store_true")
    parser.add_argument("--tools-dir", required=True)
    parser.add_argument("--report", required=True)
    args = parser.parse_args()

    rom_dir = Path(args.rom_dir)
    out_dir = Path(args.out_dir)
    tools_dir = Path(args.tools_dir)
    out_dir.mkdir(parents=True, exist_ok=True)

    target_langs = parse_langs(args.lang)
    lang_tag = "all" if target_langs is None else ("multi" if len(target_langs) > 1 else target_langs[0])

    # Cài sẵn framework 1 lần duy nhất trước khi chạy đa luồng
    fw_dir = Path("/tmp/apktool_fw")
    install_frameworks(rom_dir, tools_dir / "apktool.jar", fw_dir)

    apks = find_system_apks(rom_dir)
    print(f"[INFO] Tìm thấy {len(apks)} APK hệ thống. Đang xử lý đa luồng (mode={args.lang})...")

    results = {"ok": [], "skip": [], "fail": []}
    workers = max(2, os.cpu_count() or 4)

    with concurrent.futures.ThreadPoolExecutor(max_workers=workers) as ex:
        futures = [
            ex.submit(build_single_rro, apk, target_langs, lang_tag, args.keep_cn_en, tools_dir, fw_dir, out_dir)
            for apk in apks
        ]
        for fut in concurrent.futures.as_completed(futures):
            status, pkg, msg = fut.result()
            results[status].append((pkg, msg))
            if status in ("ok", "fail"):
                print(f"[{status.upper()}] {pkg}: {msg}")

    report_lines = [
        f"### Kết quả build gói ngôn ngữ RRO (`{args.lang}`)",
        f"- **Giữ tiếng Trung/Anh gốc (chế độ all):** `{args.keep_cn_en}`",
        f"- **Tổng số APK đã quét:** {len(apks)}",
        f"- **Thành công:** {len(results['ok'])} overlay",
        f"- **Bỏ qua:** {len(results['skip'])}",
        f"- **Lỗi:** {len(results['fail'])}",
        "",
        "<details><summary>Danh sách gói RRO đã tạo thành công</summary>",
        "",
    ]
    for pkg, msg in sorted(results["ok"]):
        report_lines.append(f"- `{pkg}`: {msg}")
    report_lines.append("</details>")

    if results["fail"]:
        report_lines += ["", "<details><summary>Danh sách gói gặp lỗi</summary>", ""]
        for pkg, msg in sorted(results["fail"]):
            report_lines.append(f"- `{pkg}`: {msg}")
        report_lines.append("</details>")

    Path(args.report).write_text("\n".join(report_lines), encoding="utf-8")
    print(f"[DONE] Hoàn tất! Thành công: {len(results['ok'])}, Lỗi: {len(results['fail'])}")

    if len(results["ok"]) == 0:
        raise SystemExit("Không tạo được bất kỳ overlay nào!")


if __name__ == "__main__":
    main()
