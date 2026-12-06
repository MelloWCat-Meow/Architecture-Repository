# Pengujian Usability Menggunakan System Usability Scale (SUS) – EduLink Tutor

## 1. Pendahuluan

Dokumen ini menjelaskan rancangan pengujian usability aplikasi EduLink Tutor menggunakan metode *System Usability Scale* (SUS). Pengujian dilakukan untuk mengetahui persepsi pengguna terhadap kemudahan penggunaan aplikasi setelah mereka mencoba fitur-fitur yang sesuai dengan perannya.

Pengujian melibatkan tiga jenis pengguna, yaitu orang tua/siswa, tutor, dan admin. Setiap responden mencoba aplikasi berdasarkan hak akses dan fitur yang tersedia untuk perannya, kemudian mengisi kuesioner SUS. Penilaian berfokus pada pengalaman penggunaan aplikasi secara keseluruhan, bukan pada pengujian penerimaan sistem melalui skenario UAT.

## 2. Responden Pengujian

Responden pengujian merupakan pengguna atau perwakilan pengguna dari tiga aktor utama EduLink Tutor.

| No. | Aktor | Ruang Lingkup Fitur yang Dicoba |
|---|---|---|
| 1 | Orang Tua/Siswa | Registrasi atau login, melihat halaman utama, mencari tutor, melihat detail tutor, melakukan pemesanan, melihat informasi pembayaran, serta memberikan penilaian apabila fitur tersebut tersedia pada akun demo. |
| 2 | Tutor | Registrasi atau login, melengkapi profil, mengatur jadwal ketersediaan, melihat pesanan masuk, serta memberikan respons terhadap pesanan apabila fitur tersebut tersedia. |
| 3 | Admin | Login, melihat dashboard, memeriksa data pendaftaran tutor, melakukan verifikasi tutor, serta mengelola atau memantau data sesuai hak akses admin yang tersedia. |

Fitur yang dicoba disesuaikan dengan implementasi aplikasi dan hak akses masing-masing aktor. Responden tidak diminta menjalankan skenario UAT atau dinilai berdasarkan target waktu penyelesaian tugas.

## 3. Prosedur Pengujian SUS

Pengujian dilakukan melalui tahapan berikut:

1. Menyiapkan aplikasi EduLink Tutor dan akun demo untuk masing-masing aktor.
2. Meminta responden mencoba aplikasi sesuai dengan peran yang telah ditentukan, yaitu orang tua/siswa, tutor, atau admin.
3. Memberikan kesempatan kepada responden untuk mengenali dan menggunakan fitur-fitur utama yang tersedia pada perannya.
4. Setelah mencoba aplikasi, responden mengisi kuesioner SUS berdasarkan pengalaman mereka.
5. Mengumpulkan jawaban seluruh responden untuk dihitung menjadi skor SUS.
6. Menghitung rata-rata skor SUS sebagai gambaran tingkat usability aplikasi EduLink Tutor.

Pengisian kuesioner dilakukan setelah responden mencoba aplikasi. Responden diminta menjawab berdasarkan pengalaman pribadi dan tidak diarahkan untuk memilih jawaban tertentu.

## 4. Kuesioner System Usability Scale (SUS)

### 4.1 Petunjuk Pengisian

Kuesioner SUS digunakan untuk mengetahui tingkat kemudahan penggunaan aplikasi EduLink Tutor berdasarkan pengalaman responden setelah mencoba aplikasi.

Responden diminta memberikan penilaian terhadap setiap pernyataan dengan skala 1 sampai 5. Pilih satu jawaban yang paling sesuai dengan pendapat masing-masing.

| Skor | Keterangan |
|---|---|
| 1 | Sangat Tidak Setuju |
| 2 | Tidak Setuju |
| 3 | Netral |
| 4 | Setuju |
| 5 | Sangat Setuju |

### 4.2 Daftar Pernyataan SUS

| No. | Pernyataan | Skor (1–5) |
|---|---|---|
| 1 | Saya merasa akan sering menggunakan aplikasi EduLink Tutor. | - |
| 2 | Saya merasa aplikasi EduLink Tutor terlalu rumit untuk digunakan. | - |
| 3 | Saya merasa aplikasi EduLink Tutor mudah digunakan. | - |
| 4 | Saya merasa membutuhkan bantuan orang lain untuk dapat menggunakan aplikasi EduLink Tutor. | - |
| 5 | Saya merasa fitur-fitur dalam aplikasi EduLink Tutor berjalan dengan baik dan saling terintegrasi. | - |
| 6 | Saya merasa terdapat banyak hal yang tidak konsisten dalam aplikasi EduLink Tutor. | - |
| 7 | Saya merasa sebagian besar orang akan dapat mempelajari penggunaan aplikasi EduLink Tutor dengan cepat. | - |
| 8 | Saya merasa aplikasi EduLink Tutor membingungkan untuk digunakan. | - |
| 9 | Saya merasa percaya diri ketika menggunakan aplikasi EduLink Tutor. | - |
| 10 | Saya perlu mempelajari banyak hal terlebih dahulu sebelum dapat menggunakan aplikasi EduLink Tutor. | - |

**Catatan:** Kolom skor diisi oleh masing-masing responden. Pernyataan nomor ganjil merupakan pernyataan positif, sedangkan nomor genap merupakan pernyataan negatif.

## 5. Metode Perhitungan Skor SUS

Perhitungan skor SUS dilakukan berdasarkan sepuluh pernyataan yang dijawab oleh setiap responden. Setiap jawaban memiliki skor 1 sampai 5.

Aturan perhitungan skor adalah sebagai berikut:

- Pernyataan nomor ganjil (1, 3, 5, 7, dan 9): skor kontribusi diperoleh dari nilai jawaban dikurangi 1.
- Pernyataan nomor genap (2, 4, 6, 8, dan 10): skor kontribusi diperoleh dari 5 dikurangi nilai jawaban.
- Seluruh skor kontribusi dijumlahkan, kemudian dikalikan dengan 2,5.

**Rumus perhitungan:**

**Skor SUS = (Jumlah skor kontribusi seluruh pernyataan) × 2,5**

Skor SUS berada pada rentang 0 sampai 100. Semakin tinggi skor yang diperoleh, semakin baik persepsi responden terhadap usability aplikasi.

### 5.1 Target Penilaian

Target rata-rata skor SUS yang ditetapkan oleh tim adalah **minimal 68**. Nilai tersebut digunakan sebagai acuan evaluasi usability aplikasi EduLink Tutor.

Apabila rata-rata skor belum mencapai target, tim dapat meninjau kembali tampilan antarmuka, navigasi, istilah, dan alur penggunaan yang mungkin menyulitkan responden.

### 5.2 Formulir Rekapitulasi Skor SUS

Tabel berikut digunakan untuk merekapitulasi hasil perhitungan setiap responden. Jumlah baris dapat ditambah sesuai jumlah responden yang berpartisipasi.

| No. Responden | Aktor | Jumlah Skor Kontribusi | Skor SUS |
|---|---|---|---|
| R01 | Orang Tua/Siswa | Belum diisi | Belum dihitung |
| R02 | Tutor | Belum diisi | Belum dihitung |
| R03 | Admin | Belum diisi | Belum dihitung |
| R04 | Belum ditentukan | Belum diisi | Belum dihitung |
| R05 | Belum ditentukan | Belum diisi | Belum dihitung |

**Rata-rata Skor SUS:** Belum dihitung.

**Target Tim:** ≥ 68.

## 6. Pembagian Tanggung Jawab

| Peran | Tanggung Jawab |
|---|---|
| SA/UI-UX | Menyiapkan instrumen kuesioner SUS, mengatur pelaksanaan pengisian, serta merekap dan menganalisis hasil penilaian usability. |
| Responden | Mencoba aplikasi sesuai perannya dan mengisi kuesioner SUS berdasarkan pengalaman penggunaan. |
| QA | Mendukung pemeriksaan fungsional aplikasi melalui pengujian black-box dan mencatat defect yang ditemukan sesuai pembagian tugas tim. |
| Tim Pengembang | Menindaklanjuti perbaikan aplikasi berdasarkan hasil evaluasi dan temuan pengujian. |

## 7. Penutup

Pengujian usability EduLink Tutor dilakukan menggunakan metode System Usability Scale (SUS) dengan melibatkan responden dari tiga aktor utama, yaitu orang tua/siswa, tutor, dan admin. Responden mencoba fitur aplikasi sesuai perannya, kemudian memberikan penilaian melalui sepuluh pernyataan SUS.

Hasil kuesioner dihitung untuk memperoleh skor SUS setiap responden dan rata-rata skor keseluruhan. Hasil tersebut digunakan untuk mengevaluasi persepsi kemudahan penggunaan aplikasi serta menjadi bahan pertimbangan dalam perbaikan antarmuka dan pengalaman pengguna.
