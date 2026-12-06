#!/usr/bin/env bash
# backup.sh — backup logis basis data EduLink (mysqldump/mariadb-dump + gzip)
# Isi: 30 tabel + 3 view (struktur dan data), tanpa mengunci tabel (--single-transaction).
# Kredensial dibaca dari variabel lingkungan; tidak ada kata sandi di dalam script.
#
#   DB_HOST DB_PORT DB_USER DB_PASS DB_NAME   (default: 127.0.0.1 3306 root '' edulink)
#   BACKUP_DIR     folder tujuan                (default: ./backup)
#   DUMP_BIN       mariadb-dump atau mysqldump  (default: terdeteksi otomatis)
#   DB_SOCKET      opsional, dipakai bila terhubung lewat socket
set -euo pipefail

DB_HOST="${DB_HOST:-127.0.0.1}"; DB_PORT="${DB_PORT:-3306}"
DB_USER="${DB_USER:-root}";      DB_PASS="${DB_PASS:-}"
DB_NAME="${DB_NAME:-edulink}";   BACKUP_DIR="${BACKUP_DIR:-./backup}"
DUMP_BIN="${DUMP_BIN:-$(command -v mariadb-dump || command -v mysqldump)}"

mkdir -p "$BACKUP_DIR/harian" "$BACKUP_DIR/mingguan"
STAMP="$(date +%Y-%m-%d_%H%M)"
FILE="$BACKUP_DIR/harian/${DB_NAME}_${STAMP}.sql.gz"

CONN=(--user="$DB_USER")
if [ -n "${DB_SOCKET:-}" ]; then CONN+=(--socket="$DB_SOCKET"); else CONN+=(--host="$DB_HOST" --port="$DB_PORT"); fi
[ -n "$DB_PASS" ] && export MYSQL_PWD="$DB_PASS"

START=$(date +%s)
"$DUMP_BIN" "${CONN[@]}" \
  --single-transaction --routines --triggers --events \
  --default-character-set=utf8mb4 --hex-blob \
  "$DB_NAME" | gzip -9 > "$FILE.partial"

# Berkas hanya diakui bila gzip utuh dan dump selesai (baris penutup ada)
gzip -t "$FILE.partial"
zcat "$FILE.partial" | tail -n 5 | grep -q "Dump completed" || { echo "Backup tidak lengkap" >&2; rm -f "$FILE.partial"; exit 1; }
mv "$FILE.partial" "$FILE"
sha256sum "$FILE" > "$FILE.sha256"

# Salinan mingguan setiap hari Minggu
[ "$(date +%u)" = "7" ] && cp "$FILE" "$FILE.sha256" "$BACKUP_DIR/mingguan/"

# Retensi: 7 harian dan 4 mingguan terbaru
ls -1t "$BACKUP_DIR"/harian/*.sql.gz   2>/dev/null | tail -n +8 | while read -r f; do rm -f "$f" "$f.sha256"; done
ls -1t "$BACKUP_DIR"/mingguan/*.sql.gz 2>/dev/null | tail -n +5 | while read -r f; do rm -f "$f" "$f.sha256"; done

echo "OK  $FILE  $(du -h "$FILE" | cut -f1)  $(( $(date +%s) - START )) detik"
