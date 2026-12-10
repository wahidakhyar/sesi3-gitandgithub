#!/bin/bash
# ============================================================
# Setup Lab - Sesi 2: Shell Scripting
# Purwadhika x Kementerian Sekretariat Negara
#
# Cara pakai (WSL / Ubuntu / webterm):
#   1. simpan file ini sebagai setup_lab.sh
#   2. jalankan:  bash setup_lab.sh
#   3. semua folder dan file latihan terbentuk di ~/lab_sesi2
# ============================================================
set -e

BASE="$HOME/lab_sesi2"

echo "Membuat struktur lab di $BASE ..."
mkdir -p "$BASE/archive" "$BASE/backup" "$BASE/data"

# ---------- service.log (Hands-on #1: laporan error + arsip) ----------
cat > "$BASE/service.log" <<'EOF'
2026-11-25 02:00:01 INFO  pipeline= sales_daily status= mulai
2026-11-25 02:00:03 INFO  baca data/sales_2026.csv: 15 baris
2026-11-25 02:00:05 ERROR koneksi database gagal: timeout setelah 30s
2026-11-25 02:00:05 INFO  coba ulang 1/3
2026-11-25 02:00:36 ERROR koneksi database gagal: timeout setelah 30s
2026-11-25 02:00:36 INFO  coba ulang 2/3
2026-11-25 02:01:07 INFO  koneksi database berhasil
2026-11-25 02:01:08 INFO  load ke staging.sales: 14 baris
2026-11-25 02:01:08 WARN  1 baris ditolak constraint unique
2026-11-25 02:01:09 INFO  pipeline= sales_daily status= selesai durasi=68s
2026-11-26 02:00:01 INFO  pipeline= sales_daily status= mulai
2026-11-26 02:00:02 ERROR file data/sales_2026.csv tidak ada
2026-11-26 02:00:02 INFO  pipeline= sales_daily status= gagal
2026-11-26 02:00:10 ERROR izin folder /var/lib/pipeline ditolak
2026-11-26 02:00:11 WARN  mencoba folder cadangan
2026-11-26 02:00:12 INFO  pipeline= sales_daily status= selesai durasi=11s
EOF

# ---------- data/ (Hands-on #2: backup file lama) ----------
# file segit: hari ini
cat > "$BASE/data/sales_harian.csv" <<'EOF'
order_id,produk,jumlah
2001,mouse,10
2002,monitor,3
EOF
cat > "$BASE/data/pelanggan_baru.csv" <<'EOF'
id,nama,kota
1,Dewi,Jakarta
EOF

# file lama: tanggalnya dimundurkan agar lolos find -mtime +30
echo "id,produk,jumlah" > "$BASE/data/sales_2026-10-01.csv"
echo "1,laptop,2" >> "$BASE/data/sales_2026-10-01.csv"
touch -t 202610150000 "$BASE/data/sales_2026-10-01.csv"

echo "id,produk,jumlah" > "$BASE/data/sales_2026-10-08.csv"
echo "2,monitor,1" >> "$BASE/data/sales_2026-10-08.csv"
touch -t 202610220000 "$BASE/data/sales_2026-10-08.csv"

echo "id,nama,kota" > "$BASE/data/pelanggan_lama.csv"
echo "9,Anto,Medan" >> "$BASE/data/pelanggan_lama.csv"
touch -t 202610010000 "$BASE/data/pelanggan_lama.csv"

echo "step,ms" > "$BASE/data/metrics_oktober.csv"
echo "extract,320" >> "$BASE/data/metrics_oktober.csv"
touch -t 202610280000 "$BASE/data/metrics_oktober.csv"

# ---------- tantangan lanjutan ----------
cat > "$BASE/TANTANGAN.md" <<'EOF'
# Tantangan lanjutan - Sesi 2: Shell Scripting

## Hands-on 1 - Log report and archive
  - tambahkan set -euo pipefail di baris kedua script
  - kalau service.log tidak ada, script harus berhenti dengan pesan jelas
    (petunjuk: if [ ! -f "$LOG" ]; then ...)

## Hands-on 2 - Backup old datasets
  - sebelum rm, catat nama file yang dihapus ke deleted_files.txt
  - kalau hasil find kosong, script harus bilang "tidak ada file lama"
    dan tidak membuat arsip kosong
EOF

echo ""
echo "=============================================="
echo " Lab siap! Lokasi: $BASE"
echo " Tantangan lanjutan:  cat $BASE/TANTANGAN.md"
echo "=============================================="
