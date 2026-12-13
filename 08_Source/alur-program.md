# Alur Program EduLink Tutor: dari Registrasi sampai Pesanan Selesai

**Penanggung jawab:** Programmer + Database (Muhamad Maulana Riski) | **Acuan kode:** [EduLink](https://github.com/MelloWCat-Meow/EduLink) branch `main`, commit `874e744` (7 Desember 2026)

## Pengantar dan cara ganti akun

Satu pesanan EduLink Tutor melibatkan tiga peran yang bergantian: orang tua memesan dan membayar, tutor menerima dan mengajar, admin memverifikasi tutor dan memutus sengketa. Dokumen ini mengikuti satu pesanan dari registrasi sampai selesai, dengan logika aplikasi di setiap langkah. Langkah bertanda **\[QA\]** hanya ada di branch pengujian (`feature/QA-Test`) untuk mempercepat waktu; di production, langkah itu terjadi dengan menunggu waktu sungguhan.

Ganti akun di branch QA: buka `/qa`, bagian **Ganti akun cepat**, lalu tekan **Masuk** di akun tujuan. Tanpa panel, keluar lalu masuk lagi lewat `/masuk`. Semua email berakhiran `@edulink.test`.

| Peran | Akun yang dipakai di dokumen ini | Kata sandi |
| --- | --- | --- |
| Orang tua | akun baru hasil registrasi (contoh: `lan.ortu@edulink.test`), atau `agus.setiawan` yang belum pernah memesan | orangtua123 untuk akun contoh |
| Tutor | `galih.prakoso` (pendaftar draf) untuk alur registrasi tutor; `rina.marlina` (terverifikasi) untuk alur pesanan | tutor12345 |
| Admin | `admin` | admin12345 |

Setiap langkah di bawah diawali akun yang sedang dipakai: **Orang tua**, **Tutor**, **Admin**, atau **Sistem** (berjalan otomatis tanpa akun).

## Status pesanan dan sesi

Pesanan berpindah status hanya lewat aturan aplikasi; tidak ada akun yang bisa mengubah status secara langsung.

| Status pesanan | Arti | Pindah karena |
| --- | --- | --- |
| Menunggu konfirmasi tutor | Pesanan baru, slot tutor ditahan 24 jam | Orang tua mengonfirmasi pesanan |
| Menunggu pembayaran | Tutor menerima; orang tua punya 24 jam membayar | Tutor menekan Terima |
| Dibayar | Pembayaran berhasil, semua sesi sudah dibuat | Orang tua mengonfirmasi pembayaran |
| Selesai | Semua sesi tuntas | Sistem, saat sesi terakhir dikonfirmasi |
| Ditolak | Tutor menolak | Tutor menekan Tolak |
| Batal | Kedaluwarsa 24 jam, pembayaran terlambat, atau dibatalkan | Sistem, tutor (sebelum dibayar), atau admin |

| Status sesi | Arti |
| --- | --- |
| (belum dicatat) | Sesi terjadwal; tutor belum mencatat kehadiran |
| Menunggu konfirmasi | Tutor sudah mencatat; orang tua punya 48 jam |
| Dikonfirmasi / Dikonfirmasi otomatis | Sesi sah; bagian tutor masuk saldo tersedia |
| Disanggah | Orang tua menyanggah; menjadi keluhan untuk admin |
| Tidak sah | Admin menerima sanggahan; nilai sesi dikembalikan ke orang tua |

## Alur langkah demi langkah

Akun berganti 12 kali antara orang tua, tutor, dan admin dari registrasi sampai dana tutor cair. Setiap langkah menyebut siapa yang bertindak, apa yang dilakukan, dan logika yang dijalankan aplikasi.

```mermaid
flowchart TB
    subgraph OT[Orang tua]
        O1[Daftar akun<br/>isi data anak]
        O3[Cari dan pesan<br/>slot ditahan 24 jam]
        O5[Bayar simulasi<br/>komisi dikunci]
        O8[Konfirmasi sesi<br/>dalam 48 jam]
        O10[Beri ulasan]
    end
    subgraph TU[Tutor]
        T1[Daftar tutor<br/>5 langkah lalu kirim]
        T4[Terima pesanan<br/>tagihan 24 jam]
        T7[Catat kehadiran<br/>setelah sesi mulai]
        T10[Ajukan pencairan<br/>minimal Rp10.000]
    end
    subgraph AD[Admin]
        A2[Verifikasi tutor]
        A8[Putus sanggahan<br/>sah atau tidak sah]
        A11[Setujui pencairan<br/>lalu tandai dibayar]
    end
    subgraph SI[Sistem]
        S6[Buat semua sesi<br/>satu tiap minggu]
        S8[Sah otomatis<br/>bila diam 48 jam]
        S9[Pesanan selesai<br/>semua sesi tuntas]
    end
    T1 --> A2 --> O3
    O1 --> O3 --> T4 --> O5 --> S6 --> T7
    T7 --> O8
    T7 --> S8
    O8 -- sanggah --> A8
    O8 --> S9
    A8 --> S9
    S8 --> S9
    T7 -. diulang tiap sesi .-> T7
    S9 --> O10
    S9 --> T10 --> A11
```

Baca dari atas ke bawah: setiap kotak ada di kolom pihak yang bertindak, dan setiap panah adalah saat akun harus berganti. Kotak sistem berjalan sendiri tanpa ada yang masuk.

### A. Registrasi orang tua

1. **Tamu** membuka `/daftar` dan mengisi nama, email, nomor HP Indonesia, kata sandi (minimal 8 karakter) dan konfirmasinya, lalu mencentang persetujuan Syarat dan Kebijakan Privasi.
   - Logika: email harus belum terdaftar; tanpa centang persetujuan, pendaftaran ditolak. Berhasil = akun berperan orang tua dibuat dan langsung masuk.
2. **Orang tua** menambah data anak: nama dan jenjang (SD, SMP, atau SMA).
   - Logika: jenjang anak menentukan mata pelajaran yang boleh dipesan untuknya.

### B. Registrasi dan verifikasi tutor

3. **Tamu** membuka `/daftar-tutor`, mengisi email, kata sandi, dan persetujuan.
   - Logika: email tidak boleh sudah dipakai akun lain atau data tutor internal. Status tutor menjadi **draf**.
4. **Tutor** melengkapi lima langkah pendaftaran:
   - Data diri: nama dan nomor HP.
   - Profil: pendidikan, institusi, jurusan, kompetensi dan pengalaman (minimal 20 karakter), jenjang dan mata pelajaran yang diajar, tarif Rp25.000 sampai Rp500.000 per jam, kecamatan, layanan (online atau kunjungan rumah), foto opsional.
   - Dokumen: ijazah, KTP, sertifikat; disimpan di penyimpanan privat yang hanya bisa dibuka pemilik dan admin.
   - Jadwal: slot hari dan jam (06.00 sampai 21.00, maksimal 21 slot).
   - Kirim. Logika: bagian yang belum lengkap ditandai dan pengiriman ditolak. Berhasil = status **menunggu verifikasi**, data terkunci.
5. **Ganti ke Admin.** Menu Verifikasi tutor, buka pendaftar, periksa dokumen, lalu pilih **Setujui**, **Minta perbaikan** per bagian, atau **Tolak** dengan alasan.
   - Logika: setiap keputusan dicatat di riwayat verifikasi. Minta perbaikan membuka kembali bagian itu untuk diubah tutor; tolak menghentikan pendaftaran.
6. **Ganti ke Tutor.** Tutor terverifikasi masuk ke Area Tutor (`/area-tutor`).
   - Logika: tutor tampil di pencarian hanya bila terverifikasi, akunnya aktif, dan tarif serta kecamatan terisi.

Tutor internal (sudah terdata, belum punya akun) tidak mendaftar: ia membuka `/aktivasi-tutor`, meminta tautan aktivasi, lalu membuat kata sandi. Di branch QA, langkah 3 sampai 6 bisa dilewati dengan memakai tutor yang sudah terverifikasi (`rina.marlina`).

### C. Pemesanan

7. **Ganti ke Orang tua.** Buka `/tutor`, saring menurut mata pelajaran, jenjang, kecamatan, tarif, dan rating, lalu buka profil tutor.
8. **Orang tua** menekan **Pesan tutor ini** dan mengisi: anak, mata pelajaran, slot jadwal, mode (online atau kunjungan, sesuai layanan tutor), durasi, tanggal mulai, jumlah pertemuan, dan kode promo (opsional). Lalu **Periksa pesanan** dan **Konfirmasi pesanan**.
   - Logika tanggal: paling cepat besok, paling lambat 60 hari lagi, dan harinya harus sama dengan hari slot. **\[QA\]** boleh hari ini.
   - Logika harga: total = tarif per jam × durasi × jumlah pertemuan. Kode promo hanya untuk pesanan pertama dan satu kali per akun; potongannya disimpan di pesanan.
   - Logika status: pesanan menjadi **Menunggu konfirmasi tutor**, slot ditahan 24 jam supaya tidak dipesan orang lain, dan tutor mendapat notifikasi.
9. **Ganti ke Tutor.** Menu Pesanan, buka pesanan, lalu **Terima** atau **Tolak** dengan alasan.
   - Terima: status **Menunggu pembayaran**, slot ditahan 24 jam lagi, orang tua mendapat tagihan.
   - Tolak: status **Ditolak**, slot dilepas, kode promo kembali bisa dipakai.
   - Tidak dijawab 24 jam: **Sistem** membatalkan pesanan. **\[QA\]** Lewatkan batas 24 jam.

### D. Pembayaran (simulasi)

10. **Ganti ke Orang tua.** Di detail pesanan, pilih cara bayar (virtual account, QRIS, atau e-wallet), tekan **Bayar**, lalu di halaman konfirmasi tekan **Konfirmasi pembayaran**.
    - Logika: jumlah yang ditagih = total dikurangi potongan promo. Berhasil = status **Dibayar**, persentase komisi dikunci dan dicatat, dan **semua sesi dibuat otomatis**: satu per minggu mulai tanggal mulai, pada jam slot, sebanyak jumlah pertemuan. Tutor mendapat notifikasi.
    - Pengaman: klik ganda tidak membayar dua kali; hanya pemilik pesanan yang bisa membayar; pembayaran setelah batas 24 jam ditolak dan pesanan dibatalkan. Gagal = boleh dicoba lagi sebelum batas.

### E. Pelaksanaan sesi

11. **Ganti ke Tutor.** Siapkan sesi:
    - Sesi online: isi tautan Google Meet atau Zoom di detail pesanan (berlaku untuk semua sesi) atau per sesi.
    - Kontak: tombol WhatsApp menghubungkan orang tua dan tutor untuk pesanan yang sudah dibayar.
    - **Sistem** mengirim pengingat H-1 pukul 07.00 kepada orang tua dan tutor, dan menegur tutor bila tautan meeting sesi online belum diisi.
    - Jadwal ulang (opsional): tutor atau orang tua mengajukan waktu baru (06.00 sampai 21.00, dengan alasan) untuk sesi yang masih lebih dari 24 jam lagi; pihak lain menyetujui atau menolak; maksimal 2 kali per sesi. Tidak dijawab sampai waktu sesi semula = kedaluwarsa.
12. **Tutor**, setelah waktu sesi dimulai, membuka menu **Sesi** dan mencatat **Terlaksana** atau **Siswa tidak hadir** (catatan opsional). **\[QA\]** Majukan sesi ke sekarang.
    - Logika: hanya untuk pesanan Dibayar, hanya sekali per sesi, dan tidak bisa sebelum waktu mulai sesi. Sesi menjadi **Menunggu konfirmasi**; bagian tutor untuk sesi itu tampil sebagai dana ditahan.
13. **Ganti ke Orang tua.** Dalam 48 jam, pilih **Konfirmasi sesi** atau **Sanggah** dengan alasan.
    - Konfirmasi: sesi sah, bagian tutor pindah ke saldo tersedia.
    - Diam 48 jam: **Sistem** mengonfirmasi otomatis dengan hasil yang sama. **\[QA\]** Anggap sesi dicatat lebih dari 48 jam lalu.
    - Sanggah: sesi **Disanggah** dan otomatis menjadi keluhan. Lanjut ke langkah 14.
14. **Ganti ke Admin** (hanya bila disanggah). Menu Keluhan, buka sanggahan, lalu **Sesi sah** atau **Sesi tidak sah** dengan alasan.
    - Sah: sesi menjadi hak tutor.
    - Tidak sah: tutor tidak dibayar untuk sesi itu, dan muncul pengembalian dana kepada orang tua sebesar yang dibayar untuk sesi itu.
15. Langkah 12 sampai 14 diulang untuk setiap sesi pesanan.

### F. Selesai dan pencairan

16. **Sistem**: begitu sesi terakhir tuntas (dikonfirmasi, dikonfirmasi otomatis, atau diputus admin), pesanan menjadi **Selesai** dan slot tutor dilepas. Tutor tidak punya tombol "selesai"; penutupnya adalah konfirmasi sesi terakhir.
17. **Ganti ke Orang tua.** Beri ulasan (nilai dan komentar), satu kali per pesanan selesai. Rating tutor dihitung dari ulasan yang tidak disembunyikan admin.
18. **Ganti ke Tutor.** Menu Pendapatan: isi rekening (nomor disimpan terenkripsi), lalu ajukan pencairan dengan nominal minimal Rp10.000 dan tidak melebihi saldo tersedia. Hanya satu pengajuan boleh menunggu.
19. **Ganti ke Admin.** Menu Pencairan dana: **Setujui**, transfer dilakukan di luar aplikasi, lalu **Tandai dibayar**. Saldo tersedia tutor berkurang. Ringkasan admin mencatat transaksi, komisi, potongan promo, dan komisi bersih.

## Cabang alur dan aturan penting

Selain alur utama, pesanan bisa berhenti atau berbelok di titik-titik berikut. Semua pembatalan melepas slot jadwal tutor.

| Kejadian | Oleh | Hasil | Uji di QA |
| --- | --- | --- | --- |
| Tutor menolak pesanan | Tutor | Ditolak; kode promo kembali bisa dipakai | Langsung |
| Tutor tidak menjawab 24 jam | Sistem | Batal (kedaluwarsa) | \[QA\] Lewatkan batas 24 jam |
| Orang tua tidak membayar 24 jam | Sistem | Batal | \[QA\] Lewatkan batas 24 jam |
| Pembayaran gagal | Orang tua | Pesanan tetap Menunggu pembayaran; boleh bayar lagi | Tombol Gagalkan |
| Pembayaran setelah batas waktu | Sistem | Pembayaran ditolak, pesanan Batal, tanpa komisi | \[QA\] Simulasikan pembayaran terlambat |
| Tutor membatalkan sebelum dibayar | Tutor | Batal dengan alasan | Langsung |
| Pesanan sudah dibayar perlu dibatalkan | Admin | Batal; sesi yang belum dicatat dikembalikan ke orang tua | Langsung |
| Orang tua menyanggah sesi | Orang tua, lalu Admin | Keluhan; admin memutus sah atau tidak sah | Langsung |
| Jadwal ulang tidak dijawab | Sistem | Kedaluwarsa; sesi tetap di waktu semula | \[QA\] Lewatkan batas jadwal ulang |
| Akun dinonaktifkan admin | Admin | Akun keluar pada permintaan berikutnya; pesanan yang masih ditahan dibatalkan | Langsung |

Aturan yang sering ditanyakan:

- Tutor tidak bisa membatalkan pesanan yang sudah dibayar. Ia mengajukan keluhan atau meminta admin membatalkan.
- Tutor tidak bisa menandai pesanan selesai. Pesanan selesai otomatis setelah semua sesi dikonfirmasi.
- Kehadiran tidak bisa dicatat sebelum waktu mulai sesi, dan hanya sekali per sesi.
- Uang tutor tidak cair sebelum sesi dikonfirmasi orang tua atau lewat 48 jam.
- Perubahan persentase komisi oleh admin hanya berlaku untuk pesanan yang dibayar sesudahnya.
- Mengubah atau menonaktifkan kode promo tidak mengubah pesanan yang sudah memakainya.

## Alur uang

Orang tua membayar setelah potongan, tutor menerima bagian dari harga normal, dan platform menanggung potongan promo. Contoh: tarif Rp75.000 per jam, 1 jam, 4 pertemuan, kode BIMBEL10 (10%), komisi 15%.

| Komponen | Rumus | Rupiah |
| --- | --- | --- |
| Harga normal (total) | 75.000 × 1 × 4 | 300.000 |
| Potongan promo | 10% × 300.000 | 30.000 |
| Dibayar orang tua | 300.000 − 30.000 | 270.000 |
| Komisi platform | 15% × 300.000 (harga normal) | 45.000 |
| Bagian tutor | 300.000 − 45.000 | 255.000 |
| Pendapatan bersih platform | 45.000 − 30.000 | 15.000 |

Uang berpindah per sesi: setiap sesi bernilai Rp75.000 dengan bagian tutor Rp63.750. Bagian itu berstatus **dana ditahan** sejak pesanan dibayar sampai sesinya dikonfirmasi, lalu menjadi **saldo tersedia** yang bisa dicairkan. Bila admin membatalkan pesanan setelah 1 sesi terlaksana, orang tua menerima kembali 3 × Rp67.500 = Rp202.500, yaitu nilai yang benar-benar dibayar untuk 3 sesi yang tersisa.

Transfer pencairan dan pengembalian dana dilakukan admin di luar aplikasi, lalu dicatat; aplikasi tidak memindahkan uang sungguhan.
