# Hasil Uji Black-Box EduLink Tutor

> **Penguji:** Nasywa Yafi Arsa (QA) dan Indah Khoerunisa (CEO / PO)\
> **Tugas:** uji fitur P14, PR sebelum P15, dan penyelesaian uji sebelum P16\
> **Acuan:** Tabel 3.4 notulensi P14 dan kriteria penerimaan pada [User Story](../03_Application/User%20Story.md)\
> **Lembar kerja:** [Lembar Uji Black-Box EduLink Tutor (Google Spreadsheet)](https://docs.google.com/spreadsheets/d/1uwA20f-1rCH3f31w1oF3SCqjUOfNR3Y8rjeVnAmSE5g/edit)

Dokumen ini adalah laporan pengujian black-box (pengujian dari sisi pengguna berdasarkan masukan dan keluaran, tanpa melihat kode program) terhadap EduLink Tutor. Ada 18 test case yang diturunkan dari kriteria penerimaan user story US01 sampai US08. Isi tabel di bawah sama dengan lembar kerja Google Spreadsheet; bila ada perbedaan, lembar kerja menjadi acuan.

## Daftar isi

1. [Ringkasan hasil](#1-ringkasan-hasil)
2. [Lingkungan dan data uji](#2-lingkungan-dan-data-uji)
3. [Hasil per user story](#3-hasil-per-user-story)
4. [Hasil per test case](#4-hasil-per-test-case)
5. [Langkah uji dan prasyarat](#5-langkah-uji-dan-prasyarat)
6. [Alasan kesesuaian hasil](#6-alasan-kesesuaian-hasil)
7. [Log cacat](#7-log-cacat)
8. [Catatan pengujian](#8-catatan-pengujian)
9. [Penjelasan lembar kerja](#9-penjelasan-lembar-kerja)

---

## 1. Ringkasan hasil

**Seluruh 18 test case Lolos, tidak ada cacat yang ditemukan, dan kedelapan user story memenuhi DoD-B3.**

| Ukuran | Jumlah |
|---|:-:|
| Total test case | 18 |
| Lolos | 18 |
| Gagal | 0 |
| Belum diuji | 0 |
| Tingkat kelulusan | 100% |
| Cacat kritis terbuka | 0 |

Angka ini dihitung otomatis pada sheet [Ringkasan](https://docs.google.com/spreadsheets/d/1uwA20f-1rCH3f31w1oF3SCqjUOfNR3Y8rjeVnAmSE5g/edit#gid=2061184054).

## 2. Lingkungan dan data uji

| Keterangan | Isi |
|---|---|
| Metode | Black-box: penguji memberi masukan melalui tampilan aplikasi lalu membandingkan keluarannya dengan hasil yang diharapkan |
| Data uji | Data demo dari perintah `php artisan edulink:siapkan-demo`; akun contoh tercantum di README repositori EduLink |
| Tanggal uji | 2 dan 6 Desember 2026; TC18 diuji setelah P15 |
| Bukti | Tangkapan layar setiap test case disimpan di folder Google Drive (kolom **Bukti** pada Bagian 4) |
| Pelapor cacat | Muhamad Maulana Riski (Programmer + Database) |

## 3. Hasil per user story

DoD-B3 (Definition of Done butir 3) menyatakan sebuah user story **Selesai** bila semua test case-nya Lolos dan cacat kritis terbuka di seluruh aplikasi berjumlah 0.

| User story | Use case | Fitur | Test case | Lolos | Gagal | Status DoD-B3 |
|:-:|:-:|---|---|:-:|:-:|:-:|
| US01 | UC01 | Registrasi dan login berbasis peran | TC01, TC02, TC03, TC04 | 4 | 0 | Selesai |
| US02 | UC02 | Pendaftaran tutor dan unggah dokumen | TC05, TC06 | 2 | 0 | Selesai |
| US03 | UC03 | Verifikasi pendaftaran tutor | TC07, TC08 | 2 | 0 | Selesai |
| US04 | UC04 | Pengelolaan profil dan jadwal tutor | TC09, TC10 | 2 | 0 | Selesai |
| US05 | UC05 | Pencarian tutor dengan filter | TC11, TC12 | 2 | 0 | Selesai |
| US06 | UC06, UC07 | Pemesanan tutor | TC13, TC14, TC15 | 3 | 0 | Selesai |
| US07 | UC08 | Pembayaran digital | TC16, TC17 | 2 | 0 | Selesai |
| US08 | UC09 | Rating dan ulasan | TC18 | 1 | 0 | Selesai |

## 4. Hasil per test case

Sumber: sheet [Test Case](https://docs.google.com/spreadsheets/d/1uwA20f-1rCH3f31w1oF3SCqjUOfNR3Y8rjeVnAmSE5g/edit#gid=125638542).

| ID | User story | Skenario | Hasil yang diharapkan | Hasil sebenarnya | Status | Bukti | Tanggal uji |
|:-:|:-:|---|---|---|:-:|:-:|:-:|
| TC01 | US01 | Registrasi orang tua dengan data valid | Akun terbentuk dan pengguna masuk ke beranda orang tua | Akun berhasil terbentuk dan pengguna langsung masuk ke beranda orang tua. | ✅ Lolos | [Folder TC01](https://drive.google.com/drive/folders/1qSPOF6tYBLHgGOjc5vmcifgT_pmO4srz?usp=sharing) | 06/12/2026 |
| TC02 | US01 | Registrasi menggunakan email yang sudah terdaftar | Sistem menolak registrasi dan menampilkan pesan bahwa email sudah terdaftar | Registrasi ditolak dan muncul peringatan "Email ini sudah terdaftar. Silakan masuk dengan email tersebut." | ✅ Lolos | [Folder TC02](https://drive.google.com/drive/folders/1oPN2Y81c-ICGNU08eQyyykWE5xE3A-po?usp=drive_link) | 06/12/2026 |
| TC03 | US01 | Menu sesuai peran | Setiap peran hanya melihat menu dan halaman miliknya; akses halaman peran lain ditolak | Setiap peran (orang tua, tutor, admin) hanya melihat menu dan halaman miliknya; saat URL halaman peran lain diketik, akses ditolak. | ✅ Lolos | [Folder TC03](https://drive.google.com/drive/folders/1akJMxlKAQ3KcuyHyXZTtfGEexiV1kR_X?usp=sharing) | 02/12/2026 |
| TC04 | US01 | Login gagal | Muncul pesan kesalahan dan pengguna tetap di halaman masuk | Pada kata sandi salah maupun email tidak terdaftar, muncul pesan kesalahan dan pengguna tetap berada di halaman masuk. | ✅ Lolos | [Folder TC04](https://drive.google.com/drive/folders/15SP4T6Fvc_V4UW766RKIKrWkgcmX-Biz?usp=sharing) | 02/12/2026 |
| TC05 | US02 | Pendaftaran tutor lengkap | Pendaftaran terkirim dengan status menunggu verifikasi | Pendaftaran tutor berhasil terkirim dengan status menunggu verifikasi. | ✅ Lolos | [Folder TC05](https://drive.google.com/drive/folders/1BzQZ8-cEjqQwWw3DIiUa0TrefjMWhfxT?usp=sharing) | 02/12/2026 |
| TC06 | US02 | Data pendaftaran belum lengkap | Pendaftaran tidak terkirim dan kolom yang kurang ditandai | Pendaftaran tidak terkirim dan kolom wajib yang belum diisi ditandai. | ✅ Lolos | [Folder TC06](https://drive.google.com/drive/folders/1q5oQG2HMXwE9eBZu-vMlMLNOXoHTPpTy?usp=sharing) | 02/12/2026 |
| TC07 | US03 | Admin menyetujui tutor | Status tutor terverifikasi, tutor menerima notifikasi, dan tutor muncul di pencarian | Status tutor menjadi terverifikasi, tutor menerima notifikasi, dan tutor muncul di pencarian orang tua. | ✅ Lolos | [Folder TC07](https://drive.google.com/drive/folders/1TaQdW5W029BOJTYDhkTajcbiHxm6mzR2?usp=sharing) | 02/12/2026 |
| TC08 | US03 | Admin menolak tutor | Status tutor ditolak, tutor menerima pemberitahuan, dan tutor tidak muncul di pencarian | Status tutor menjadi ditolak, tutor menerima pemberitahuan, dan tutor tidak muncul di pencarian orang tua. | ✅ Lolos | [Folder TC08](https://drive.google.com/drive/folders/1T7awVJTF6aza3B0SHHclaMvEDv7UIvKr?usp=sharing) | 02/12/2026 |
| TC09 | US04 | Tutor mengubah profil | Perubahan tersimpan dan tampil pada profil publik tutor | Perubahan profil tersimpan, tetap ada setelah halaman dimuat ulang, dan tampil pada profil publik tutor. | ✅ Lolos | [Folder TC09](https://drive.google.com/drive/folders/1V_ofz-rv_e4OsQ3HnoPFjZyVCE9qPNur?usp=sharing) | 02/12/2026 |
| TC10 | US04 | Tutor mengelola slot jadwal | Slot tersimpan; slot yang sudah terisi tidak dapat dihapus atau dipesan ulang | Slot baru tersimpan; slot yang sudah terisi tidak dapat dihapus dan tidak dapat dipesan ulang dari akun orang tua. | ✅ Lolos | [Folder TC10](https://drive.google.com/drive/folders/10ByMbY-mBb0_yo4HU7ehSR9htn8z2euf?usp=sharing) | 02/12/2026 |
| TC11 | US05 | Pencarian dengan filter | Hasil hanya memuat tutor yang memenuhi semua filter, lengkap dengan tarif, rating, dan jadwal | Hasil pencarian hanya memuat tutor yang memenuhi semua filter dan menampilkan tarif, rating, serta jadwal. | ✅ Lolos | [Folder TC11](https://drive.google.com/drive/folders/1Jhrz2a1ZBkOVOlBG1HnHxA6o7f-0iSaH?usp=sharing) | 02/12/2026 |
| TC12 | US05 | Pencarian tanpa hasil | Muncul pesan tutor tidak ditemukan | Muncul pesan tutor tidak ditemukan. | ✅ Lolos | [Folder TC12](https://drive.google.com/drive/folders/1gVu-oOjvFs70T0qGwOEnW5KH8cSV07Ut?usp=sharing) | 02/12/2026 |
| TC13 | US06 | Membuat pesanan | Pesanan tercatat dengan status menunggu tutor dan slot berubah menjadi ditahan | Pesanan tercatat dengan status menunggu tutor dan slot berubah menjadi ditahan. | ✅ Lolos | [Folder TC13](https://drive.google.com/drive/folders/1X5PfJQOoZxRRvMVV706-LszvWcdc8ziM?usp=sharing) | 02/12/2026 |
| TC14 | US06 | Slot sudah terisi | Pesanan ditolak dengan pesan jadwal sudah terisi | Pesanan orang tua A berhasil, sedangkan pesanan orang tua B ditolak dengan pesan jadwal sudah terisi. | ✅ Lolos | [Folder TC14](https://drive.google.com/drive/folders/1uQ0DHi_J0sbTH26k5_rXiv1au38X8POq?usp=sharing) | 02/12/2026 |
| TC15 | US06 | Tutor menerima atau menolak pesanan | Diterima: pesanan siap dibayar. Ditolak: slot kembali tersedia | Pesanan yang diterima tutor berstatus siap dibayar; pada pesanan yang ditolak, slot kembali tersedia. | ✅ Lolos | [Folder TC15](https://drive.google.com/drive/folders/12-grKCDwCoFwUMht4yPUgc9qFFC7LtbN?usp=sharing) | 02/12/2026 |
| TC16 | US07 | Pembayaran berhasil | Status pembayaran berhasil dan status pesanan menjadi dibayar | Status pembayaran berhasil dan status pesanan berubah menjadi dibayar. | ✅ Lolos | [Folder TC16](https://drive.google.com/drive/folders/1sh9x683EmtilPDc3Cylg-Qa2Vvhqskz6?usp=sharing) | 02/12/2026 |
| TC17 | US07 | Pembayaran gagal dan dicoba ulang | Status gagal tampil jelas dan pembayaran dapat dicoba lagi | Pembayaran gagal menampilkan status gagal dengan jelas, dan pembayaran dapat dicoba lagi hingga berhasil. | ✅ Lolos | [Folder TC17](https://drive.google.com/drive/folders/1wUVTQkGyoGo-3E_V1h8AzBqiukrnMOU4?usp=sharing) | 02/12/2026 |
| TC18 | US08 | Rating satu kali per pesanan | Rating pertama tersimpan dan rata-rata tutor diperbarui; rating kedua ditolak | Rata-rata rating tutor berubah setelah rating pertama diberikan. Pada pesanan yang sama tidak lagi tersedia tombol untuk memberi rating kedua; rating baru hanya dapat diberikan pada pesanan lain yang sudah selesai. | ✅ Lolos | [Folder TC18](https://drive.google.com/drive/folders/13HFJHQaxaDCHzibBhFgJVsITkc4xSg_T?usp=sharing) | Setelah P15 |

## 5. Langkah uji dan prasyarat

| ID | Prasyarat | Langkah uji |
|:-:|---|---|
| TC01 | Email belum terdaftar | 1. Buka halaman registrasi orang tua<br>2. Isi semua data dengan valid<br>3. Kirim formulir |
| TC02 | Email sudah dipakai oleh akun yang terdaftar | 1. Buka halaman registrasi orang tua<br>2. Isi formulir dengan email yang sudah terdaftar<br>3. Kirim formulir |
| TC03 | Akun orang tua, tutor, dan admin | 1. Masuk bergantian dengan tiap peran<br>2. Catat menu yang tampil<br>3. Ketik URL halaman peran lain |
| TC04 | Satu akun terdaftar | 1. Masuk dengan kata sandi salah<br>2. Masuk dengan email tidak terdaftar |
| TC05 | Email tutor baru dan dokumen contoh | 1. Buka pendaftaran tutor<br>2. Isi semua data dan unggah dokumen<br>3. Kirim |
| TC06 | Email tutor baru | 1. Isi formulir, kosongkan beberapa kolom wajib<br>2. Kirim |
| TC07 | Tutor berstatus menunggu verifikasi | 1. Masuk sebagai admin dan setujui tutor<br>2. Masuk sebagai tutor, cek status dan notifikasi<br>3. Cari tutor itu dari akun orang tua |
| TC08 | Tutor lain berstatus menunggu verifikasi | 1. Masuk sebagai admin dan tolak tutor<br>2. Masuk sebagai tutor, cek status dan pemberitahuan<br>3. Cari tutor itu dari akun orang tua |
| TC09 | Tutor terverifikasi | 1. Ubah data profil dan simpan<br>2. Muat ulang halaman<br>3. Buka profil publik dari akun orang tua |
| TC10 | Tutor terverifikasi; satu slot sudah terisi | 1. Tambah slot baru dan simpan<br>2. Coba hapus slot yang terisi<br>3. Coba pesan slot yang terisi dari akun orang tua |
| TC11 | Beberapa tutor terverifikasi dengan data berbeda | 1. Pilih beberapa filter sekaligus<br>2. Tekan Cari<br>3. Periksa setiap hasil |
| TC12 | Kombinasi filter yang tidak cocok dengan tutor mana pun | 1. Pasang filter tersebut<br>2. Tekan Cari |
| TC13 | Akun orang tua; slot kosong | 1. Pilih tutor dan slot kosong<br>2. Buat pesanan<br>3. Cek status pesanan dan slot |
| TC14 | Dua akun orang tua; satu slot kosong | 1. Buka formulir slot yang sama di dua jendela<br>2. Kirim dari orang tua A<br>3. Segera kirim dari orang tua B |
| TC15 | Dua pesanan menunggu tutor | 1. Tutor menerima pesanan pertama, cek statusnya<br>2. Tutor menolak pesanan kedua<br>3. Cek ketersediaan slot kedua |
| TC16 | Pesanan sudah diterima tutor | 1. Buka halaman pembayaran<br>2. Selesaikan pembayaran percobaan<br>3. Cek status pembayaran dan pesanan |
| TC17 | Pesanan lain sudah diterima; cara memicu gagal dari programmer | 1. Buat pembayaran gagal<br>2. Cek status yang tampil<br>3. Coba bayar lagi |
| TC18 | Pesanan berstatus Selesai yang belum diberi rating | 1. Catat rata-rata rating tutor<br>2. Beri rating dan cek rata-rata<br>3. Coba beri rating lagi pada pesanan yang sama |

## 6. Alasan kesesuaian hasil

| ID | Mengapa hasil sesuai harapan |
|:-:|---|
| TC01 | Semua data diisi valid dan email belum terdaftar, sehingga validasi lolos, data tersimpan, dan sistem mengarahkan pengguna ke beranda orang tua. |
| TC02 | Sistem memeriksa keunikan email sebelum menyimpan akun, sehingga satu email tidak dapat dipakai dua kali. |
| TC03 | Sistem membatasi akses berdasarkan peran pengguna. |
| TC04 | Kredensial tidak cocok dengan data akun sehingga sesi tidak dibuat. |
| TC05 | Semua data terisi dan dokumen terunggah, sehingga formulir diterima dan menunggu persetujuan admin. |
| TC06 | Validasi formulir menolak data tidak lengkap dan menunjukkan kolom yang harus dilengkapi. |
| TC07 | Persetujuan admin mengubah status dan membuat tutor tampil di daftar tutor terverifikasi. |
| TC08 | Penolakan admin membuat tutor tidak masuk daftar tutor terverifikasi. |
| TC09 | Data baru tersimpan ke database dan profil publik membaca data terbaru. |
| TC10 | Sistem memeriksa status slot sebelum menghapus atau menerima pesanan. |
| TC11 | Filter diterapkan bersamaan (logika dan) pada data tutor terverifikasi. |
| TC12 | Tidak ada tutor yang cocok dengan kombinasi filter, sehingga sistem menampilkan pesan hasil kosong, bukan daftar atau galat. |
| TC13 | Pesanan pada slot kosong diterima, lalu status pesanan dan slot diperbarui bersamaan. |
| TC14 | Sistem memeriksa ulang ketersediaan slot saat pengiriman, sehingga satu slot tidak dipesan ganda. |
| TC15 | Status pesanan berubah sesuai keputusan tutor dan slot dilepas saat pesanan ditolak. |
| TC16 | Pembayaran percobaan selesai dan hasilnya langsung memperbarui status pembayaran serta pesanan. |
| TC17 | Pesanan tetap belum dibayar dan tombol bayar tetap tersedia setelah gagal. |
| TC18 | Rating tersimpan dan ikut dihitung dalam rata-rata tutor, sedangkan sistem membatasi satu rating untuk setiap pesanan. |

## 7. Log cacat

Sumber: sheet [Log Cacat](https://docs.google.com/spreadsheets/d/1uwA20f-1rCH3f31w1oF3SCqjUOfNR3Y8rjeVnAmSE5g/edit#gid=804419105).

| ID cacat | Test case | Uraian cacat | Tingkat | Dilaporkan ke | Status |
|:-:|:-:|---|:-:|---|:-:|
| – | – | Tidak ada cacat: seluruh 18 test case berstatus Lolos | – | – | – |

| Tingkat cacat | Arti |
|---|---|
| Kritis | Alur utama tidak dapat diselesaikan atau data salah |
| Sedang | Alur dapat diselesaikan dengan cara lain |
| Ringan | Masalah tampilan atau teks |

## 8. Catatan pengujian

1. **TC02 diperbarui.** Skenario TC02 mengikuti Tabel 3.4 notulensi P14 yang telah direvisi, yaitu registrasi menggunakan email yang sudah terdaftar. Skenario lama (kata sandi tersimpan sebagai *hash*) tidak lagi dipakai.
2. **TC18 memakai pesanan yang sudah selesai.** Rating hanya dapat diberikan pada pesanan berstatus Selesai, sedangkan pesanan baru baru selesai setelah semua sesinya berlangsung dan dikonfirmasi. TC18 karena itu diuji memakai pesanan berstatus Selesai yang belum diberi rating dari data demo.
3. **Pengujian pengguna.** Kemudahan penggunaan diuji terpisah melalui kuesioner SUS tiga peran pada [Pengujian Usability SUS](Pengujian%20Usability%20SUS%20EduLink%20Tutor.md).

## 9. Penjelasan lembar kerja

[Lembar Uji Black-Box EduLink Tutor](https://docs.google.com/spreadsheets/d/1uwA20f-1rCH3f31w1oF3SCqjUOfNR3Y8rjeVnAmSE5g/edit) berisi empat sheet. Sel berwarna kuning masih perlu diisi penguji, dan sheet Ringkasan terhitung otomatis dengan rumus.

| Sheet | Isi | Cara membaca |
|---|---|---|
| [Info Uji](https://docs.google.com/spreadsheets/d/1uwA20f-1rCH3f31w1oF3SCqjUOfNR3Y8rjeVnAmSE5g/edit#gid=467472281) | Penguji, tugas, acuan, metode, lingkungan, data uji, tanggal, lokasi bukti, dan arti status | Dibaca pertama untuk mengetahui konteks pengujian |
| [Test Case](https://docs.google.com/spreadsheets/d/1uwA20f-1rCH3f31w1oF3SCqjUOfNR3Y8rjeVnAmSE5g/edit#gid=125638542) | 18 test case: ID, user story, skenario, prasyarat, langkah uji, hasil yang diharapkan, hasil sebenarnya, alasan, status, tautan bukti, ID cacat, tanggal uji | Status dipilih dari daftar (Lolos, Gagal, Belum diuji) dan berwarna otomatis; kolom Bukti membuka folder tangkapan layar |
| [Log Cacat](https://docs.google.com/spreadsheets/d/1uwA20f-1rCH3f31w1oF3SCqjUOfNR3Y8rjeVnAmSE5g/edit#gid=804419105) | Satu baris untuk setiap cacat dari test case yang Gagal, beserta tingkat dan statusnya | Saat ini kosong karena semua test case Lolos |
| [Ringkasan](https://docs.google.com/spreadsheets/d/1uwA20f-1rCH3f31w1oF3SCqjUOfNR3Y8rjeVnAmSE5g/edit#gid=2061184054) | Jumlah lolos, gagal, belum diuji, tingkat kelulusan, cacat kritis terbuka, dan Status DoD-B3 per user story | Angka berubah sendiri saat kolom Status di sheet Test Case diubah |
