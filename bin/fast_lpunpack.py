import os, sys, struct

LP_PARTITION_RESERVED_BYTES = 4096
LP_METADATA_GEOMETRY_MAGIC = 0x616c4467
LP_METADATA_HEADER_MAGIC = 0x414C5030
LP_SECTOR_SIZE = 512
VALID_BLOCK_SIZES = {512, 1024, 2048, 4096, 8192, 16384, 32768, 65536}
TARGET_PARTS = {
    'system', 'system_a', 'system_b',
    'system_ext', 'system_ext_a', 'system_ext_b',
    'product', 'product_a', 'product_b',
    'vendor', 'vendor_a', 'vendor_b',
}

def validate_geometry(f, g_off, file_size):
    if g_off < 0 or g_off + 52 > file_size:
        return None
    f.seek(g_off)
    geom = f.read(52)
    if len(geom) < 52:
        return None
    magic, struct_size, max_meta_size, slot_count, logical_block_size = struct.unpack('<II32xIII', geom)
    if magic != LP_METADATA_GEOMETRY_MAGIC:
        return None
    if not (48 <= struct_size <= 4096):
        return None
    if max_meta_size == 0 or max_meta_size > 16 * 1024 * 1024 or (max_meta_size % 512) != 0:
        return None
    if not (1 <= slot_count <= 8):
        return None
    if logical_block_size not in VALID_BLOCK_SIZES:
        return None

    for delta, base_shift in ((8192, 4096), (4096, 8192)):
        base_meta = g_off + delta
        best_meta = None
        for k in range(slot_count * 2):
            cand = base_meta + k * max_meta_size
            if cand + 128 > file_size:
                break
            f.seek(cand)
            hdr = f.read(128)
            if len(hdr) < 128:
                break
            h_magic, maj, min_v, h_size = struct.unpack('<IHHI', hdr[:12])
            if h_magic != LP_METADATA_HEADER_MAGIC or h_size < 128 or h_size > 4096:
                continue
            p_off, p_num, p_ent = struct.unpack('<III', hdr[80:92])
            e_off, e_num, e_ent = struct.unpack('<III', hdr[92:104])
            super_base = g_off - base_shift if g_off >= base_shift else 0
            if p_num > 0 and e_num > 0 and p_ent >= 52 and e_ent >= 24:
                return (super_base, g_off, cand, max_meta_size, slot_count)
            if best_meta is None:
                best_meta = (super_base, g_off, cand, max_meta_size, slot_count)
        if best_meta is not None:
            return best_meta
    return None

def find_lp_layout(f):
    f.seek(0, os.SEEK_END)
    file_size = f.tell()
    for cand_off in (4096, 8192, 0):
        res = validate_geometry(f, cand_off, file_size)
        if res is not None:
            return res
    scan_limit = min(file_size, 32 * 1024 * 1024)
    f.seek(0)
    data = f.read(scan_limit)
    pos = 0
    while True:
        idx = data.find(b'gDla', pos)
        if idx == -1:
            break
        res = validate_geometry(f, idx, file_size)
        if res is not None:
            return res
        pos = idx + 1
    return None

def unpack_super(img_path, out_dir):
    os.makedirs(out_dir, exist_ok=True)
    with open(img_path, 'rb') as f:
        layout = find_lp_layout(f)
        if layout is None:
            samples = []
            for off in (0, 4096, 8192):
                f.seek(off)
                b = f.read(4)
                val = hex(struct.unpack('<I', b)[0]) if len(b) == 4 else 'EOF'
                samples.append(f'@{hex(off)}={val}')
            raise RuntimeError(f'No valid LpMetadataGeometry found ({", ".join(samples)})')

        super_base, g_off, meta_offset, max_meta_size, slot_count = layout
        print(f'[LPUNPACK] Layout: super_base={hex(super_base)}, geom={hex(g_off)}, meta={hex(meta_offset)}, slots={slot_count}')

        f.seek(meta_offset)
        hdr = f.read(256)
        h_magic, maj, min_v, h_size = struct.unpack('<IHHI', hdr[:12])
        tables_size = struct.unpack('<I', hdr[44:48])[0]
        p_off, p_num, p_ent = struct.unpack('<III', hdr[80:92])
        e_off, e_num, e_ent = struct.unpack('<III', hdr[92:104])

        f.seek(meta_offset + h_size)
        tables = f.read(tables_size)

        extents = []
        for i in range(e_num):
            off = e_off + i * e_ent
            num_sec, target_type, target_data, target_src = struct.unpack('<QIQI', tables[off:off+24])
            extents.append((num_sec, target_type, target_data))

        for i in range(p_num):
            off = p_off + i * p_ent
            raw_name = tables[off:off+36]
            name = raw_name.split(b'\x00', 1)[0].decode('utf-8', errors='ignore')
            attrs, first_ext, num_ext, group_idx = struct.unpack('<IIII', tables[off+36:off+52])
            if not name or num_ext == 0 or name not in TARGET_PARTS:
                continue
            out_file = os.path.join(out_dir, f'{name}.img')
            print(f'[LPUNPACK] Extracting {name}.img ({num_ext} extents)...')
            with open(out_file, 'wb') as out_f:
                for e_idx in range(first_ext, first_ext + num_ext):
                    num_sec, target_type, target_data = extents[e_idx]
                    size_bytes = num_sec * LP_SECTOR_SIZE
                    if target_type == 0:
                        f.seek(super_base + target_data * LP_SECTOR_SIZE)
                        rem = size_bytes
                        while rem > 0:
                            chunk = f.read(min(rem, 16 * 1024 * 1024))
                            if not chunk:
                                break
                            out_f.write(chunk)
                            rem -= len(chunk)
                    elif size_bytes > 0:
                        out_f.seek(size_bytes - 1, 1)
                        out_f.write(b'\x00')

if __name__ == '__main__':
    if len(sys.argv) >= 3 and sys.argv[1] == '--probe':
        with open(sys.argv[2], 'rb') as f:
            res = find_lp_layout(f)
        if res is None:
            print('NONE')
        else:
            print(f'{res[0]} {res[1]}')
    else:
        unpack_super(sys.argv[1], sys.argv[2])
