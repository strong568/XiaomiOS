#!/usr/bin/env bash

# ========================================================
# Thiết lập thư mục gốc & nạp hàm / PATH
# ========================================================
work_dir=$(pwd)
tools_dir="${work_dir}/bin/$(uname)/$(uname -m)"
export PATH="${tools_dir}:$PATH"

if [ -f "$work_dir/functions.sh" ]; then
    source "$work_dir/functions.sh"
else
    repack() { echo "[REPACK] - $*"; }
    upload() { echo "[UPLOAD] - $*"; }
fi

# ========================================================
# Đọc các thông số thiết bị từ file tạm
# ========================================================
os_type=$(cat "$work_dir/bin/ddevice/os_type.txt" 2>/dev/null || echo "")
base_rom_code=$(cat "$work_dir/bin/ddevice/base_rom_code.txt" 2>/dev/null || echo "")
androidVER=$(cat "$work_dir/bin/ddevice/androidver.txt" 2>/dev/null || echo "")
rom_os=$(cat "$work_dir/bin/ddevice/rom_os.txt" 2>/dev/null || echo "")
regionTYPE=$(cat "$work_dir/bin/ddevice/device_type.txt" 2>/dev/null || echo "")
baserom_type=$(cat "$work_dir/bin/ddevice/romtype.txt" 2>/dev/null || echo "")

# Ưu tiên lấy Codename chuẩn viết thường (peridot)
device_f=$(cat "$work_dir/bin/ddevice/device_f.txt" 2>/dev/null || echo "")
if [[ -z "$device_f" || "$device_f" == "missing" || "$device_f" == "miproduct" ]]; then
    device_f=$(cat "$work_dir/bin/ddevice/device_code.txt" 2>/dev/null || echo "peridot")
fi
device_lower=$(echo "$device_f" | tr '[:upper:]' '[:lower:]')

if [[ -f "$work_dir/Version" ]]; then
    polyxver="$(cat "$work_dir/Version")"
else
    polyxver="1.0"
fi

if [[ "$base_rom_code" == OS* ]]; then
    true_os="HyperOS"
else
    true_os="MIUI"
fi
os_type="${os_type:-$true_os}"

target_out_dir="$work_dir/out/${os_type}_${device_lower}_${base_rom_code}"
mkdir -p "$target_out_dir/images/"

# ========================================================
# Nén super.img bằng zstd
# ========================================================
repack "Compressing super.img"
if [ -f "$work_dir/build/baserom/images/super.img" ]; then
    zstd --rm "$work_dir/build/baserom/images/super.img" -o "$work_dir/build/baserom/images/super.img.zst" > /dev/null 2>&1
elif [ -f "$work_dir/build/baserom/super.img" ]; then
    zstd --rm "$work_dir/build/baserom/super.img" -o "$work_dir/build/baserom/images/super.img.zst" > /dev/null 2>&1
fi

# ========================================================
# Gom file ảnh hệ thống & flash scripts
# ========================================================
repack "Generating flashing script"
if [[ "${baserom_type}" == 'payload' ]]; then
    mv -f "$work_dir/build/baserom/images/super.img.zst" "$target_out_dir/" 2>/dev/null || true
    mv -f "$work_dir/build/baserom/images/"*.img "$target_out_dir/images/" 2>/dev/null || true
elif [[ "${baserom_type}" == 'br' ]]; then
    mv -f "$work_dir/build/baserom/firmware-update/"* "$target_out_dir/images/" 2>/dev/null || true
    mv -f "$work_dir/build/baserom/images/super.img.zst" "$target_out_dir/" 2>/dev/null || true
else
    mv -f "$work_dir/build/baserom/images/super.img.zst" "$target_out_dir/" 2>/dev/null || true
    find "$work_dir/build/baserom/" -maxdepth 2 -type f -name "*.img" -exec mv -f {} "$target_out_dir/images/" \; 2>/dev/null || true
fi

# Sao chép flash scripts từ bin
if [ -d "$work_dir/bin/script2flash/META-INF" ]; then
    cp -rf "$work_dir/bin/script2flash/META-INF" "$target_out_dir/"
fi
cp -rf "$work_dir/bin/script2flash/"*.bat "$target_out_dir/" 2>/dev/null || true
cp -rf "$work_dir/bin/script2flash/"*.sh "$target_out_dir/" 2>/dev/null || true
cp -rf "$work_dir/bin/script2flash/cust.img" "$target_out_dir/images/" 2>/dev/null || true

mkdir -p "$target_out_dir/META-INF/Data"
echo "$device_lower" > "$target_out_dir/META-INF/Data/DeviceCode"
repack "Done"

# ========================================================
# Chuẩn hóa tên file xuất xưởng, Tính MD5 & Đóng gói ZIP
# ========================================================
find "$target_out_dir" -exec touch {} + 2>/dev/null || true

current_date=$(date +"%Y%m%d")
rom_code="$base_rom_code"
[ "$rom_code" = "Unknown" ] && rom_code=$(echo "$baserom" | grep -oE "OS[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+" | head -1)
[ -z "$rom_code" ] && rom_code="$base_rom_code"

# Tiền tố tên file dựa theo loại ROM
if [[ "$baserom" == *"xiaomi.eu"* ]]; then
    base_prefix="XiaomiOS_xiaomi.eu_${device_lower}_${rom_code}"
else
    base_prefix="XiaomiOS_${device_lower}_${rom_code}"
fi

temp_zip_name="${base_prefix}_temp.zip"

repack "Packing temporary ZIP to calculate checksum..."
pushd "$target_out_dir" > /dev/null || exit 1
zip -r "../${temp_zip_name}" ./*
popd > /dev/null || exit 1

# Dọn dẹp thư mục staging
rm -rf "$target_out_dir"

# Tính mã MD5 của file ROM vừa build xong và cắt lấy 10 ký tự cuối
repack "Calculating MD5 checksum of modded ROM..."
full_md5=$(md5sum "$work_dir/out/${temp_zip_name}" | awk '{print $1}')
md5="${full_md5: -10}"

# Đặt tên chính thức
final_zip_name="${base_prefix}_mod_${md5}_${current_date}.zip"
mv -f "$work_dir/out/${temp_zip_name}" "$work_dir/out/${final_zip_name}"

output_file="$work_dir/out/$final_zip_name"
repack "Build completed"
repack "Full MD5 : $full_md5"
repack "MD5 (10-last) : $md5"
repack "Output   : $output_file"

mkdir -p "$work_dir/bin/ddevice"
echo "$final_zip_name" > "$work_dir/bin/ddevice/output_zip.txt"

# Reset file URL
> "$work_dir/bin/ddevice/output_url.txt"

# ========================================================
# 1. Tải lên Pixeldrain
# ========================================================
upload "Đang kết nối API Pixeldrain..."

if [ -z "${PIXELDRAIN_API_KEY:-}" ]; then
    upload "CẢNH BÁO: Không tìm thấy PIXELDRAIN_API_KEY, upload ẩn danh..."
    AUTH_HEADER=""
else
    AUTH_HEADER="-u :${PIXELDRAIN_API_KEY}"
fi

PIXELDRAIN_LINK=""
if [ ! -f "$output_file" ]; then
    upload "LỖI: Không tìm thấy file output: $output_file"
else
    upload "Bắt đầu tải file $final_zip_name lên Pixeldrain..."
    UPLOAD_RESPONSE=$(curl -s -# -T "$output_file" $AUTH_HEADER "https://pixeldrain.com/api/file/$final_zip_name")
    PIXELDRAIN_ID=$(echo "$UPLOAD_RESPONSE" | grep -oP '"id":"\K[^"]+' | head -n 1)

    if [ -n "$PIXELDRAIN_ID" ] && [ "$PIXELDRAIN_ID" != "null" ]; then
        PIXELDRAIN_LINK="https://pixeldrain.com/u/$PIXELDRAIN_ID"
        upload "Tải lên Pixeldrain thành công!"
        echo "Pixeldrain: $PIXELDRAIN_LINK" >> "$work_dir/bin/ddevice/output_url.txt"
    else
        upload "Lỗi khi upload lên Pixeldrain: $UPLOAD_RESPONSE"
    fi
fi

# ========================================================
# 2. Tải lên Hugging Face (Strong568/XiaomiOS-ROM)
# ========================================================
upload "Đang chuẩn bị tải lên Hugging Face..."

python3 -m pip install --break-system-packages --ignore-installed huggingface_hub

HF_REPO_ID="Strong568/XiaomiOS-ROM"
HF_REPO_TYPE="model"
HF_DIRECT_URL="https://huggingface.co/${HF_REPO_ID}/resolve/main/releases/${final_zip_name}"
HF_LINK=""

if [ -z "${HF_TOKEN:-}" ]; then
    upload "CẢNH BÁO: Không tìm thấy biến môi trường HF_TOKEN, bỏ qua bước upload Hugging Face."
else
    if [ ! -f "$output_file" ]; then
        upload "LỖI: Không tìm thấy file output: $output_file"
    else
        upload "Bắt đầu tải file $final_zip_name lên Hugging Face ($HF_REPO_ID)..."

        python3 - <<EOF
import os
import sys
import traceback
from huggingface_hub import HfApi

hf_token = os.environ.get("HF_TOKEN")
file_path = "$output_file"
file_name = "$final_zip_name"
repo_id = "$HF_REPO_ID"
repo_type = "$HF_REPO_TYPE"

try:
    api = HfApi(token=hf_token)
    
    # Tự động tạo repo nếu trên Hugging Face chưa có
    api.create_repo(repo_id=repo_id, repo_type=repo_type, exist_ok=True)

    print(f"Đang đẩy {file_name} lên thư mục releases/ ...", flush=True)
    api.upload_file(
        path_or_fileobj=file_path,
        path_in_repo=f"releases/{file_name}",
        repo_id=repo_id,
        repo_type=repo_type,
    )
    print("\n[UPLOAD SUCCESS] Đã tải lên Hugging Face thành công!", flush=True)
except Exception as e:
    print(f"\n[UPLOAD ERROR] Chi tiết lỗi:", file=sys.stderr)
    traceback.print_exc()
    sys.exit(1)
EOF

        if [ $? -eq 0 ]; then
            HF_LINK="$HF_DIRECT_URL"
            upload "Tải lên Hugging Face thành công!"
            echo "HuggingFace: $HF_LINK" >> "$work_dir/bin/ddevice/output_url.txt"
        else
            upload "Upload Hugging Face thất bại!"
        fi
    fi
fi

# ========================================================
# 3. Tải lên Gofile.io
# ========================================================
upload "Đang chuẩn bị tải lên Gofile..."

GOFILE_LINK=""
if [ ! -f "$output_file" ]; then
    upload "LỖI: Không tìm thấy file output: $output_file"
else
    # 1. Lấy server nhận file tốt nhất hiện tại từ API của Gofile
    SERVER_RESP=$(curl -s "https://api.gofile.io/servers")
    GF_SERVER=$(echo "$SERVER_RESP" | grep -oP '"name":"\K[^"]+' | head -n 1)

    if [ -z "$GF_SERVER" ]; then
        upload "Lỗi: Không lấy được server upload của Gofile."
    else
        upload "Đang upload file lên server Gofile: $GF_SERVER..."
        
        # Tạo tham số xác thực nếu có GOFILE_TOKEN
        GF_AUTH=""
        if [ -n "${GOFILE_TOKEN:-}" ]; then
            GF_AUTH="-F token=${GOFILE_TOKEN}"
        fi

        # 2. Gửi file zip lên server
        GF_UPLOAD_RESP=$(curl -s -# -F "file=@$output_file" $GF_AUTH "https://${GF_SERVER}.gofile.io/contents/uploadfile")
        
        # 3. Trích xuất link download
        GOFILE_LINK=$(echo "$GF_UPLOAD_RESP" | grep -oP '"downloadPage":"\K[^"]+' | head -n 1)

        if [ -n "$GOFILE_LINK" ] && [ "$GOFILE_LINK" != "null" ]; then
            upload "Tải lên Gofile thành công! Link: $GOFILE_LINK"
            echo "Gofile: $GOFILE_LINK" >> "$work_dir/bin/ddevice/output_url.txt"
        else
            upload "Upload Gofile thất bại: $GF_UPLOAD_RESP"
        fi
    fi
fi

# ========================================================
# 4. Tải lên Google Drive (Thư mục XiaomiOS-Rom)
# ========================================================
upload "Đang chuẩn bị tải lên Google Drive..."

GDRIVE_LINK=""
if [ -z "${RCLONE_CONFIG_DATA:-}" ]; then
    upload "CẢNH BÁO: Không tìm thấy RCLONE_CONFIG_DATA trong Secrets, bỏ qua upload Google Drive."
else
    if [ ! -f "$output_file" ]; then
        upload "LỖI: Không tìm thấy file output: $output_file"
    else
        # Cài đặt rclone nếu runner chưa có
        if ! command -v rclone &> /dev/null; then
            upload "Cài đặt rclone..."
            curl https://rclone.org/install.sh | bash > /dev/null 2>&1
        fi

        # Nạp cấu hình Rclone
        mkdir -p ~/.config/rclone
        echo "$RCLONE_CONFIG_DATA" > ~/.config/rclone/rclone.conf

        upload "Bắt đầu upload $final_zip_name lên Google Drive (thư mục XiaomiOS-Rom)..."
        # Rclone sẽ tự động tạo thư mục XiaomiOS-Rom nếu chưa có
        rclone copy "$output_file" "gdrive:XiaomiOS-Rom" \
            --progress \
            --drive-chunk-size 64M \
            --transfers 4

        if [ $? -eq 0 ]; then
            # Lấy liên kết chia sẻ công khai
            GDRIVE_LINK=$(rclone link "gdrive:XiaomiOS-Rom/$final_zip_name" 2>/dev/null || echo "")
            upload "Tải lên Google Drive thành công!"
            if [ -n "$GDRIVE_LINK" ]; then
                echo "GoogleDrive: $GDRIVE_LINK" >> "$work_dir/bin/ddevice/output_url.txt"
            else
                echo "GoogleDrive: https://drive.google.com/" >> "$work_dir/bin/ddevice/output_url.txt"
            fi
        else
            upload "Upload Google Drive thất bại!"
        fi
    fi
fi

# ========================================================
# 5. Tải lên Internet Archive (Archive.org)
# ========================================================
upload "Đang chuẩn bị tải lên Archive.org..."

IA_LINK=""
if [ -z "${IA_ACCESS_KEY:-}" ] || [ -z "${IA_SECRET_KEY:-}" ]; then
    upload "CẢNH BÁO: Không tìm thấy IA_ACCESS_KEY hoặc IA_SECRET_KEY, bỏ qua upload Archive.org."
else
    if [ ! -f "$output_file" ]; then
        upload "LỖI: Không tìm thấy file output: $output_file"
    else
        ITEM_ID="xiaomios-rom"
        upload "Bắt đầu tải $final_zip_name lên Archive.org (item: $ITEM_ID)..."

        # Sử dụng S3 API với header auto tạo bucket nếu chưa có
        IA_STATUS=$(curl --write-out "%{http_code}" --silent --output /tmp/ia_response.txt \
            --location --fail \
            --header "x-amz-auto-make-bucket:1" \
            --header "x-archive-meta-mediatype:software" \
            --header "x-archive-meta-title:XiaomiOS ROM" \
            --header "x-archive-meta-collection:opensource_software" \
            --header "authorization: LOW ${IA_ACCESS_KEY}:${IA_SECRET_KEY}" \
            --upload-file "$output_file" \
            "https://s3.us.archive.org/${ITEM_ID}/${final_zip_name}")

        if [ "$IA_STATUS" -eq 200 ] || [ "$IA_STATUS" -eq 201 ]; then
            IA_LINK="https://archive.org/download/${ITEM_ID}/${final_zip_name}"
            upload "Tải lên Archive.org thành công!"
            echo "Archive.org: $IA_LINK" >> "$work_dir/bin/ddevice/output_url.txt"
        else
            upload "Upload Archive.org thất bại (HTTP $IA_STATUS):"
            cat /tmp/ia_response.txt 2>/dev/null
        fi
    fi
fi

# ========================================================
# Dọn dẹp môi trường & Hiển thị liên kết
# ========================================================
upload "Cleaning build temporary files..."
rm -rf "$work_dir/build"

upload "=============================================="
upload "Build ${os_type} for ${device_lower} hoàn tất!"
[ -n "$PIXELDRAIN_LINK" ] && upload "Pixeldrain : $PIXELDRAIN_LINK"
[ -n "$HF_LINK" ]          && upload "Hugging Face: $HF_LINK"
[ -n "$GOFILE_LINK" ]      && upload "Gofile      : $GOFILE_LINK"
[ -n "$IA_LINK" ]          && upload "Archive.org : $IA_LINK"
upload "=============================================="
