# Backup dan Restore Basis Data

Dokumen ini adalah bukti pelaksanaan **Bagian 3.3.5** laporan: script backup yang sudah dicoba dipulihkan ke basis data baru. Scriptnya ada di [`script/backup.sh`](script/backup.sh) dan [`script/restore.sh`](script/restore.sh).

> **Penanggung jawab:** Programmer + Database (Muhamad Maulana Riski) &nbsp;|&nbsp; **Target:** RPO 24 jam, RTO 15 menit (laporan 3.4.2)

## Ringkasan

| Hal | Keputusan |
|---|---|
| Alat | `mariadb-dump` (atau `mysqldump`) dengan `--single-transaction`, sehingga tabel tidak terkunci selama backup |
| Isi | 30 tabel (struktur dan data) dan 3 view laporan |
| Format | `edulink_TAHUN-BULAN-TANGGAL_JAMMENIT.sql.gz` (gzip), disertai berkas `.sha256` |
| Jadwal | Setiap hari pukul 01:00 WIB |
| Retensi | 7 backup harian dan 4 backup mingguan (salinan hari Minggu) |
| Pemulihan | Selalu ke basis data **baru** (`edulink_pulih`); basis data utama tidak ditimpa |
| Kredensial | Dari variabel lingkungan, tidak ada kata sandi di dalam script |

## Cara memakai

### Backup

```bash
export DB_HOST=127.0.0.1 DB_PORT=3306 DB_USER=backup_user DB_PASS='...' DB_NAME=edulink
export BACKUP_DIR=/var/backups/edulink
./script/backup.sh
```

Script membuat berkas sementara `.partial`, memeriksa gzip dan baris penutup `Dump completed`, baru mengganti namanya menjadi berkas final. Backup yang terpotong tidak akan pernah tampil sebagai backup yang valid.

Jadwal harian (cron):

```cron
0 18 * * *  DB_USER=backup_user DB_PASS=... BACKUP_DIR=/var/backups/edulink /opt/edulink/script/backup.sh >> /var/log/edulink-backup.log 2>&1
```

(18:00 UTC sama dengan 01:00 WIB.)

### Restore ke basis data baru

```bash
DB_NAME_SUMBER=edulink ./script/restore.sh /var/backups/edulink/harian/edulink_2026-12-06_2029.sql.gz
```

Script menolak berjalan bila (a) nama tujuan sama dengan basis data utama, (b) basis data tujuan sudah ada (kecuali `FORCE=1`), atau (c) berkas gzip rusak atau checksum tidak cocok. Setelah data dimuat, script memverifikasi jumlah tabel, view, foreign key, check constraint, memastikan ketiga view bisa dibaca, dan, bila `DB_NAME_SUMBER` diisi, membandingkan jumlah baris setiap tabel dengan basis data sumber.

### Di Railway

Ambil host, port, pengguna, kata sandi, dan nama basis data dari tab *Variables* layanan MySQL di Railway (host publik/TCP proxy bila dijalankan dari komputer lokal), lalu isi variabel `DB_HOST`, `DB_PORT`, `DB_USER`, `DB_PASS`, `DB_NAME` seperti contoh di atas. Untuk uji pemulihan, buat basis data baru dengan script ini dan **jangan** mengarahkan `DB_NAME_BARU` ke basis data yang dipakai aplikasi.

## Hasil uji

Uji dilakukan pada **6 Desember 2026** terhadap dump `edulink.sql` terbaru (35 akun, 38 tutor, 30 siswa, 16 pembayaran, 30 pesanan, 60 sesi). Lingkungan uji: MariaDB 10.11.14 (Ubuntu 24.04), sedangkan dump berasal dari MariaDB 11.4.13. Pengujian di Railway staging dan tangkapan layarnya dilampirkan terpisah pada bagian *Bukti* di bawah.

### 1. Backup

```
OK  backup/harian/edulink_2026-12-06_2029.sql.gz  36K  0 detik
```

### 2. Restore ke `edulink_pulih`

```
[1/5] checksum cocok
[2/5] basis data edulink_pulih dibuat (utf8mb4_unicode_ci)
[3/5] data dimuat (1 detik)
[4/5] verifikasi
    tabel=30  view=3  foreign_key=30  check_constraint=3
    view v_rating_tutor -> 38 baris
    view v_tingkat_keberhasilan_pembayaran -> 1 baris
    view v_laporan_transaksi_harian -> 11 baris
    jumlah baris semua tabel sama dengan sumber
[5/5] selesai dalam 1 detik
HASIL: BERHASIL
```

### 3. Hasil pemeriksaan

| Pemeriksaan | Basis data utama | `edulink_pulih` | Hasil |
|---|:-:|:-:|:-:|
| Tabel | 30 | 30 | Sama |
| View | 3 | 3 | Sama, ketiganya terbaca |
| Foreign key | 30 | 30 | Sama |
| Check constraint | 3 | 3 | Sama |
| Jumlah baris tiap tabel | - | - | Sama untuk seluruh tabel |
| `v_tingkat_keberhasilan_pembayaran` | 16 percobaan, 14 berhasil, 87,50% | 16 percobaan, 14 berhasil, 87,50% | Sama |
| Basis data utama sesudah restore | 35 akun | - | Tidak berubah |

Uji penolakan: menjalankan restore dengan tujuan `edulink` ditolak (kode keluar 2); menjalankan ulang tanpa `FORCE=1` saat `edulink_pulih` sudah ada ditolak (kode keluar 3). Restore juga diuji dengan `STRIP_DEFINER=0` (definer view `root`@`localhost` dipertahankan) dan hasilnya sama.

## Temuan saat uji

1. **Collation basis data tujuan harus `utf8mb4_unicode_ci`.** Memuat dump ke basis data baru dengan collation bawaan server (`utf8mb4_general_ci`) gagal pada pembuatan view `v_rating_tutor` dengan galat *Illegal mix of collations*. `restore.sh` sudah membuat basis data tujuan dengan collation yang benar.
2. **Definer view.** View dibuat dengan `DEFINER=root@localhost`. Pada server tujuan yang tidak memiliki akun itu, view bisa gagal dibaca. Karena itu `restore.sh` membuang klausa `DEFINER` secara bawaan (`STRIP_DEFINER=1`).
3. **Jumlah check constraint.** Dump hanya memuat 3 check constraint (`json_valid` pada `profil_tutor.riwayat_pendidikan`, `riwayat_verifikasi_tutor.bagian`, dan `tutor.bagian_perbaikan`). Angka "8" pada ringkasan [README 02_Data](README.md) perlu disesuaikan.
4. Kolom `tutor.rekening_nomor` tersimpan terenkripsi di basis data. Backup menyalin isi terenkripsi apa adanya, sehingga pemulihan hanya berguna bila `APP_KEY` aplikasi dicadangkan terpisah. **`APP_KEY` tidak termasuk dalam backup ini.**

## Batasan

- Backup ini bersifat logis dan harian; data sesudah backup terakhir (maksimal 24 jam) tidak dapat dipulihkan. Itu sesuai target RPO.
- Berkas backup sebaiknya disalin ke penyimpanan di luar server basis data. Script ini hanya menulis ke `BACKUP_DIR`.
- Waktu pemulihan pada data uji kurang dari 2 detik; waktu pada data produksi akan lebih besar dan perlu diukur ulang.

## Bukti (diisi setelah uji di staging)

| Bukti | Berkas |
|---|---|
| Tangkapan layar hasil `backup.sh` di staging | _(lampirkan)_ |
| Tangkapan layar hasil `restore.sh` ke `edulink_pulih` | _(lampirkan)_ |
| Tangkapan layar perbandingan jumlah baris | _(lampirkan)_ |
