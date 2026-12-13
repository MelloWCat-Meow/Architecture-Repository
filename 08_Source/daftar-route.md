# Daftar route dan endpoint EduLink Tutor v0.9 Beta

Dokumentasi seluruh route aplikasi EduLink Tutor (Laravel 13). Isinya disusun dari berkas [`routes/web.php`](https://github.com/MelloWCat-Meow/EduLink/blob/main/routes/web.php) dan [`routes/console.php`](https://github.com/MelloWCat-Meow/EduLink/blob/main/routes/console.php) di repositori aplikasi, dilengkapi aturan masukan dari folder `app/Http/Requests`. Daftar yang sama dapat dicetak dengan `php artisan route:list`.

> **Penanggung jawab:** Programmer + Database (Muhamad Maulana Riski) &nbsp;|&nbsp; **Repositori aplikasi:** [github.com/MelloWCat-Meow/EduLink](https://github.com/MelloWCat-Meow/EduLink) &nbsp;|&nbsp; **Layar terkait:** [Daftar layar](daftar-layar.md)

## Ringkasan

| Ukuran | Keterangan |
|---|---|
| Jumlah route aplikasi | 121 (route `GET` 55, `POST` 45, `PUT` 17, `DELETE` 4) |
| Route bawaan framework | `GET /up` (pemeriksaan kesehatan, dipakai Railway pada `healthcheckPath`) |
| Jenis aplikasi | Aplikasi web server-rendered (Blade). Semua route ada di `routes/web.php`; tidak ada REST API JSON dan tidak ada `routes/api.php`. Respons berupa halaman HTML, pengalihan (redirect), unduhan berkas, atau JSON hanya untuk webhook. |
| Peran | `ortu` (orang tua), `tutor`, `admin` |
| Jadwal otomatis | 4 perintah terjadwal (lihat [Perintah terjadwal](#perintah-terjadwal)) |

Jumlah route per kelompok:

| Kelompok | Jumlah |
|---|:-:|
| Halaman publik (tanpa masuk) | 5 |
| Tamu: masuk, daftar, lupa kata sandi, dan awal pendaftaran tutor | 14 |
| Semua akun yang sudah masuk | 9 |
| Orang tua | 22 |
| Admin (awalan /admin) | 40 |
| Tutor: pendaftaran dan status verifikasi | 8 |
| Tutor terverifikasi (awalan /area-tutor) | 22 |
| Layanan simulasi | 1 |
| **Total** | **121** |

## Cara membaca tabel

- **Metode:** `GET` membaca atau menampilkan halaman. `POST`, `PUT`, dan `DELETE` mengubah data lewat form; browser mengirim `PUT` dan `DELETE` sebagai `POST` dengan field `_method`. Semua route yang mengubah data wajib membawa token CSRF (`@csrf`), kecuali `/webhooks/*`.
- **Akses:** siapa yang boleh memanggil. Akun yang tidak berhak mendapat `403`, tamu dialihkan ke `/masuk`, dan akun yang sudah masuk dialihkan dari halaman tamu ke beranda perannya.
- **Nama route:** dipakai di kode lewat `route('nama')`.
- **Pembatas dan otorisasi:** `policy` berarti pemeriksaan kepemilikan lewat Policy Laravel (misalnya `view pesanan`: orang tua hanya boleh membuka pesanan miliknya, tutor hanya pesanan miliknya). `batas` adalah pembatas laju permintaan (rate limit).

### Parameter di URL

| Parameter | Isi | Contoh |
|---|---|---|
| `{tutor}` | `id_tutor` | `T0004` |
| `{pesanan}` | `id_pesanan` | `ORD-2026-000008` |
| `{sesi}` | `id_sesi` | `SES0021` |
| `{siswa}` | `id_siswa` (anak) | `S0002` |
| `{pembayaran}` | `id_pembayaran` | `PAY0006` |
| `{keluhan}`, `{pengembalian}`, `{pencairan}`, `{ulasan}`, `{dokumen}`, `{jadwal}`, `{akun}`, `{permintaan}` | kunci utama tabel terkait | `KL0001`, `RF0001`, `PC0001`, `UL0001`, `DV0001`, `JD0001`, `AK0001` |
| `{notifikasi}` | UUID notifikasi | |
| `{token}` | token atur ulang kata sandi | |
| `{langkah}` | langkah pendaftaran tutor | `data-diri`, `profil`, `dokumen`, `jadwal`, `kirim` |

### Middleware

| Middleware | Fungsi |
|---|---|
| `guest` | Hanya tamu; akun yang sudah masuk dialihkan ke beranda perannya. |
| `auth` | Wajib masuk; tamu dialihkan ke `/masuk`. |
| `peran:...` | Hanya akun dengan peran yang disebut (`peran:ortu`, `peran:tutor`, `peran:admin`, `peran:ortu,tutor`); selain itu `403`. |
| `status-tutor:...` | Hanya tutor dengan status verifikasi tertentu (`terverifikasi`, `draf,perlu_perbaikan`, `menunggu,ditolak`); selain itu dialihkan ke halaman yang sesuai status. |
| `lepas-penahanan` | Melepas penahanan slot yang sudah lewat batas waktu sebelum halaman membaca pesanan atau jadwal. |
| `throttle:...` | Pembatas laju permintaan (lihat tabel di bawah). |
| (semua route web) | `JalankanTugasTerjadwal` menjalankan tugas terjadwal setelah respons dikirim, paling banyak sekali per menit, sebagai cadangan bila scheduler tidak berjalan; `PastikanAkunAktif` mengeluarkan akun yang dinonaktifkan admin pada permintaan berikutnya, dan `AuthenticateSession` mengakhiri sesi lama setelah kata sandi diganti. |

Pembatas laju permintaan (`AppServiceProvider`):

| Nama | Batas | Dipakai pada |
|---|---|---|
| `masuk` | 20 per menit per IP | `POST /masuk` |
| `pendaftaran` | 10 per jam per IP | `POST /daftar`, `POST /daftar-tutor` |
| `lupa-sandi` | 5 per 15 menit per IP, dan 3 per jam per email | `POST /lupa-kata-sandi`, `POST /reset-kata-sandi` |
| `aktivasi` | 5 per 15 menit per IP, dan 3 per jam per email | `POST /aktivasi-tutor`, `POST /aktivasi-tutor/{tutor}/kata-sandi` |
| `throttle:6,1` | 6 per menit | `PUT /kata-sandi` |


## 1. Halaman publik (tanpa masuk)

| No | Metode | URL | Controller | Nama route | Akses | Pembatas dan otorisasi | Fungsi |
|:-:|:-:|---|---|---|---|---|---|
| A1 | `GET` | `/` | `LandingController (invokable)` | `landing` | Publik | - | Halaman utama (landing page) dengan pencarian cepat tutor. |
| A2 | `GET` | `/tutor` | `TutorController::index` | `tutor.index` | Publik | - | Pencarian tutor (filter mapel, jenjang, lokasi, tarif, rating); hanya tutor terverifikasi dengan akun aktif dan profil lengkap (tarif dan lokasi terisi), 6 per halaman. |
| A3 | `GET` | `/tutor/{tutor}` | `TutorController::show` | `tutor.show` | Publik | - | Profil tutor: tarif, jadwal tersedia, mata pelajaran, ulasan yang ditampilkan. |
| A4 | `GET` | `/kebijakan-privasi` | `view: dokumen.kebijakan-privasi` | `privacy` | Publik | - | Kebijakan Privasi. |
| A5 | `GET` | `/syarat-ketentuan` | `view: dokumen.syarat-ketentuan` | `syarat` | Publik | - | Syarat dan Ketentuan. |

## 2. Tamu: masuk, daftar, lupa kata sandi, dan awal pendaftaran tutor

| No | Metode | URL | Controller | Nama route | Akses | Pembatas dan otorisasi | Fungsi |
|:-:|:-:|---|---|---|---|---|---|
| B1 | `GET` | `/masuk` | `SesiController::create` | `login` | Tamu | - | Form masuk. |
| B2 | `POST` | `/masuk` | `SesiController::store` | `login.store` | Tamu | batas 20/menit/IP | Memproses masuk; setelah berhasil diarahkan ke beranda sesuai peran. |
| B3 | `GET` | `/daftar` | `DaftarController::create` | `register` | Tamu | - | Form daftar akun orang tua. |
| B4 | `POST` | `/daftar` | `DaftarController::store` | `register.store` | Tamu | batas 10/jam/IP | Membuat akun orang tua (wajib menyetujui Syarat dan Kebijakan Privasi). |
| B5 | `GET` | `/lupa-kata-sandi` | `KataSandiController::lupa` | `password.request` | Tamu | - | Form lupa kata sandi. |
| B6 | `POST` | `/lupa-kata-sandi` | `KataSandiController::kirim` | `password.email` | Tamu | batas 5/15 menit/IP dan 3/jam/email | Mengirim tautan atur ulang kata sandi ke email. |
| B7 | `GET` | `/lupa-kata-sandi/{token}` | `KataSandiController::buat` | `password.reset` | Tamu | - | Form kata sandi baru dari tautan email. |
| B8 | `POST` | `/reset-kata-sandi` | `KataSandiController::simpan` | `password.update` | Tamu | batas 5/15 menit/IP dan 3/jam/email | Menyimpan kata sandi baru. |
| B9 | `POST` | `/daftar-tutor` | `DaftarTutorController::store` | `tutor.register.store` | Tamu | batas 10/jam/IP | Langkah 1 pendaftaran tutor eksternal: membuat akun dan data tutor berstatus draf. |
| B10 | `GET` | `/aktivasi-tutor` | `AktivasiController::create` | `tutor.aktivasi` | Tamu | - | Form aktivasi akun tutor internal (data sudah dipegang perusahaan). |
| B11 | `POST` | `/aktivasi-tutor` | `AktivasiController::store` | `tutor.aktivasi.store` | Tamu | batas 5/15 menit/IP dan 3/jam/email | Mengirim tautan aktivasi ke email tutor internal. |
| B12 | `GET` | `/aktivasi-tutor/{tutor}/kata-sandi` | `AktivasiController::edit` | `tutor.aktivasi.sandi` | Tamu | - | Form membuat kata sandi dari tautan aktivasi. |
| B13 | `POST` | `/aktivasi-tutor/{tutor}/kata-sandi` | `AktivasiController::update` | `tutor.aktivasi.sandi.store` | Tamu | batas 5/15 menit/IP dan 3/jam/email | Menyimpan kata sandi dan mengaktifkan akun tutor internal. |
| B14 | `GET` | `/daftar-tutor` | `DaftarTutorController::create` | `tutor.register` | Publik | - | Langkah 1 pendaftaran tutor eksternal; tutor yang sudah masuk diarahkan ke langkah terakhirnya. |

## 3. Semua akun yang sudah masuk

| No | Metode | URL | Controller | Nama route | Akses | Pembatas dan otorisasi | Fungsi |
|:-:|:-:|---|---|---|---|---|---|
| C1 | `POST` | `/keluar` | `SesiController::destroy` | `logout` | Semua akun masuk | - | Keluar dari akun. |
| C2 | `PUT` | `/kata-sandi` | `KataSandiController::ganti` | `kata-sandi.ganti` | Semua akun masuk | batas 6/menit | Mengganti kata sandi saat sudah masuk (semua peran). |
| C3 | `POST` | `/sesi/{sesi}/jadwal-ulang` | `JadwalUlangController::ajukan` | `jadwal-ulang.ajukan` | Orang tua, tutor | - | Mengajukan jadwal ulang sebuah sesi (tanggal, jam 06.00-21.00, alasan). |
| C4 | `POST` | `/jadwal-ulang/{permintaan}/setujui` | `JadwalUlangController::setujui` | `jadwal-ulang.setujui` | Orang tua, tutor | - | Pihak lawan menyetujui jadwal ulang. |
| C5 | `POST` | `/jadwal-ulang/{permintaan}/tolak` | `JadwalUlangController::tolak` | `jadwal-ulang.tolak` | Orang tua, tutor | - | Pihak lawan menolak jadwal ulang. |
| C6 | `GET` | `/notifikasi` | `NotifikasiController::index` | `notifikasi.index` | Semua akun masuk | - | Daftar notifikasi akun. |
| C7 | `POST` | `/notifikasi/baca-semua` | `NotifikasiController::bacaSemua` | `notifikasi.baca-semua` | Semua akun masuk | - | Menandai semua notifikasi terbaca. |
| C8 | `POST` | `/notifikasi/{notifikasi}/buka` | `NotifikasiController::buka` | `notifikasi.buka` | Semua akun masuk | - | Menandai satu notifikasi terbaca lalu membuka tautannya. |
| C9 | `GET` | `/berkas-verifikasi/{dokumen}` | `BerkasDokumenController (invokable)` | `dokumen.berkas` | Semua akun masuk | policy view dokumen | Mengunduh berkas verifikasi dari disk privat; hanya pemilik dan admin. |

## 4. Orang tua

| No | Metode | URL | Controller | Nama route | Akses | Pembatas dan otorisasi | Fungsi |
|:-:|:-:|---|---|---|---|---|---|
| D1 | `GET` | `/beranda` | `BerandaController (invokable)` | `beranda` | Orang tua | - | Beranda orang tua: pesanan aktif dan sesi yang menunggu konfirmasi. |
| D2 | `GET` | `/anak` | `AnakController::index` | `anak.index` | Orang tua | - | Daftar anak (siswa) milik orang tua. |
| D3 | `POST` | `/anak` | `AnakController::store` | `anak.store` | Orang tua | - | Menambah anak (nama, jenjang SD/SMP/SMA). |
| D4 | `GET` | `/anak/{siswa}/ubah` | `AnakController::edit` | `anak.edit` | Orang tua | policy update siswa | Form ubah data anak. |
| D5 | `PUT` | `/anak/{siswa}` | `AnakController::update` | `anak.update` | Orang tua | policy update siswa | Menyimpan perubahan data anak. |
| D6 | `DELETE` | `/anak/{siswa}` | `AnakController::destroy` | `anak.destroy` | Orang tua | policy delete siswa | Menghapus data anak. |
| D7 | `GET` | `/tutor/{tutor}/pesan` | `PesanTutorController::create` | `tutor.pesan` | Orang tua | - | Form pesan tutor. |
| D8 | `POST` | `/tutor/{tutor}/pesan` | `PesanTutorController::store` | `tutor.pesan.store` | Orang tua | - | Memeriksa dan membuat pesanan; kode promo opsional diperiksa ulang di dalam transaksi. Slot jadwal ditahan sampai tutor menjawab. |
| D9 | `GET` | `/pesanan` | `PesananController::index` | `pesanan.index` | Orang tua | - | Daftar pesanan orang tua di semua status. |
| D10 | `GET` | `/pesanan/{pesanan}` | `PesananController::show` | `pesanan.show` | Orang tua | policy view pesanan | Detail pesanan: sesi, tautan meeting, pembayaran, ulasan, keluhan. |
| D11 | `POST` | `/pesanan/{pesanan}/batal` | `PesananController::batal` | `pesanan.batal` | Orang tua | policy update pesanan | Membatalkan pesanan yang belum dibayar. |
| D12 | `POST` | `/pesanan/{pesanan}/bayar` | `BayarController (invokable)` | `pesanan.bayar` | Orang tua | policy update pesanan | Memulai pembayaran (metode virtual_account, qris, atau e_wallet): membuat pembayaran berstatus pending lalu mengalihkan ke halaman konfirmasi pembayaran. |
| D13 | `POST` | `/pesanan/{pesanan}/ulasan` | `UlasanController::store` | `pesanan.ulasan` | Orang tua | policy update pesanan | Memberi rating 1-5 dan komentar setelah pesanan selesai. |
| D14 | `POST` | `/pesanan/{pesanan}/keluhan` | `KeluhanController::store` | `pesanan.keluhan` | Orang tua | policy update pesanan | Mengajukan keluhan atas pesanan. |
| D15 | `POST` | `/sesi/{sesi}/konfirmasi` | `KonfirmasiSesiController::konfirmasi` | `sesi.konfirmasi` | Orang tua | - | Mengonfirmasi sesi yang dicatat tutor. |
| D16 | `POST` | `/sesi/{sesi}/sanggah` | `KonfirmasiSesiController::sanggah` | `sesi.sanggah` | Orang tua | - | Menyanggah sesi dengan alasan; dana bagian tutor ditahan sampai admin memutuskan. |
| D17 | `GET` | `/pembayaran` | `PembayaranController::index` | `pembayaran.index` | Orang tua | - | Riwayat pembayaran dan pengembalian dana. |
| D18 | `GET` | `/pembayaran/{pembayaran}/konfirmasi` | `KonfirmasiPembayaranController::show` | `pembayaran.konfirmasi` | Orang tua | policy view pembayaran | Halaman konfirmasi pembayaran simulasi: rincian pesanan (harga normal, potongan promo, total dibayar) dengan tombol Konfirmasi atau Gagalkan. |
| D19 | `POST` | `/pembayaran/{pembayaran}/konfirmasi` | `KonfirmasiPembayaranController::store` | `pembayaran.konfirmasi.store` | Orang tua | policy view pembayaran | Memproses hasil (berhasil atau gagal) lewat PemrosesPembayaran, aturan yang sama dengan webhook: pembayaran terlambat ditolak dan klik ganda tidak membayar dua kali. |
| D20 | `GET` | `/keluhan` | `KeluhanController::index` | `keluhan.index` | Orang tua | - | Daftar keluhan orang tua. |
| D21 | `GET` | `/akun` | `AkunController::edit` | `akun.edit` | Orang tua | - | Form akun saya (nama, nomor HP, ganti kata sandi). |
| D22 | `PUT` | `/akun` | `AkunController::update` | `akun.update` | Orang tua | - | Menyimpan nama dan nomor HP. |

## 5. Admin (awalan /admin)

| No | Metode | URL | Controller | Nama route | Akses | Pembatas dan otorisasi | Fungsi |
|:-:|:-:|---|---|---|---|---|---|
| E1 | `GET` | `/admin` | `RingkasanController (invokable)` | `admin.beranda` | Admin | - | Ringkasan admin: transaksi, komisi, tingkat keberhasilan pembayaran, rating. |
| E2 | `GET` | `/admin/laporan/csv` | `LaporanController::csv` | `admin.laporan.csv` | Admin | - | Unduh laporan periode (?periode=YYYY-MM) sebagai CSV. |
| E3 | `GET` | `/admin/laporan/cetak` | `LaporanController::cetak` | `admin.laporan.cetak` | Admin | - | Halaman cetak laporan periode (simpan sebagai PDF dari dialog cetak). |
| E4 | `GET` | `/admin/verifikasi` | `VerifikasiController::index` | `admin.verifikasi.index` | Admin | - | Antrean pendaftaran tutor. |
| E5 | `GET` | `/admin/verifikasi/{tutor}` | `VerifikasiController::show` | `admin.verifikasi.show` | Admin | - | Memeriksa data dan dokumen satu pendaftar. |
| E6 | `POST` | `/admin/verifikasi/{tutor}/setujui` | `VerifikasiController::setujui` | `admin.verifikasi.setujui` | Admin | - | Menyetujui pendaftaran; tutor tampil di pencarian. |
| E7 | `POST` | `/admin/verifikasi/{tutor}/perbaikan` | `VerifikasiController::perbaikan` | `admin.verifikasi.perbaikan` | Admin | - | Meminta perbaikan per bagian dan per dokumen dengan catatan. |
| E8 | `POST` | `/admin/verifikasi/{tutor}/tolak` | `VerifikasiController::tolak` | `admin.verifikasi.tolak` | Admin | - | Menolak pendaftaran dengan alasan. |
| E9 | `GET` | `/admin/pesanan` | `AdminPesananController::index` | `admin.pesanan.index` | Admin | - | Daftar semua pesanan. |
| E10 | `GET` | `/admin/pesanan/{pesanan}` | `AdminPesananController::show` | `admin.pesanan.show` | Admin | - | Detail pesanan untuk admin. |
| E11 | `POST` | `/admin/pesanan/{pesanan}/batal` | `AdminPesananController::batal` | `admin.pesanan.batal` | Admin | - | Membatalkan pesanan oleh admin dengan alasan. |
| E12 | `GET` | `/admin/keluhan` | `AdminKeluhanController::index` | `admin.keluhan.index` | Admin | - | Daftar keluhan. |
| E13 | `GET` | `/admin/keluhan/{keluhan}` | `AdminKeluhanController::show` | `admin.keluhan.show` | Admin | - | Detail keluhan. |
| E14 | `PUT` | `/admin/keluhan/{keluhan}` | `AdminKeluhanController::update` | `admin.keluhan.update` | Admin | - | Mengubah status dan menulis tanggapan admin. |
| E15 | `POST` | `/admin/keluhan/{keluhan}/putusan` | `AdminKeluhanController::putuskan` | `admin.keluhan.putusan` | Admin | - | Memutuskan sanggahan sesi (sah atau tidak sah); bila tidak sah, pengembalian dana dibuat. |
| E16 | `GET` | `/admin/ulasan` | `AdminUlasanController::index` | `admin.ulasan.index` | Admin | - | Daftar ulasan. |
| E17 | `PUT` | `/admin/ulasan/{ulasan}` | `AdminUlasanController::update` | `admin.ulasan.update` | Admin | - | Moderasi: tampilkan atau sembunyikan ulasan dengan alasan. |
| E18 | `GET` | `/admin/komisi` | `KomisiController::edit` | `admin.komisi.edit` | Admin | - | Form persentase komisi (tabel pengaturan). |
| E19 | `PUT` | `/admin/komisi` | `KomisiController::update` | `admin.komisi.update` | Admin | - | Menyimpan persentase komisi (0-50). |
| E20 | `GET` | `/admin/kode-promo` | `KodePromoController::index` | `admin.promo.index` | Admin | - | Daftar kode promo beserta pemakaian (terpakai/kuota) dan formulir buat kode. |
| E21 | `POST` | `/admin/kode-promo` | `KodePromoController::store` | `admin.promo.store` | Admin | - | Membuat kode promo baru (langsung aktif). |
| E22 | `GET` | `/admin/kode-promo/{promo}` | `KodePromoController::edit` | `admin.promo.edit` | Admin | - | Form ubah kode promo. |
| E23 | `PUT` | `/admin/kode-promo/{promo}` | `KodePromoController::update` | `admin.promo.update` | Admin | - | Menyimpan persentase, kuota, dan masa berlaku; pesanan lama tidak berubah. |
| E24 | `POST` | `/admin/kode-promo/{promo}/aktifkan` | `KodePromoController::aktifkan` | `admin.promo.aktifkan` | Admin | - | Mengaktifkan kembali kode promo. |
| E25 | `POST` | `/admin/kode-promo/{promo}/nonaktifkan` | `KodePromoController::nonaktifkan` | `admin.promo.nonaktifkan` | Admin | - | Menonaktifkan kode promo; pesanan yang sudah memakainya tidak berubah. |
| E26 | `DELETE` | `/admin/kode-promo/{promo}` | `KodePromoController::destroy` | `admin.promo.destroy` | Admin | - | Menghapus kode promo yang belum pernah dipakai; yang sudah dipakai ditolak (cukup dinonaktifkan). |
| E27 | `GET` | `/admin/pencairan` | `PencairanController::index` | `admin.pencairan.index` | Admin | - | Daftar pengajuan pencairan dana tutor. |
| E28 | `POST` | `/admin/pencairan/{pencairan}/setujui` | `PencairanController::setujui` | `admin.pencairan.setujui` | Admin | - | Menyetujui pencairan. |
| E29 | `POST` | `/admin/pencairan/{pencairan}/bayar` | `PencairanController::bayar` | `admin.pencairan.bayar` | Admin | - | Menandai pencairan sudah dibayar. |
| E30 | `GET` | `/admin/pengguna` | `PenggunaController::index` | `admin.pengguna.index` | Admin | - | Daftar akun pengguna. |
| E31 | `GET` | `/admin/pengguna/{akun}` | `PenggunaController::show` | `admin.pengguna.show` | Admin | - | Detail akun dan riwayat status. |
| E32 | `POST` | `/admin/pengguna/{akun}/nonaktifkan` | `PenggunaController::nonaktifkan` | `admin.pengguna.nonaktifkan` | Admin | - | Menonaktifkan akun dengan alasan; sesi login akun langsung berakhir. |
| E33 | `POST` | `/admin/pengguna/{akun}/aktifkan` | `PenggunaController::aktifkan` | `admin.pengguna.aktifkan` | Admin | - | Mengaktifkan kembali akun. |
| E34 | `GET` | `/admin/tutor` | `TutorAdminController::index` | `admin.tutor.index` | Admin | - | Daftar tutor. |
| E35 | `GET` | `/admin/tutor/{tutor}` | `TutorAdminController::show` | `admin.tutor.show` | Admin | - | Detail tutor. |
| E36 | `PUT` | `/admin/tutor/{tutor}/mapel` | `TutorAdminController::mapel` | `admin.tutor.mapel` | Admin | - | Mengubah mata pelajaran yang diampu tutor (dengan alasan). |
| E37 | `GET` | `/admin/pengembalian` | `PengembalianController::index` | `admin.pengembalian.index` | Admin | - | Daftar pengembalian dana. |
| E38 | `POST` | `/admin/pengembalian/{pengembalian}/selesai` | `PengembalianController::selesai` | `admin.pengembalian.selesai` | Admin | - | Menandai pengembalian dana sudah diproses. |
| E39 | `GET` | `/admin/akun` | `AkunAdminController::edit` | `admin.akun.edit` | Admin | - | Form akun admin. |
| E40 | `PUT` | `/admin/akun` | `AkunAdminController::update` | `admin.akun.update` | Admin | - | Menyimpan akun admin. |

## 6. Tutor: pendaftaran dan status verifikasi

| No | Metode | URL | Controller | Nama route | Akses | Pembatas dan otorisasi | Fungsi |
|:-:|:-:|---|---|---|---|---|---|
| F1 | `GET` | `/daftar-tutor/status` | `StatusPendaftaranController (invokable)` | `tutor.status` | Tutor menunggu atau ditolak | - | Status pendaftaran: menunggu verifikasi atau ditolak (dengan catatan). |
| F2 | `PUT` | `/daftar-tutor/data-diri` | `PendaftaranController::dataDiri` | `tutor.pendaftaran.data-diri` | Tutor draf atau perlu perbaikan | - | Langkah 2: menyimpan data diri. |
| F3 | `PUT` | `/daftar-tutor/profil` | `PendaftaranController::profil` | `tutor.pendaftaran.profil` | Tutor draf atau perlu perbaikan | - | Langkah 3: menyimpan profil mengajar dan mata pelajaran. |
| F4 | `POST` | `/daftar-tutor/dokumen` | `DokumenController::store` | `tutor.pendaftaran.dokumen.store` | Tutor draf atau perlu perbaikan | - | Mengunggah dokumen (ijazah, ktp, atau sertifikat). |
| F5 | `DELETE` | `/daftar-tutor/dokumen/{dokumen}` | `DokumenController::destroy` | `tutor.pendaftaran.dokumen.destroy` | Tutor draf atau perlu perbaikan | policy delete dokumen | Menghapus dokumen yang diunggah. |
| F6 | `PUT` | `/daftar-tutor/jadwal` | `PendaftaranController::jadwal` | `tutor.pendaftaran.jadwal` | Tutor draf atau perlu perbaikan | - | Langkah 5: menyimpan slot jadwal awal. |
| F7 | `POST` | `/daftar-tutor/kirim` | `PendaftaranController::kirim` | `tutor.pendaftaran.kirim` | Tutor draf atau perlu perbaikan | - | Mengirim pendaftaran untuk diverifikasi admin. |
| F8 | `GET` | `/daftar-tutor/{langkah}` | `PendaftaranController::show` | `tutor.pendaftaran.langkah` | Tutor draf atau perlu perbaikan | - | Menampilkan satu langkah pendaftaran ({langkah} = data-diri, profil, dokumen, jadwal, atau kirim). |

## 7. Tutor terverifikasi (awalan /area-tutor)

| No | Metode | URL | Controller | Nama route | Akses | Pembatas dan otorisasi | Fungsi |
|:-:|:-:|---|---|---|---|---|---|
| G1 | `GET` | `/area-tutor` | `BerandaTutorController (invokable)` | `tutor.area` | Tutor terverifikasi | - | Dasbor tutor. |
| G2 | `GET` | `/area-tutor/pesanan` | `PesananTutorController::index` | `tutor.pesanan.index` | Tutor terverifikasi | - | Daftar pesanan masuk. |
| G3 | `GET` | `/area-tutor/pesanan/{pesanan}` | `PesananTutorController::show` | `tutor.pesanan.show` | Tutor terverifikasi | policy kelolaTutor pesanan | Detail pesanan. |
| G4 | `POST` | `/area-tutor/pesanan/{pesanan}/terima` | `PesananTutorController::terima` | `tutor.pesanan.terima` | Tutor terverifikasi | policy kelolaTutor pesanan | Menerima pesanan; orang tua diminta membayar sebelum batas waktu. |
| G5 | `POST` | `/area-tutor/pesanan/{pesanan}/tolak` | `PesananTutorController::tolak` | `tutor.pesanan.tolak` | Tutor terverifikasi | policy kelolaTutor pesanan | Menolak pesanan dengan alasan. |
| G6 | `POST` | `/area-tutor/pesanan/{pesanan}/batal` | `PesananTutorController::batal` | `tutor.pesanan.batal` | Tutor terverifikasi | policy kelolaTutor pesanan | Membatalkan pesanan yang sudah diterima dengan alasan. |
| G7 | `POST` | `/area-tutor/pesanan/{pesanan}/keluhan` | `KeluhanTutorController::store` | `tutor.pesanan.keluhan` | Tutor terverifikasi | policy kelolaTutor pesanan | Tutor mengajukan keluhan atas pesanan. |
| G8 | `PUT` | `/area-tutor/pesanan/{pesanan}/tautan-meeting` | `TautanMeetingController::pesanan` | `tutor.pesanan.tautan` | Tutor terverifikasi | policy kelolaTutor pesanan | Mengisi tautan meeting pesanan (wajib https). |
| G9 | `PUT` | `/area-tutor/sesi/{sesi}/tautan-meeting` | `TautanMeetingController::sesi` | `tutor.sesi.tautan` | Tutor terverifikasi | policy catat sesi | Mengisi tautan meeting satu sesi (wajib https). |
| G10 | `GET` | `/area-tutor/sesi` | `SesiTutorController::index` | `tutor.sesi.index` | Tutor terverifikasi | - | Daftar sesi. |
| G11 | `POST` | `/area-tutor/sesi/{sesi}/kehadiran` | `SesiTutorController::catat` | `tutor.sesi.catat` | Tutor terverifikasi | policy catat sesi | Mencatat kehadiran (hadir atau tidak_hadir) dan catatan; orang tua lalu diminta konfirmasi. |
| G12 | `GET` | `/area-tutor/jadwal` | `JadwalTutorController::index` | `tutor.jadwal.index` | Tutor terverifikasi | - | Jadwal ketersediaan mingguan. |
| G13 | `POST` | `/area-tutor/jadwal` | `JadwalTutorController::store` | `tutor.jadwal.store` | Tutor terverifikasi | - | Menambah slot (hari, jam 06.00-21.00). |
| G14 | `PUT` | `/area-tutor/jadwal/{jadwal}` | `JadwalTutorController::update` | `tutor.jadwal.update` | Tutor terverifikasi | policy kelola jadwal | Mengubah slot. |
| G15 | `DELETE` | `/area-tutor/jadwal/{jadwal}` | `JadwalTutorController::destroy` | `tutor.jadwal.destroy` | Tutor terverifikasi | policy kelola jadwal | Menghapus slot. |
| G16 | `GET` | `/area-tutor/profil` | `ProfilSayaController::edit` | `tutor.profil.edit` | Tutor terverifikasi | - | Form profil mengajar. |
| G17 | `PUT` | `/area-tutor/profil` | `ProfilSayaController::update` | `tutor.profil.update` | Tutor terverifikasi | - | Menyimpan profil: tarif, lokasi, layanan, kompetensi, pengalaman, nomor HP, foto (jpg/png, maks 2 MB). |
| G18 | `GET` | `/area-tutor/ulasan` | `UlasanTutorController (invokable)` | `tutor.ulasan.index` | Tutor terverifikasi | - | Ulasan yang diterima. |
| G19 | `GET` | `/area-tutor/pendapatan` | `PendapatanController::index` | `tutor.pendapatan.index` | Tutor terverifikasi | - | Saldo, rincian pendapatan, dan riwayat pencairan. |
| G20 | `PUT` | `/area-tutor/pendapatan/rekening` | `PendapatanController::rekening` | `tutor.pendapatan.rekening` | Tutor terverifikasi | - | Menyimpan rekening bank (nomor disimpan terenkripsi). |
| G21 | `POST` | `/area-tutor/pendapatan/pencairan` | `PendapatanController::ajukan` | `tutor.pendapatan.ajukan` | Tutor terverifikasi | - | Mengajukan pencairan dana per periode. |
| G22 | `GET` | `/area-tutor/keluhan` | `KeluhanTutorController::index` | `tutor.keluhan.index` | Tutor terverifikasi | - | Daftar keluhan tutor. |

## 8. Layanan simulasi

| No | Metode | URL | Controller | Nama route | Akses | Pembatas dan otorisasi | Fungsi |
|:-:|:-:|---|---|---|---|---|---|
| H1 | `POST` | `/webhooks/payment` | `WebhookPembayaranController (invokable)` | `webhooks.payment` | Publik | - | Webhook gateway (payment_id, order_id, status, signature HMAC). Selalu aktif; bebas CSRF, diperiksa dengan tanda tangan. Halaman konfirmasi pembayaran tidak bergantung padanya. |

## Masukan utama per endpoint

Aturan validasi dari `app/Http/Requests`. Kesalahan validasi dikembalikan ke form dengan pesan per field (status `302` dan `422` untuk permintaan JSON).

| Endpoint | Field dan aturan |
|---|---|
| `POST /masuk` | `kontak` (email, maks 50), `password` |
| `POST /daftar` | `nama` (maks 100), `kontak` (email, unik di `akun_pengguna`), `no_hp` (format nomor HP), `password` (min 8), `password_confirmation`, `setuju` (harus dicentang) |
| `POST /lupa-kata-sandi` | `kontak` (email) |
| `POST /reset-kata-sandi` | `token`, `kontak`, `password` (min 8), `password_confirmation` |
| `PUT /kata-sandi` | `kata_sandi_lama` (harus benar), `password` (min 8, berbeda dari yang lama), `password_confirmation` |
| `POST /daftar-tutor` | data diri tutor, `kontak` (email, unik di `akun_pengguna` dan `tutor`), `password` (min 8), `password_confirmation`, `setuju` |
| `POST /aktivasi-tutor` | `kontak` (email tutor internal) |
| `POST /aktivasi-tutor/{tutor}/kata-sandi` | `password` (min 8), `password_confirmation`, `setuju` |
| `GET /tutor` | Query opsional: `mapel`, `jenjang` (SD, SMP, SMA), `lokasi`, `tarif_min`, `tarif_maks`, `rating_min`, `page`. Nilai yang tidak valid diabaikan. |
| `POST /anak`, `PUT /anak/{siswa}` | `nama` (maks 100), `jenjang` (SD, SMP, SMA) |
| `POST /tutor/{tutor}/pesan` | `id_siswa` (milik akun), `kode_mapel` (diampu tutor), `id_jadwal` (milik tutor), `mode` (`online` atau `kunjungan_rumah`), `durasi` (menit, pilihan tetap), `tanggal_mulai` (besok sampai 60 hari ke depan), `jumlah_pertemuan` (1 sampai batas maksimum) |
| `POST /pesanan/{pesanan}/bayar` | `metode` (`virtual_account`, `qris`, `e_wallet`) |
| `POST /pesanan/{pesanan}/ulasan` | `nilai` (1 sampai 5), `komentar` (opsional, maks 1000) |
| `POST /pesanan/{pesanan}/keluhan` | `jenis` (`tutor_tidak_hadir`, `kualitas_pengajaran`, `jadwal`, `pembayaran`, `lainnya`), `deskripsi` (10 sampai 2000 karakter) |
| `POST /sesi/{sesi}/sanggah` | `alasan` (10 sampai 255 karakter) |
| `POST /sesi/{sesi}/jadwal-ulang` | `tanggal` (`Y-m-d`), `jam` (06:00 sampai 21:00), `alasan` (5 sampai 255) |
| `PUT /akun` | `nama`, `no_hp` |
| `POST /area-tutor/sesi/{sesi}/kehadiran` | `kehadiran` (`hadir` atau `tidak_hadir`), `catatan` (opsional, maks 1000) |
| `POST /area-tutor/jadwal`, `PUT /area-tutor/jadwal/{jadwal}` | `hari`, `jam` (06:00 sampai 21:00) |
| `PUT /area-tutor/pesanan/{pesanan}/tautan-meeting`, `PUT /area-tutor/sesi/{sesi}/tautan-meeting` | `tautan_meeting` (opsional, harus URL `https://`) |
| `PUT /area-tutor/profil` | `tarif`, `lokasi`, `layanan` (`online`, `kunjungan_rumah`), `kompetensi` dan `pengalaman` (20 sampai 1000 karakter), `no_hp`, `foto` (opsional, jpg atau png, maks 2 MB) |
| `PUT /area-tutor/pendapatan/rekening` | `rekening_bank`, `rekening_nomor` (6 sampai 20 digit), `rekening_atas_nama` |
| `POST /area-tutor/pendapatan/pencairan` | `periode` (`Y-m`, tidak melewati bulan ini), `nominal` (bilangan bulat di atas batas minimum) |
| `PUT /daftar-tutor/profil` | `pendidikan`, `institusi`, `jurusan`, `kompetensi`, `pengalaman`, `jenjang[]`, `mapel[]` (kode ada di `mata_pelajaran`), `tarif`, `lokasi`, `layanan[]`, `foto` |
| `POST /daftar-tutor/dokumen` | `jenis` (`ijazah`, `ktp`, `sertifikat`), `berkas` |
| `PUT /daftar-tutor/jadwal` | `slot[]` berisi `hari` dan `jam` (06:00 sampai 21:00) |
| `POST /admin/verifikasi/{tutor}/perbaikan` | `catatan` (5 sampai 1000), `bagian[]`, `catatan_bagian[]`, `dokumen[]` (milik tutor tersebut), `alasan_dokumen[]` |
| `POST /admin/verifikasi/{tutor}/tolak`, `/admin/pesanan/{pesanan}/batal`, `/admin/pengguna/{akun}/nonaktifkan` | `alasan` (5 sampai 255) |
| `PUT /admin/keluhan/{keluhan}` | `status`, `tanggapan_admin` (5 sampai 2000) |
| `PUT /admin/ulasan/{ulasan}` | `ditampilkan` (boolean), `alasan` (5 sampai 255) |
| `PUT /admin/komisi` | `persentase` (0 sampai 50, maks 2 desimal) |
| `PUT /admin/tutor/{tutor}/mapel` | `mapel[]` (min 1, kode ada di `mata_pelajaran`), `alasan` |
| `GET /admin/laporan/csv`, `GET /admin/laporan/cetak` | Query `periode` (`YYYY-MM`); bila kosong atau salah, memakai bulan ini |
| `POST /pembayaran/{pembayaran}/konfirmasi` | `hasil` (`berhasil` atau `gagal`) |
| `POST /tutor/{tutor}/pesan` | Selain isian pesanan: `kode_promo` (opsional, maks 20; huruf kecil dan spasi dirapikan otomatis) |
| `POST /admin/kode-promo` | `kode` (3 sampai 20, huruf besar dan angka, unik), `persentase` (1 sampai 99, maks 2 desimal), `kuota` (opsional, 1 sampai 1.000.000), `berlaku_dari`, `berlaku_sampai` (`Y-m-d`, tidak sebelum tanggal mulai) |
| `PUT /admin/kode-promo/{promo}` | Sama seperti di atas, tanpa `kode` (kode tidak dapat diubah) |
| `POST /webhooks/payment` | `payment_id` (maks 10), `order_id` (maks 15), `status` (`berhasil` atau `gagal`), `signature` (HMAC) |

## Respons dan kode status

| Kode | Arti dalam aplikasi |
|:-:|---|
| `200` | Halaman, unduhan CSV, atau berkas verifikasi berhasil dikirim. |
| `302` | Pengalihan setelah form berhasil, setelah validasi gagal (kembali ke form), atau karena akses tidak sesuai (tamu ke `/masuk`, akun masuk ke berandanya). |
| `403` | Peran salah (`peran:`), policy menolak (bukan pemilik data), atau tutor tanpa data tutor. |
| `404` | Data tidak ada, atau tutor belum terverifikasi dengan akun aktif dan profil lengkap saat dibuka publik. |
| `419` | Token CSRF hilang atau kedaluwarsa. |
| `503` | Halaman pemeliharaan bawaan aplikasi; tidak dipakai oleh route pembayaran. |
| `422` | Validasi gagal pada permintaan JSON (`POST /webhooks/payment`). |
| `429` | Terkena pembatas laju permintaan. |

## Pembayaran simulasi dan webhook

Gateway pembayaran sungguhan belum tersambung. Pembayaran memakai halaman konfirmasi di dalam aplikasi yang selalu aktif di semua lingkungan, termasuk production di Railway.

1. Orang tua memilih metode di `POST /pesanan/{pesanan}/bayar`; aplikasi membuat baris `pembayaran` berstatus `pending` dengan jumlah setelah potongan promo (`total_biaya - potongan`) dan mengalihkan ke `GET /pembayaran/{pembayaran}/konfirmasi`.
2. Halaman konfirmasi menampilkan rincian dan catatan "Simulasi pembayaran, tidak ada uang asli". Tombol Konfirmasi atau Gagalkan mengirim `POST /pembayaran/{pembayaran}/konfirmasi` dengan `hasil`.
3. Hasilnya diproses oleh `PemrosesPembayaran::terimaNotifikasi`, layanan yang sama dengan webhook: pembayaran setelah batas waktu ditolak, klik ganda tidak membayar dua kali, hanya pemilik pesanan yang boleh membayar (policy `view pembayaran`, `403` bila bukan), dan komisi dikunci saat pesanan dibayar. Bila berhasil, pesanan menjadi `dibayar`, komisi dicatat, dan sesi pembelajaran dibuat; bila gagal, orang tua dapat mencoba lagi sebelum batas waktu.
4. `POST /webhooks/payment` tetap tersedia sebagai kontrak untuk gateway sungguhan di masa depan. Tanda tangan HMAC diperiksa (`TandaTanganWebhook`). Permintaan yang meminta JSON dijawab `{ "payment_id", "order_id", "status" }`; permintaan dari browser dialihkan ke halaman pesanan. Alur di halaman konfirmasi tidak bergantung pada route ini.

Route webhook dibebaskan dari CSRF (`validateCsrfTokens(except: ['webhooks/*'])`) karena gateway tidak membawa token; keamanannya ada pada tanda tangan HMAC.

## Kode promo (CR-001)

Kode promo dikelola admin di `/admin/kode-promo` dan dipakai orang tua pada formulir pemesanan.

| Aturan | Isi |
|---|---|
| Hak pakai | Hanya untuk pesanan pertama orang tua; satu akun satu kali |
| Beban potongan | Ditanggung platform; bagian tutor tidak berubah |
| Komisi | Dihitung dari harga sebelum diskon (`total_biaya`); pendapatan bersih platform = komisi - potongan |
| Pemeriksaan | Dilakukan saat pratinjau dan diulang di dalam transaksi pembuatan pesanan (akun dan kode dikunci), agar kuota terakhir tidak terlampaui oleh dua pesanan serentak |
| Kuota | Dihitung dari pesanan yang masih berjalan (bukan ditolak, dibatalkan, atau kedaluwarsa sebelum dibayar), bukan dari penghitung tersimpan |
| Perubahan kode | Mengubah atau menonaktifkan kode tidak mengubah pesanan yang sudah memakainya (potongan disimpan di `pesanan.potongan`); kode yang sudah pernah dipakai tidak dapat dihapus |

## Perintah terjadwal

Dijadwalkan di `routes/console.php`, dijalankan oleh `php artisan schedule:run` (cron setiap menit) atau `schedule:work`.

| Perintah | Jadwal | Fungsi |
|---|---|---|
| `edulink:lepas-penahanan` | Setiap menit | Membatalkan pesanan yang melewati batas jawaban tutor atau batas pembayaran (24 jam) dan melepas slot jadwal. |
| `edulink:pengingat-sesi` | Harian 07.00 | Mengirim pengingat H-1 sesi besok ke orang tua dan tutor; aman dijalankan berulang. |
| `edulink:jadwal-ulang-kedaluwarsa` | Setiap menit | Menandai kedaluwarsa permintaan jadwal ulang yang tidak dijawab sampai waktu sesi semula. |
| `edulink:konfirmasi-otomatis` | Setiap jam | Mengonfirmasi otomatis sesi yang tidak dikonfirmasi atau disanggah orang tua dalam 48 jam sejak dicatat. |

Cadangan bila scheduler tidak berjalan: middleware `JalankanTugasTerjadwal` menjalankan `edulink:jadwal-ulang-kedaluwarsa`, `edulink:konfirmasi-otomatis`, dan `edulink:pengingat-sesi` setelah respons dikirim, paling banyak sekali per menit (`edulink:lepas-penahanan` sudah berjalan sebelum halaman membaca pesanan atau jadwal). Semua tugas aman dijalankan berulang, jadi boleh berjalan bersama `schedule:work`.

Perintah manual (tidak dijadwalkan): `edulink:atur-ulang-data {--force}` menjalankan `migrate:fresh --seed --drop-views` dan **menghapus semua data**; di `APP_ENV=production` perintah ini menolak berjalan tanpa `--force`.

## Catatan keamanan route

- Semua halaman berdata pribadi berada di grup `auth`; peran dibatasi `peran:`, dan kepemilikan data dibatasi policy (pesanan, anak, pembayaran, dokumen, jadwal, sesi).
- Berkas verifikasi tutor (KTP, ijazah, sertifikat) disimpan di disk privat dan hanya dapat diunduh lewat `GET /berkas-verifikasi/{dokumen}` oleh pemiliknya dan admin.
- Kata sandi disimpan sebagai hash bcrypt, nomor rekening tutor disimpan terenkripsi, dan form masuk, daftar, serta atur ulang kata sandi dilindungi pembatas laju permintaan.
- Pembayaran simulasi selalu aktif. Keamanannya ada pada policy `view pembayaran` (hanya pemilik), pemeriksaan batas waktu dan idempotensi di `PemrosesPembayaran`, dan tanda tangan HMAC pada webhook.
- Tautan atur ulang kata sandi dan aktivasi tutor ditampilkan di layar karena belum ada email sungguhan; tautan atur ulang akun admin tidak pernah ditampilkan. Di URL publik, siapa pun yang tahu email orang tua atau tutor dapat mengambil alih akunnya, sehingga ini hanya layak selama datanya fiktif.
- Perubahan kata sandi mengakhiri sesi lain, dan akun yang dinonaktifkan admin keluar pada permintaan berikutnya.

## Cara memperbarui dokumen ini

Setiap kali `routes/web.php` berubah, jalankan `php artisan route:list --except-vendor` dan samakan tabel di atas. Dokumen ini adalah salinan dari repositori aplikasi; bila berbeda, repositori aplikasi yang dipakai sebagai acuan.
