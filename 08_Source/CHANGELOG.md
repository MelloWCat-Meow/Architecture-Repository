# CHANGELOG EduLink Tutor

Riwayat versi aplikasi [EduLink Tutor](https://github.com/MelloWCat-Meow/EduLink), disusun dari pull request yang digabung ke `main` dan `dev`. Tanggal dalam WIB.

**Penanggung jawab:** Programmer + Database (Muhamad Maulana Riski)

## v1.0 (7 Desember 2026, commit `874e744`)

Versi yang dipakai deployment Railway dan pengujian pengguna (SUS).

### Ditambahkan
- **CR-001 kode promo** (PR #22): diskon untuk pesanan pertama orang tua, satu kali per akun. Tabel `kode_promo`, kolom `pesanan.id_promo` dan `pesanan.potongan`, 4 check constraint, halaman admin Kode promo (7 route), serta potongan promo dan komisi bersih di laporan admin. Potongan ditanggung platform; komisi tetap dihitung dari harga sebelum diskon.
- 8 check constraint aturan data dan 3 view laporan: transaksi harian, rating tutor, tingkat keberhasilan pembayaran (PR #14).
- Halaman **Konfirmasi pembayaran** (PR #20): orang tua menekan Bayar, melihat rincian, lalu Konfirmasi atau Gagalkan. Tidak ada uang asli.
- Cadangan scheduler `JalankanTugasTerjadwal` (PR #20): tugas terjadwal berjalan setelah halaman dibuka, paling banyak sekali per menit, bila scheduler tidak berjalan di Railway.
- Perintah `edulink:atur-ulang-data` (PR #20), pengganti `edulink:siapkan-demo`; di production menolak berjalan tanpa `--force`.

### Diubah
- **Mode demo dihapus** (PR #20). Pembayaran simulasi, tautan aktivasi tutor, dan tautan atur ulang kata sandi di layar kini berlaku di semua lingkungan. Tautan atur ulang akun admin tidak pernah ditampilkan.
- Pengembalian dana dihitung dari jumlah yang benar-benar dibayar (setelah potongan), bukan harga normal (PR #22).
- View `v_laporan_transaksi_harian` mendapat kolom `total_potongan` (PR #22).
- View `v_rating_tutor` memakai literal boolean agar kompatibel dengan PostgreSQL (PR #21).

### Diperbaiki
- Deploy Railway: PHP `^8.4` sesuai paket Symfony 8.1 (PR #15), `TRUSTED_PROXIES` agar tautan memakai HTTPS (PR #16), ekstensi `bcmath` wajib, seeder data uji tambahan dipanggil `DatabaseSeeder` (PR #17), migrate dan seed otomatis sebelum deploy dengan seeder idempoten (PR #18).
- Tautan dokumen verifikasi yang berkasnya hilang setelah deploy dibuka sebagai PDF pemberitahuan, bukan halaman galat (PR #20).
- Pembulatan angka negatif pada ekspor CSV laporan (PR #22).

### Dihapus
- Route `/simulasi/pembayaran/{pembayaran}`, middleware `mode-demo`, perintah `edulink:simulasi-tutor` dan `edulink:simulasi-sesi` (PR #20).

## v0.9 Beta (22 sampai 23 November 2026)

Versi yang dipresentasikan sebagai progres pada 24 November 2026.

- Inisialisasi Laravel 13 dan Vite, landing page dari desain Figma (PR #1, #2).
- Autentikasi, dasbor per peran, pendaftaran dan verifikasi tutor, aktivasi tutor internal (PR #3, #5).
- Fitur inti: pemesanan dengan penahanan slot 24 jam, pembayaran lewat webhook bertanda tangan HMAC, sesi pembelajaran, jadwal ulang, pengembalian dana, keluhan, ulasan, notifikasi, pencairan dana tutor, laporan admin (PR #4).
- Konfirmasi sesi oleh orang tua dengan konfirmasi otomatis 48 jam, dana ditahan, tautan meeting dari tutor; mode demo untuk presentasi (PR #7 sampai #9).
- Seeder data uji tambahan dan perbaikan tampilan (PR #11, #12), lalu `dev` digabung ke `main` (PR #13).

## Di luar rilis

- Branch `feature/QA-Test` (8 Desember 2026): Mode QA untuk penguji (ganti akun cepat, mesin waktu, data uji). Hanya untuk pengujian lewat ngrok dan tidak digabung ke `main`.
