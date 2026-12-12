#!/usr/bin/env python3
import argparse
import concurrent.futures
import os
import re
import shutil
import subprocess
import tempfile
import xml.etree.ElementTree as ET
from pathlib import Path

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

# Tham chiếu tài nguyên nội bộ cần bỏ để aapt2 không báo lỗi unresolved reference
UNSAFE_REF_RE = re.compile(r"^@(?!android:)[a-zA-Z0-9_.-]+/")


def run_cmd(cmd, timeout=180):
    return subprocess.run(
        cmd, stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True, timeout=timeout
    )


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


def get_package_name(aapt2: Path, apk_path: Path):
    res = run_cmd([str(aapt2), "dump", "badging", str(apk_path)], timeout=30)
    if res.returncode != 0:
        return None
    m = re.search(r"package:\s+name='([^']+)'", res.stdout)
    return m.group(1) if m else None


def has_language_config(aapt2: Path, apk_path: Path, lang: str) -> bool:
    res = run_cmd([str(aapt2), "dump", "configurations", str(apk_path)], timeout=30)
    if res.returncode != 0:
        return False
    pattern = re.compile(rf"(^|-){re.escape(lang)}(-|$)")
    for line in res.stdout.splitlines():
        if pattern.search(line.strip()):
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
            # Đảm bảo không lỗi format nếu thiếu formatted="false"
            if child.text and "%" in child.text and "formatted" not in child.attrib:
                child.set("formatted", "false")
            new_root.append(child)
            seen_names.add((tag, name))
            valid_count += 1

        elif tag in ("plurals", "string-array", "array"):
            has_bad = any(is_unsafe_text(item.text) for item in child.findall("item"))
            if has_bad or len(child.findall("item")) == 0:
                continue
            new_root.append(child)
            seen_names.add((tag, name))
            valid_count += 1

    if valid_count > 0:
        dst_xml.parent.mkdir(parents=True, exist_ok=True)
        ET.ElementTree(new_root).write(dst_xml, encoding="utf-8", xml_declaration=True)
    return valid_count


def build_single_rro(apk_path: Path, lang: str, tools_dir: Path, out_dir: Path):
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
    if not has_language_config(aapt2, apk_path, lang):
        return ("skip", pkg, f"Không có cấu hình ngôn ngữ {lang}")

    safe_pkg = re.sub(r"[^a-zA-Z0-9_]", "_", pkg)
    overlay_pkg = f"com.hyperos.cn2global.lang.{lang}.{safe_pkg}"
    overlay_apk_name = f"Lang_{lang.upper()}_{safe_pkg}.apk"

    with tempfile.TemporaryDirectory(prefix=f"rro_{safe_pkg}_") as tmp:
        tmp_path = Path(tmp)
        dec_dir = tmp_path / "decoded"
        rro_dir = tmp_path / "rro"
        rro_res = rro_dir / "res"

        # 1. Giải nén tài nguyên bằng apktool (bỏ qua smali để chạy nhanh)
        dec = run_cmd(
            ["java", "-jar", str(apktool_jar), "d", "--no-src", "-f", str(apk_path), "-o", str(dec_dir)],
            timeout=180,
        )
        if dec.returncode != 0:
            return ("fail", pkg, f"apktool lỗi: {dec.stderr.strip()[:120]}")

        # 2. Tìm và lọc các thư mục values-{lang} (VD: values-vi, values-vi-rVN)
        res_dir = dec_dir / "res"
        if not res_dir.exists():
            return ("skip", pkg, "Không có thư mục res")

        total_items = 0
        lang_dir_re = re.compile(rf"^values-{re.escape(lang)}(-r[A-Z]{{2}})?$")
        for vdir in res_dir.iterdir():
            if not vdir.is_dir() or not lang_dir_re.match(vdir.name):
                continue
            for xml_name in TARGET_XML_FILES:
                src_xml = vdir / xml_name
                if src_xml.exists():
                    dst_xml = rro_res / vdir.name / xml_name
                    total_items += sanitize_xml_file(src_xml, dst_xml)

        if total_items == 0:
            return ("skip", pkg, f"Không có chuỗi hợp lệ trong values-{lang}")

        # 3. Sinh AndroidManifest.xml
        manifest_path = rro_dir / "AndroidManifest.xml"
        manifest_xml = f"""<?xml version="1.0" encoding="utf-8"?>
<manifest xmlns:android="http://schemas.android.com/apk/res/android"
    package="{overlay_pkg}"
    android:versionCode="1"
    android:versionName="1.0">
    <application android:hasCode="false" />
    <overlay
        android:targetPackage="{pkg}"
        android:isStatic="true"
        android:priority="999" />
</manifest>
"""
        manifest_path.write_text(manifest_xml, encoding="utf-8")

        # 4. Biên dịch bằng aapt2
        res_zip = tmp_path / "res.zip"
        c_res = run_cmd([str(aapt2), "compile", "--dir", str(rro_res), "-o", str(res_zip)])
        if c_res.returncode != 0:
            return ("fail", pkg, f"aapt2 compile lỗi: {c_res.stderr.strip()[:120]}")

        unsigned_apk = tmp_path / "unsigned.apk"
        l_res = run_cmd([
            str(aapt2), "link",
            "-o", str(unsigned_apk),
            "-I", str(android_jar),
            "--manifest", str(manifest_path),
            str(res_zip),
            "--auto-add-overlay",
        ])
        if l_res.returncode != 0:
            return ("fail", pkg, f"aapt2 link lỗi: {l_res.stderr.strip()[:120]}")

        # 5. Zipalign và ký APK
        aligned_apk = tmp_path / "aligned.apk"
        run_cmd([str(zipalign), "-f", "4", str(unsigned_apk), str(aligned_apk)])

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
            return ("fail", pkg, f"apksigner lỗi: {s_res.stderr.strip()[:120]}")

        return ("ok", pkg, f"{total_items} chuỗi -> {overlay_apk_name}")


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--rom-dir", required=True)
    parser.add_argument("--out-dir", required=True)
    parser.add_argument("--lang", default="vi")
    parser.add_argument("--tools-dir", required=True)
    parser.add_argument("--report", required=True)
    args = parser.parse_args()

    rom_dir = Path(args.rom_dir)
    out_dir = Path(args.out_dir)
    tools_dir = Path(args.tools_dir)
    out_dir.mkdir(parents=True, exist_ok=True)

    apks = find_system_apks(rom_dir)
    print(f"[INFO] Tìm thấy {len(apks)} APK hệ thống. Đang xử lý đa luồng...")

    results = {"ok": [], "skip": [], "fail": []}
    workers = max(2, os.cpu_count() or 4)

    with concurrent.futures.ThreadPoolExecutor(max_workers=workers) as ex:
        futures = [
            ex.submit(build_single_rro, apk, args.lang, tools_dir, out_dir)
            for apk in apks
        ]
        for fut in concurrent.futures.as_completed(futures):
            status, pkg, msg = fut.result()
            results[status].append((pkg, msg))
            if status in ("ok", "fail"):
                print(f"[{status.upper()}] {pkg}: {msg}")

    # Xuất báo cáo Release
    report_lines = [
        f"### Kết quả build gói ngôn ngữ RRO (`{args.lang}`)",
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
      
