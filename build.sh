#!/usr/bin/env bash

baserom="$1"
repo_name="$2"
prefix_id="$3"
builder_name="$4"
builder_id="$5"
work_dir=$(pwd)

# Import functions
tools_dir=${work_dir}/bin/$(uname)/$(uname -m)
export PATH=$(pwd)/bin/$(uname)/$(uname -m)/:$PATH
chmod 777 ${work_dir}/bin/* 2>/dev/null || true
chmod 777 ${work_dir}/bin/Linux/x86_64/* 2>/dev/null || true
source $work_dir/functions.sh

if [[ $(git branch --show-current 2>/dev/null) == "beta" ]]; then
    polyxver="$(cat Version 2>/dev/null || echo "1.0")"
    status="Development"
else
    polyxver="$(cat Version 2>/dev/null || echo "1.0")"
    status="Official"
fi

# Gỡ bỏ sạch sẽ các tàn dư PHP gây kẹt dpkg
sudo apt-get remove -y --purge php* 2>/dev/null || true
sudo dpkg --configure -a 2>/dev/null || true
sudo apt-get update -y
sudo apt-get install -y xmlstarlet aapt zipalign p7zip-full libc++1 libc++abi1

check unzip aria2c 7z zip java zipalign python3 zstd bc xmlstarlet aapt

# Dọn dẹp môi trường trước khi build
rm -rf $work_dir/out
rm -rf $work_dir/build
mkdir -p $work_dir/out

python3 $work_dir/notify.py download "$repo_name" "$baserom" "$prefix_id" "$builder_name" "$builder_id"
source "$work_dir/bin/ddevice/getROM.sh" "$baserom"

# ==================== CHUẨN HÓA TÊN FILE ZIP ====================
if [[ ! -f "$baserom" ]]; then
    found_zip=$(ls -S $work_dir/*.zip 2>/dev/null | head -n 1)
    if [[ -n "$found_zip" && -f "$found_zip" ]]; then
        baserom="$found_zip"
    else
        clean_name=$(basename "${baserom%%\?*}")
        if [[ -f "$work_dir/$clean_name" ]]; then
            baserom="$work_dir/$clean_name"
        elif [[ -f "$clean_name" ]]; then
            baserom="$clean_name"
        fi
    fi
fi
# ================================================================

python3 $work_dir/notify.py unpack "$repo_name" "$baserom" "$prefix_id" "$builder_name" "$builder_id"
if unzip -l "${baserom}" | grep -q "payload.bin"; then
    baserom_type="payload"
    echo $baserom_type > $work_dir/bin/ddevice/romtype.txt
    unpack "Found payload.bin file"
    super_list="vendor mi_ext odm odm_dlkm system system_dlkm vendor_dlkm product product_dlkm system_ext"
    unpack "ROM validation passed."
elif unzip -l "${baserom}" | grep -q "br$"; then
    baserom_type="br"
    echo $baserom_type > $work_dir/bin/ddevice/romtype.txt
    super_list="system vendor product odm system_ext mi_ext"
    unpack "Found broli file"
    unpack "ROM validation passed."
elif unzip -l "${baserom}" | grep -q "super.img.*"; then
    unpack "Found super.img.* files"
    is_base_rom_eu=true
    unpack "ROM validation passed."
    echo "true" > "$work_dir/bin/ddevice/is_eu.txt"
        
else
    error "Unpack failed"
    exit 1
fi

rm -rf app tmp config build/baserom/
find . -type d -name 'miui_*' -exec rm -rf {} + 2>/dev/null || true

unpack "Files cleaned up."
mkdir -p build/baserom/images/

# Extract partitions
if [[ ${baserom_type} == 'payload' ]]; then
    unpack "Extracting files payload.bin..."
    unzip "${baserom}" payload.bin -d build/baserom >/dev/null 2>&1 || error "Extracting payload.bin error"
    unpack "File payload.bin extracted."
elif [[ ${baserom_type} == 'br' ]]; then
    unpack "Extracting files *.new.dat.br"
    unzip "${baserom}" -d build/baserom >/dev/null 2>&1 || error "Extracting new.dat.br error"
    unpack "File new.dat.br extracted."
elif [[ ${is_base_rom_eu} == true ]]; then
    unpack "Extracting files from BASEROM [super.img]"
    unzip -q "${baserom}" '*super.img*' -d build/baserom/ || true
    find build/baserom -name "*super*" -exec ls -lh {} \;
    
    super_first=$(find build/baserom -name "*super.img.0*" | head -n 1); [ -n "$super_first" ] && super_dir=$(dirname "$super_first") || super_dir=""
    if [ -z "$super_dir" ]; then
        super_dir="build/baserom/images"
    fi

    # super custom: .zst/.lz4/.gz/.xz/.bz2 decompress (từ extract yml process_super_image)
    for comp in build/baserom/super.img.zst build/baserom/images/super.img.zst; do
      [ -f "$comp" ] && zstd -d -f "$comp" -o build/baserom/super.img && rm -f "$comp"
    done
    for comp in build/baserom/super.img.lz4; do [ -f "$comp" ] && lz4 -d -f "$comp" build/baserom/super.img; done
    for comp in build/baserom/super.img.gz; do [ -f "$comp" ] && gzip -dc "$comp" > build/baserom/super.img; done
    for comp in build/baserom/super.img.xz; do [ -f "$comp" ] && xz -dc "$comp" > build/baserom/super.img; done
    if [ -s build/baserom/super.img ]; then unpack "super.img from compressed"; elif ls ${super_dir}/*super.img.* >/dev/null 2>&1; then
        unpack "Merging super.img.* into super.img"
        simg2img ${super_dir}/*super.img.* build/baserom/super.img || cp ${super_dir}/*super.img.* build/baserom/super.img
    elif [ -f build/baserom/super.img ]; then
        unpack "super.img already present, skip merge"
    else
        single_super=$(find build/baserom -name "super.img" | head -n 1)
        [ -n "$single_super" ] && mv "$single_super" build/baserom/super.img
    fi

    if [[ ! -s build/baserom/super.img ]]; then
        error "Ghép super.img thất bại! File rỗng hoặc không tồn tại."
        exit 1
    fi

    python3 $work_dir/bin/fast_lpunpack.py build/baserom/super.img build/baserom/images || true
    rm -rf ${super_dir}/*super.img.*
    unpack "[super.img] extracted."

    cust_file=$(find build/baserom -name "cust.img.0" | head -n 1)
    if [[ -n "$cust_file" ]]; then
        cust_dir=$(dirname "$cust_file")
        /usr/bin/simg2img ${cust_dir}/cust.img.* build/baserom/images/cust.img 2>/dev/null || true
        rm -rf ${cust_dir}/cust.img.*
    fi
fi

if [[ ${baserom_type} == 'payload' ]]; then
    unpack "Unpacking payload.bin"
    payload-extract extract -o build/baserom/images/ build/baserom/payload.bin >/dev/null 2>&1 || error "Unpacking payload.bin failed"    
elif [[ ${baserom_type} == 'br' ]]; then
    super_list=$(cat build/baserom/dynamic_partitions_op_list | grep "add " | awk '{ print $2 }')
    unpack "Unpacking new.dat.br"
    for brotlipart in ${super_list}; do 
        brotli -d build/baserom/$brotlipart.new.dat.br >/dev/null 2>&1
        python3 $work_dir/bin/Linux/x86_64/sdat2img.py build/baserom/$brotlipart.transfer.list build/baserom/$brotlipart.new.dat build/baserom/images/$brotlipart.img >/dev/null 2>&1
        rm -rf build/baserom/$brotlipart.new.dat* build/baserom/$brotlipart.transfer.list build/baserom/$brotlipart.patch.*
    done
elif [[ ${is_base_rom_eu} == true ]]; then
    unpack "Unpacking BASEROM [super.img]"
    python3 bin/lpunpack.py build/baserom/super.img build/baserom/images/ >/dev/null 2>&1
    
    for i in build/baserom/images/*_a.img; do
        if [ -f "$i" ]; then
            mv "$i" "${i%_a.img}.img"
        fi
    done
    
    super_list="system system_ext product vendor odm mi_ext"
fi

for part in ${super_list}; do
    if [ -f "$work_dir/build/baserom/images/${part}.img" ]; then
        extract_partition $work_dir/build/baserom/images/${part}.img $work_dir/build/baserom/images
        PACK_TYPE=$(cat $work_dir/bin/ddevice/fstype.txt 2>/dev/null || echo "erofs")
    fi
done

# Trích xuất Framework Gốc (Stock) ngay sau khi bung partition
if [ -f "$work_dir/frameworkExtract.sh" ]; then
    chmod +x "$work_dir/frameworkExtract.sh"
    bash "$work_dir/frameworkExtract.sh" stock "$baserom" || echo "[WARNING] Không thể trích xuất stock framework"
fi

# ==================== FIX TÊN CODENAME THIẾT BỊ ====================
detected_codename=""

# 1. Quét codename trực tiếp từ tên file zip / URL baserom
detected_codename=$(echo "$baserom" | grep -o -i -E "(peridot|onyx|garnet|corot|duchamp|manet|houji|shennong|munch|fuxi|nuwa|ishtar|vermeer|dada|pipa|liuqin|yudy)" | head -n 1 | tr '[:upper:]' '[:lower:]')

# 2. Nếu không thấy từ URL, đọc mã 2 chữ cái đặc trưng từ base_rom_code (VD: UNPCNXM -> NP -> peridot)
if [[ -z "$detected_codename" || "$detected_codename" == "miproduct" ]]; then
    target_code=$(cat "$work_dir/bin/ddevice/base_rom_code.txt" 2>/dev/null || echo "$baserom")
    device_subcode=$(echo "$target_code" | grep -o -E '[A-Z]{7}' | cut -c 2-3)

    case "$device_subcode" in
        "PM") detected_codename="myron" ;;
        "PL") detected_codename="dash" ;;
        "PK") detected_codename="annibale" ;;
        "PC") detected_codename="pudding" ;;
        "PB") detected_codename="popsicle" ;;
        "PA") detected_codename="nezha" ;; 
        "OM") detected_codename="miro" ;;
        "OL") detected_codename="onyx" ;;  
        "OK") detected_codename="zorn" ;;
        "OC") detected_codename="dada" ;;
        "OB") detected_codename="haotian" ;;
        "OA") detected_codename="xuanyuan" ;;   
        "NP") detected_codename="peridot" ;;
        "LM") detected_codename="munch" ;;
        "KO") detected_codename="lisa" ;;
        "NR") detected_codename="garnet" ;;
        "RO") detected_codename="duchamp" ;;
        "ML") detected_codename="corot" ;;
        "NN") detected_codename="manet" ;;
        "NK") detected_codename="vermeer" ;;
        "NC") detected_codename="houji" ;;
        "NB") detected_codename="shennong" ;;
        "NA") detected_codename="aurora" ;;
        "MR") detected_codename="marble" ;;
        "MC") detected_codename="fuxi" ;;
        "MB") detected_codename="nuwa" ;;
        "MA") detected_codename="ishtar" ;;
        "LC") detected_codename="cupid" ;;
        "LD") detected_codename="psyche" ;;
    esac
fi

# 3. Đọc từ vendor/odm build.prop (tránh xa system và product build.prop vì chứa missi/miproduct)
if [[ -z "$detected_codename" || "$detected_codename" == "miproduct" ]]; then
    if [ -f "$work_dir/build/baserom/images/vendor/build.prop" ]; then
        prop_dev=$(grep -m1 "^ro.product.vendor.device=" "$work_dir/build/baserom/images/vendor/build.prop" | cut -d= -f2 | tr '[:upper:]' '[:lower:]')
        [[ "$prop_dev" != "miproduct" && "$prop_dev" != "generic" && "$prop_dev" != "missi" ]] && detected_codename="$prop_dev"
    fi
fi

if [[ -z "$detected_codename" || "$detected_codename" == "miproduct" ]]; then
    if [ -f "$work_dir/build/baserom/images/odm/etc/build.prop" ]; then
        prop_dev=$(grep -m1 "^ro.product.odm.device=" "$work_dir/build/baserom/images/odm/etc/build.prop" | cut -d= -f2 | tr '[:upper:]' '[:lower:]')
        [[ "$prop_dev" != "miproduct" && "$prop_dev" != "generic" && "$prop_dev" != "missi" ]] && detected_codename="$prop_dev"
    fi
fi

# Fallback an toàn nếu vẫn rỗng hoặc ra miproduct
if [[ -z "$detected_codename" || "$detected_codename" == "miproduct" || "$detected_codename" == "missi" ]]; then
    detected_codename="xiaomi"
fi

device_f="$detected_codename"
echo "$device_f" > "$work_dir/bin/ddevice/device_f.txt"
echo "$device_f" > "$work_dir/bin/ddevice/device_code.txt"
getvar="$device_f"
# ===================================================================



rm -rf config
if [ -f "$baserom" ]; then rm -rf "$baserom"; fi
rm -rf build/baserom/payload.bin build/baserom/super.img

MY_BRAND_NAME="PenguinOS"
echo "$MY_BRAND_NAME" > $work_dir/bin/ddevice/os_type.txt
echo "$MY_BRAND_NAME" > $work_dir/bin/ddevice/rom_os.txt
echo "$MY_BRAND_NAME" > $work_dir/bin/ddevice/brand.txt

if [ ! -s "$work_dir/bin/ddevice/device_name.txt" ]; then 
    echo "Xiaomi Device" > $work_dir/bin/ddevice/device_name.txt 
fi

mods "Gathering Devices Infomations"
bash $work_dir/bin/ddevice/getname.sh $getvar
bash $work_dir/bin/ddevice/fetchINFO.sh

python3 $work_dir/notify.py build "$repo_name" "$baserom" "$prefix_id" "$builder_name" "$builder_id"

bash $work_dir/bin/ddevice/DEBLOAT/debloat.sh
info "Done"

bash $work_dir/bin/modfile/OS1/insmod.sh
bash $work_dir/bin/modfile/OS2/insmod.sh
bash $work_dir/bin/modfile/OS3/insmod.sh
bash $work_dir/bin/modfile/Universal/insfile.sh
bash $work_dir/bin/modfile/UpdateFile/insupdate.sh

# FrameworkPatcher + PowerKeeper (mặc định patch, CN hay Global)
if [ "${FP_ENABLE:-true}" = "true" ]; then
  bash $work_dir/bin/fetch_language.sh "${FP_LANGUAGE:-none}" $work_dir/build/baserom/images || true
  python3 $work_dir/framework-patcher/scripts/patches/hyperht_extras.py --root $work_dir/build/baserom/images || true
  python3 $work_dir/framework-patcher/scripts/patches/gms_intl_permissions.py $work_dir/build/baserom/images || true
  PK=$(find $work_dir/build/baserom/images -iname "PowerKeeper.apk" | head -1)
  [ -n "$PK" ] && cp -f "$PK" $work_dir/build/baserom/images/PowerKeeper.apk
  FP_ARGS=(--android "${FP_ANDROID:-17}" --device "${FP_DEVICE:-device}" --version "${FP_VERSION:-OS4}" --rom-region "${FP_REGION:-cn}" --work-dir $work_dir/build/baserom/images)
  [ "${FP_SIGNATURE_BYPASS:-full}" = "full" ] && FP_ARGS+=(--disable-signature-verification)
  case "${FP_TOOL:-none}" in kaorios-*) FP_ARGS+=(--kaorios "${FP_TOOL#kaorios-}");; kiproject) FP_ARGS+=(--kiproject);; esac
  [ "${FP_CN_NOTIF:-true}" = "true" ] && FP_ARGS+=(--cn-notification-fix)
  [ "${FP_THEME_FIX:-true}" = "true" ] && FP_ARGS+=(--fix-theme-reset)
  [ "${FP_POWER_MENU:-true}" = "true" ] && FP_ARGS+=(--extended-power-menu)
  [ "${FP_HYPEROS4_SYSUI:-true}" = "true" ] && FP_ARGS+=(--hyperos4-systemui-mods)
  [ -n "${FP_PLUGIN_MODE:-}" ] && [ "${FP_PLUGIN_MODE}" != "none" ] && FP_ARGS+=(--systemui-plugin-mode "$FP_PLUGIN_MODE")
  bash $work_dir/framework-patcher/patcher.sh "${FP_ARGS[@]}" || echo "[FP] patcher warning"
  [ "${FP_ANDROID:-17}" = "17" ] && bash $work_dir/bin/package/NOTIFICATION_FIX/A17/RUN.SH || true
  python3 $work_dir/framework-patcher/scripts/patches/fcmfix_hypergms.py --dir $work_dir/build/baserom/images || true
  # PowerKeeper đã patch -> đưa về đúng vị trí gốc
  if [ -n "$PK" ] && [ -f $work_dir/build/baserom/images/PowerKeeper.apk ]; then
    cp -f $work_dir/build/baserom/images/PowerKeeper.apk "$PK"
    rm -f $work_dir/build/baserom/images/PowerKeeper.apk
    echo "[FP] PowerKeeper patched -> $PK"
  fi
  if [ "${FP_TOOL:-none}" = "nishtools" ]; then
    mkdir -p $work_dir/build/baserom/images/product/app/PifManager
    cp -f $work_dir/framework-patcher/templates/nishtools/PifManager.apk $work_dir/build/baserom/images/product/app/PifManager/ 2>/dev/null || echo "[FP] PifManager.apk chưa có"
  fi
fi
bash $work_dir/bin/package/patchpackage.sh

# ----> ĐIỀU KIỆN ÁP DỤNG ĐỊNH DANH VÀ BẢN QUYỀN <----
CURRENT_CODENAME="$(cat $work_dir/bin/ddevice/device_f.txt 2>/dev/null)"

if [[ "$CURRENT_CODENAME" =~ (pudding|pandora|popsicle|nezha) ]]; then
    info "Thiết bị thuộc Xiaomi 17 Series ($CURRENT_CODENAME): Giữ nguyên toàn bộ HyperOS/MIUI và version prop gốc để tránh lỗi camera."
else
    info "Đang chuẩn hóa chuỗi MIUINT/HyperNT từ các file cấu hình..."
    find "$work_dir/build/baserom/images/" -type f -name "*.prop" -exec sed -i 's/MIUINT/MIUI/g' {} +
    find "$work_dir/build/baserom/images/" -type f -name "*.prop" -exec sed -i 's/HyperNT/HyperOS/g' {} +
fi

find "$work_dir/build/baserom/images/" -exec touch -t 200901010000.00 {} + 2> /dev/null || true
