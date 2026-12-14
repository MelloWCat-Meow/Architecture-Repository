# Matriks CRUD Data x Proses

> **Pemilik dokumen:** Programmer + Database (Muhamad Maulana Riski) | **Acuan:** use case UC01–UC10, [daftar tabel](daftar-tabel.md), prinsip P3 Konsistensi dan Kepemilikan Data

Matriks CRUD (Create, Read, Update, Delete) menunjukkan proses mana yang membuat, membaca, mengubah, atau menghapus setiap tabel inti. Setiap entitas hanya dibuat atau diubah oleh proses pemiliknya, sedangkan proses lain hanya membaca.

| Entitas | UC01 | UC02 | UC03 | UC04 | UC05 | UC06 | UC07 | UC08 | UC09 | UC10 |
|---|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|:-:|
| akun_pengguna | CRU | C | U | | | | | | | RU |
| siswa | C | | | | | R | | | | R |
| tutor | | C | RU | R | R | R | R | | R | R |
| profil_tutor | | C | R | RU | R | R | | | | R |
| dokumen_verifikasi | | C | RU | | | | | | | |
| mata_pelajaran | | R | | R | R | R | | | | CRU |
| jadwal_ketersediaan | | | | CRUD | R | U | U | | | R |
| pesanan | | | | | | C | U | U | R | RU |
| pembayaran | | | | | | | | CU | | R |
| komisi_biaya_layanan | | | | | | | | C | | R |
| kode_promo | | | | | | R | | R | | CRU |
| rating_ulasan | | | | | R | | | | C | RU |
| keluhan | | | | | | | | | | CRU |

**Keterangan use case:** UC01 Registrasi dan login, UC02 Pendaftaran tutor, UC03 Verifikasi tutor, UC04 Profil dan jadwal, UC05 Pencarian, UC06 Pemesanan, UC07 Tanggapan tutor, UC08 Pembayaran, UC09 Rating dan ulasan, UC10 Pemantauan pesanan, keluhan, dan pengaturan admin.

**Aturan yang dijaga:** penghapusan (D) hanya berlaku pada slot jadwal milik tutor sendiri yang belum terisi. Data transaksi (pesanan, pembayaran, komisi) tidak pernah dihapus; foreign key memakai restrict on delete agar riwayat tetap utuh.
