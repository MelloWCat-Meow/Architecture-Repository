#!/usr/bin/env bash
# restore.sh — pulihkan berkas backup EduLink ke basis data BARU (default: edulink_pulih)
# Basis data utama tidak disentuh. Script menolak berjalan bila tujuan = basis data utama
# atau bila basis data tujuan sudah ada (kecuali FORCE=1, yang hanya menimpa basis data tujuan itu sendiri).
#
# Pemakaian:  ./restore.sh backup/harian/edulink_2026-12-06_0100.sql.gz
#   DB_HOST DB_PORT DB_USER DB_PASS DB_SOCKET  seperti pada backup.sh
#   DB_NAME_UTAMA  nama basis data utama   (default: edulink)
#   DB_NAME_BARU   nama basis data tujuan  (default: edulink_pulih)
#   DB_NAME_SUMBER bila diisi, jumlah baris tabel dibandingkan dengan basis data sumber
#   STRIP_DEFINER  1 = buang DEFINER=`user`@`host` pada view (default 1; perlu bila akun pembuat tidak ada)
set -euo pipefail

FILE="${1:?Pemakaian: restore.sh <berkas.sql.gz>}"
DB_HOST="${DB_HOST:-127.0.0.1}"; DB_PORT="${DB_PORT:-3306}"
DB_USER="${DB_USER:-root}";      DB_PASS="${DB_PASS:-}"
DB_NAME_UTAMA="${DB_NAME_UTAMA:-edulink}"; DB_NAME_BARU="${DB_NAME_BARU:-edulink_pulih}"
DB_NAME_SUMBER="${DB_NAME_SUMBER:-}"; STRIP_DEFINER="${STRIP_DEFINER:-1}"
CLIENT="${CLIENT_BIN:-$(command -v mariadb || command -v mysql)}"

[ "$DB_NAME_BARU" != "$DB_NAME_UTAMA" ] || { echo "Ditolak: tujuan sama dengan basis data utama" >&2; exit 2; }
[ -f "$FILE" ] || { echo "Berkas tidak ada: $FILE" >&2; exit 2; }
[ -f "$FILE.sha256" ] && { (cd "$(dirname "$FILE")" && sha256sum -c "$(basename "$FILE").sha256" >/dev/null) && echo "[1/5] checksum cocok"; } || echo "[1/5] checksum dilewati"
gzip -t "$FILE"

CONN=(--user="$DB_USER")
if [ -n "${DB_SOCKET:-}" ]; then CONN+=(--socket="$DB_SOCKET"); else CONN+=(--host="$DB_HOST" --port="$DB_PORT"); fi
[ -n "$DB_PASS" ] && export MYSQL_PWD="$DB_PASS"
SQL() { "$CLIENT" "${CONN[@]}" -N -B "$@"; }

EXISTS=$(SQL -e "SELECT COUNT(*) FROM information_schema.schemata WHERE schema_name='$DB_NAME_BARU'")
if [ "$EXISTS" != "0" ] && [ "${FORCE:-0}" != "1" ]; then echo "Ditolak: $DB_NAME_BARU sudah ada (pakai FORCE=1 untuk membuat ulang)" >&2; exit 3; fi

START=$(date +%s)
SQL -e "DROP DATABASE IF EXISTS \`$DB_NAME_BARU\`; CREATE DATABASE \`$DB_NAME_BARU\` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci"
echo "[2/5] basis data $DB_NAME_BARU dibuat (utf8mb4_unicode_ci)"

if [ "$STRIP_DEFINER" = "1" ]; then FILTER='sed -E s/DEFINER=`[^`]+`@`[^`]+`//g'; else FILTER=cat; fi
zcat "$FILE" | $FILTER | "$CLIENT" "${CONN[@]}" "$DB_NAME_BARU"
echo "[3/5] data dimuat ($(( $(date +%s) - START )) detik)"

echo "[4/5] verifikasi"
TBL=$(SQL -e "SELECT COUNT(*) FROM information_schema.tables WHERE table_schema='$DB_NAME_BARU' AND table_type='BASE TABLE'")
VW=$(SQL -e "SELECT COUNT(*) FROM information_schema.tables WHERE table_schema='$DB_NAME_BARU' AND table_type='VIEW'")
FK=$(SQL -e "SELECT COUNT(*) FROM information_schema.referential_constraints WHERE constraint_schema='$DB_NAME_BARU'")
CK=$(SQL -e "SELECT COUNT(*) FROM information_schema.check_constraints WHERE constraint_schema='$DB_NAME_BARU'")
echo "    tabel=$TBL  view=$VW  foreign_key=$FK  check_constraint=$CK"
GAGAL=0
for V in $(SQL -e "SELECT table_name FROM information_schema.views WHERE table_schema='$DB_NAME_BARU'"); do
  if N=$(SQL -e "SELECT COUNT(*) FROM \`$DB_NAME_BARU\`.\`$V\`" 2>&1); then echo "    view $V -> $N baris"; else echo "    view $V GAGAL: $N"; GAGAL=1; fi
done
if [ -n "$DB_NAME_SUMBER" ]; then
  for T in $(SQL -e "SELECT table_name FROM information_schema.tables WHERE table_schema='$DB_NAME_SUMBER' AND table_type='BASE TABLE' ORDER BY 1"); do
    A=$(SQL -e "SELECT COUNT(*) FROM \`$DB_NAME_SUMBER\`.\`$T\`"); B=$(SQL -e "SELECT COUNT(*) FROM \`$DB_NAME_BARU\`.\`$T\`" 2>/dev/null || echo "-")
    [ "$A" = "$B" ] || { echo "    BEDA $T sumber=$A pulih=$B"; GAGAL=1; }
  done
  [ "$GAGAL" = 0 ] && echo "    jumlah baris semua tabel sama dengan sumber"
fi
echo "[5/5] selesai dalam $(( $(date +%s) - START )) detik"
[ "$GAGAL" = 0 ] && echo "HASIL: BERHASIL" || { echo "HASIL: ADA YANG GAGAL"; exit 1; }
