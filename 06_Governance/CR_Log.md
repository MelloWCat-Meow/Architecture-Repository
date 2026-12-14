# Log Change Request EduLink Tutor

> **Pemilik dokumen:** CEO / Product Owner (Indah Khoerunisa) &nbsp;|&nbsp; **Acuan:** Vision v1.0, surat konfirmasi mitra No. 012/EDULINK-DIR/XI/2026, [Change Management](Change_Management.md)

Change Request (CR, yaitu permintaan perubahan) mencatat setiap permintaan baru dari mitra setelah lingkup MVP dikonfirmasi. Sesuai Vision v1.0, perubahan lingkup hanya dapat dilakukan atas persetujuan tertulis kedua pihak melalui CEO / PO. Setiap CR melewati empat langkah: **catat**, **analisis dampak**, **putuskan**, dan **komunikasikan**.

## Daftar isi

1. [Ringkasan CR](#1-ringkasan-cr)
2. [CR-001 Kode promo untuk siswa bimbel (Kartu Kejutan Pasar P14)](#2-cr-001-kode-promo-untuk-siswa-bimbel-kartu-kejutan-pasar-p14)
3. [CR-002 Notifikasi pesanan melalui WhatsApp](#3-cr-002-notifikasi-pesanan-melalui-whatsapp)
4. [CR-003 Pembayaran tunai langsung ke tutor](#4-cr-003-pembayaran-tunai-langsung-ke-tutor)
5. [Cara menambah CR baru](#5-cara-menambah-cr-baru)

---

## 1. Ringkasan CR

> **Catatan tentang Kartu Kejutan.** Pada P14 tidak ada sesi pembagian Kartu Kejutan di kelas. Agar proses pengendalian perubahan tetap bisa dipraktikkan dan log CR tetap terisi, tim membuat sendiri skenario kejutan dari sudut pandang mitra (Divisi Pemasaran) berdasarkan studi kasus PT EduLink. Skenario itu diproses seperti CR biasa: dicatat, dianalisis dampaknya, diputuskan CEO, lalu dikomunikasikan. CR-002 dan CR-003 dibuat dengan cara yang sama pada P15.

| No | Diterima | Permintaan singkat | Peminta | Keputusan | Status |
|:-:|---|---|---|---|---|
| CR-001 | P14, 29 November 2026 (Kartu Kejutan buatan tim) | Kode promo diskon 10% untuk orang tua siswa bimbel yang mencoba les privat pertama kali | Kepala Divisi Pemasaran dan Layanan Pelanggan | Diterima untuk MVP v1.0 (semula ditunda ke fase 3) | Selesai (rilis v1.0, 7 Desember 2026) |
| CR-002 | P15, 6 Desember 2026 | Notifikasi pesanan baru ke tutor melalui WhatsApp | Kepala Divisi Operasional dan Administrasi | Ditunda ke roadmap fase 3 | Selesai (tercatat di roadmap) |
| CR-003 | P15, 6 Desember 2026 | Orang tua boleh membayar tunai langsung kepada tutor | Kepala Divisi Operasional dan Administrasi | Ditolak | Selesai |

---

## 2. CR-001 Kode promo untuk siswa bimbel (Kartu Kejutan Pasar P14)

### 2.1 Catat

| Unsur | Isi |
|---|---|
| Permintaan mitra (apa adanya) | "Orang tua siswa bimbel kami perlu alasan untuk mencoba les privat. Mohon sediakan kode promo diskon 10% untuk pesanan pertama mereka, dan kodenya bisa kami bagikan saat pembagian rapor." |
| Peminta | Kepala Divisi Pemasaran dan Layanan Pelanggan |
| Diterima oleh | Indah Khoerunisa (CEO / PO) |
| Waktu | Briefing P14, 29 November 2026 |

### 2.2 Analisis dampak

| Domain | Dampak | Perkiraan usaha |
|---|---|---|
| Bisnis | Harus diputuskan siapa yang menanggung potongan (platform atau tutor) dan apakah komisi 15% dihitung dari harga sebelum atau sesudah diskon | Sedang |
| Data | Tabel baru `kode_promo` (kode, persentase, kuota, masa berlaku); kolom potongan pada `pesanan`; check constraint persentase 1–100 | Sedang |
| Aplikasi | Isian kode di halaman pemesanan; validasi kode, kuota, dan pesanan pertama; halaman admin untuk mengelola promo; perhitungan total, komisi, dan pencairan dana berubah | Tinggi |
| Teknologi | Tidak ada perubahan hosting; nominal yang ditagih (halaman konfirmasi pembayaran dan webhook) adalah nominal setelah diskon | Rendah |
| Jadwal | Sekitar 5 hari kerja termasuk pengujian; mengganggu persiapan pengujian pengguna P15 | 5 hari |
| Risiko | Bila diterima: kesalahan perhitungan pembayaran dan komisi tepat sebelum pengujian. Bila ditolak: peluang promosi ke siswa bimbel tertunda | |

### 2.3 Keputusan

| Unsur | Isi |
|---|---|
| Keputusan awal (P14) | Ditunda ke roadmap fase 3 bersama paket kerja pembayaran (WP6), karena promo mengubah perhitungan pembayaran, komisi, dan pencairan dana yang saat itu belum stabil |
| Keputusan akhir | **Diterima dan dikerjakan pada MVP v1.0** |
| Alasan perubahan keputusan | Setelah pembayaran simulasi berjalan stabil di semua lingkungan, risiko perhitungan dapat dibatasi dengan dua aturan: potongan ditanggung platform dan komisi tetap dihitung dari harga sebelum diskon. Dengan aturan itu, bagian tutor dan pencairan dana tidak berubah, sehingga yang terdampak hanya pendapatan platform. |
| Aturan bisnis yang ditetapkan | Hanya untuk pesanan pertama orang tua dan satu kali per akun; potongan ditanggung platform; komisi dari harga sebelum diskon; pendapatan bersih platform = komisi − potongan; pesanan yang ditolak, batal, atau kedaluwarsa sebelum dibayar tidak menghabiskan kuota; persentase dibatasi 1–99% di formulir admin agar tagihan tidak menjadi Rp0 |
| Dampak pada backlog | User story "Sebagai orang tua, saya dapat memakai kode promo pada pesanan pertama" naik dari Could have fase 3 ke MVP v1.0 |
| Implementasi | PR #22 (`2bdc6b5`), dirilis di `main` melalui PR #23 (`874e744`) pada 7 Desember 2026: tabel `kode_promo`, kolom `pesanan.id_promo` dan `pesanan.potongan`, 4 check constraint, 7 route admin Kode promo, potongan promo dan komisi bersih di laporan admin, serta kode contoh `BIMBEL10` |
| Dokumen yang diperbarui | [ERD dan daftar tabel](../02_Data/README.md), [daftar route](../08_Source/daftar-route.md), [alur program](../08_Source/alur-program.md), [CHANGELOG](../08_Source/CHANGELOG.md), [roadmap](../05_Opportunities/02_Architecture_Roadmap.md) |
| Diputuskan oleh | Indah Khoerunisa (CEO / PO) |

### 2.4 Komunikasi ke mitra

| Unsur | Isi |
|---|---|
| Disampaikan kepada | Kepala Divisi Pemasaran dan Layanan Pelanggan |
| Cara penyampaian | Pesan tertulis setelah P14, dilampiri analisis dampak |
| Tanggapan mitra | Diterima; sementara promosi ke orang tua siswa bimbel dilakukan melalui brosur saat pembagian rapor tanpa potongan harga |
| Pembaruan | Setelah keputusan akhir, mitra diberi tahu bahwa kode promo tersedia di v1.0 dan kode baru dibuat admin melalui menu Kode promo; kode dapat dibagikan saat pembagian rapor sesuai permintaan awal |

---

## 3. CR-002 Notifikasi pesanan melalui WhatsApp

### 3.1 Catat

| Unsur | Isi |
|---|---|
| Permintaan mitra (apa adanya) | "Tutor jarang membuka email. Pesanan baru sebaiknya dikirim lewat WhatsApp supaya tutor cepat menerima atau menolak." |
| Peminta | Kepala Divisi Operasional dan Administrasi |
| Diterima oleh | Indah Khoerunisa (CEO / PO) |
| Waktu | P15 |

### 3.2 Analisis dampak

| Domain | Dampak | Perkiraan usaha |
|---|---|---|
| Bisnis | Perlu akun WhatsApp Business resmi milik mitra dan biaya per pesan | Sedang |
| Data | Persetujuan tutor menerima pesan WhatsApp; nomor HP tutor harus valid | Rendah |
| Aplikasi | Kanal notifikasi baru di layanan notifikasi (A10) | Sedang |
| Teknologi | Integrasi WhatsApp Business API (A2) sebagai layanan pihak ketiga | Sedang |
| Jadwal | Tidak dapat selesai sebelum feature freeze akhir P15 | Lebih dari 5 hari |
| Risiko | Bila diterima sekarang: melanggar feature freeze. Bila ditunda: tutor tetap menerima notifikasi di aplikasi dan email | |

### 3.3 Keputusan

| Unsur | Isi |
|---|---|
| Keputusan | **Ditunda ke roadmap fase 3** (WP7, layanan notifikasi A10) |
| Alasan | Sesuai laporan TOGAF, notifikasi WhatsApp memang direncanakan melalui A10 dan A2. Akun WhatsApp Business dan akses uji perlu diajukan mitra lebih dulu. |
| Dampak pada backlog | Tidak ada perubahan pada MVP; aktivitas WBS 3.2.1 pada roadmap mencakup notifikasi WhatsApp |
| Diputuskan oleh | Indah Khoerunisa (CEO / PO) |

### 3.4 Komunikasi ke mitra

| Unsur | Isi |
|---|---|
| Disampaikan kepada | Kepala Divisi Operasional dan Administrasi |
| Cara penyampaian | Disampaikan langsung saat P15 |
| Tanggapan mitra | Diterima; mitra akan mengajukan akun WhatsApp Business pada fase 2 |

---

## 4. CR-003 Pembayaran tunai langsung ke tutor

### 4.1 Catat

| Unsur | Isi |
|---|---|
| Permintaan mitra (apa adanya) | "Sebagian orang tua lebih nyaman membayar tunai. Bisakah tutor menerima uang langsung saat les?" |
| Peminta | Kepala Divisi Operasional dan Administrasi |
| Diterima oleh | Indah Khoerunisa (CEO / PO) |
| Waktu | P15 |

### 4.2 Analisis dampak

| Domain | Dampak | Perkiraan usaha |
|---|---|---|
| Bisnis | Komisi platform tidak dapat dipungut otomatis; pendapatan utama model bisnis hilang | Tinggi |
| Data | Pembayaran tidak tercatat, sehingga laporan transaksi dan rekonsiliasi tidak lengkap | Tinggi |
| Aplikasi | Perlu alur konfirmasi pembayaran manual oleh tutor | Sedang |
| Teknologi | Tidak ada | Rendah |
| Jadwal | Tidak sempat sebelum feature freeze | – |
| Risiko | Sengketa pembayaran antara orang tua dan tutor tanpa bukti; bertentangan dengan prinsip P3 (konsistensi data) dan P9 (kepatuhan) | |

### 4.3 Keputusan

| Unsur | Isi |
|---|---|
| Keputusan | **Ditolak** |
| Alasan | Pembayaran tunai menghilangkan pencatatan transaksi, komisi, dan perlindungan bagi orang tua. Kebutuhan orang tua yang tidak memakai rekening bank dijawab dengan metode pembayaran gerai ritel melalui payment gateway pada fase 3. |
| Dampak pada backlog | Tidak ada; pilihan metode pembayaran gerai ritel dicatat sebagai bahan pemilihan payment gateway (WP6) |
| Diputuskan oleh | Indah Khoerunisa (CEO / PO) |

### 4.4 Komunikasi ke mitra

| Unsur | Isi |
|---|---|
| Disampaikan kepada | Kepala Divisi Operasional dan Administrasi |
| Cara penyampaian | Disampaikan langsung saat P15 beserta alasannya |
| Tanggapan mitra | Diterima dengan catatan metode pembayaran gerai ritel disediakan pada fase 3 |

---

## 5. Cara menambah CR baru

1. Tambahkan satu baris pada tabel ringkasan dengan nomor berikutnya (CR-004 dan seterusnya).
2. Salin Bagian 2 dan isi keempat langkahnya.
3. Klasifikasikan CR sesuai [Change Management](Change_Management.md#3-klasifikasi-perubahan) agar jalur keputusannya jelas.
4. Bila keputusan mengubah backlog atau desain, perbarui dokumen terkait (user story, ERD, ADR, atau roadmap) dan cantumkan nomor CR-nya.
