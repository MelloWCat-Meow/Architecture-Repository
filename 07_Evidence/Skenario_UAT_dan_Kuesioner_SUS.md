# Rancangan Skenario UAT dan Kuesioner SUS – EduLink Tutor

## 1. Pendahuluan

Dokumen ini berisi rancangan skenario *User Acceptance Testing* (UAT) dan kuesioner *System Usability Scale* (SUS) untuk aplikasi EduLink Tutor. Dokumen disusun sebagai persiapan pelaksanaan pengujian oleh calon pengguna atau perwakilan pengguna untuk mengetahui apakah fungsi aplikasi telah sesuai dengan kebutuhan serta seberapa mudah aplikasi digunakan.

UAT dilakukan dengan memberikan tugas kepada pengguna berdasarkan alur penggunaan aplikasi. Pengguna diminta menyelesaikan tugas tanpa diberikan petunjuk langkah demi langkah agar pengujian dapat menggambarkan kemudahan penggunaan aplikasi secara lebih objektif.

Pengujian mencakup sembilan skenario yang melibatkan peran orang tua/siswa, tutor, Divisi Akademik dan Mutu, Finance, Operations, dan Admin. Setelah menyelesaikan tugas UAT, pengguna diminta mengisi kuesioner SUS untuk memberikan penilaian terhadap kemudahan penggunaan aplikasi.

## 2. Rancangan Skenario UAT

Skenario UAT disusun berdasarkan kebutuhan dan *use case* aplikasi EduLink Tutor. Setiap skenario memiliki tujuan, peran pengguna, serta target waktu penyelesaian.

| ID | Skenario Pengujian | Use Case | Pengguna yang Diuji | Target Waktu |
|---|---|---|---|---|
| S01 | Melakukan registrasi dan login sebagai orang tua/siswa | UC01 | Orang tua/siswa | ≤ 3 menit |
| S02 | Melakukan registrasi sebagai tutor dan mengunggah dokumen persyaratan | UC02 | Tutor | ≤ 8 menit |
| S03 | Memeriksa dan memverifikasi pendaftaran tutor | UC03 | Divisi Akademik dan Mutu | ≤ 3 menit |
| S04 | Mengubah informasi profil dan mengatur jadwal ketersediaan | UC04 | Tutor | ≤ 3 menit |
| S05 | Mencari tutor berdasarkan kebutuhan dan melakukan pemesanan | UC05, UC06 | Orang tua/siswa | < 3 menit |
| S06 | Melihat dan memberikan respons terhadap pesanan yang masuk | UC07 | Tutor | ≤ 1 menit |
| S07 | Menyelesaikan pembayaran pesanan tutor | UC08 | Orang tua/siswa, diamati oleh Finance | ≤ 2 menit |
| S08 | Memberikan penilaian dan ulasan setelah pesanan selesai | UC09 | Orang tua/siswa | ≤ 1 menit |
| S09 | Memantau pesanan dan menangani keluhan pengguna | UC10 | Operations dan Admin | ≤ 3 menit |

### 2.1 Panduan Pelaksanaan UAT

Pelaksanaan UAT dilakukan dengan tahapan berikut:

1. Penguji menyiapkan aplikasi EduLink Tutor dan akun sesuai dengan peran pengguna yang akan diuji.
2. Pengguna diberikan penjelasan singkat mengenai tujuan pengujian tanpa menunjukkan langkah-langkah penyelesaian tugas.
3. Pengguna diminta menjalankan skenario sesuai dengan tugas yang diberikan.
4. Pengamat mencatat waktu penyelesaian setiap tugas, kesalahan yang terjadi, bantuan yang diminta, serta komentar atau kendala yang disampaikan pengguna.
5. Setiap skenario dinilai berdasarkan keberhasilan pengguna menyelesaikan tugas dan kesesuaiannya dengan target waktu.
6. Setelah seluruh skenario selesai, pengguna diminta mengisi kuesioner SUS.

### 2.2 Formulir Pencatatan Hasil UAT

Formulir berikut digunakan untuk mencatat hasil pelaksanaan setiap skenario. Kolom hasil pengujian diisi setelah UAT benar-benar dilaksanakan.

| ID | Waktu Aktual | Status Penyelesaian | Kesalahan/Kendala | Bantuan yang Diminta | Catatan Pengamat |
|---|---|---|---|---|---|
| S01 | Belum diuji | Belum diuji | - | - | - |
| S02 | Belum diuji | Belum diuji | - | - | - |
| S03 | Belum diuji | Belum diuji | - | - | - |
| S04 | Belum diuji | Belum diuji | - | - | - |
| S05 | Belum diuji | Belum diuji | - | - | - |
| S06 | Belum diuji | Belum diuji | - | - | - |
| S07 | Belum diuji | Belum diuji | - | - | - |
| S08 | Belum diuji | Belum diuji | - | - | - |
| S09 | Belum diuji | Belum diuji | - | - | - |

**Keterangan status penyelesaian:**
- **Berhasil:** pengguna dapat menyelesaikan tugas sesuai tujuan skenario.
- **Berhasil dengan kendala:** pengguna dapat menyelesaikan tugas, tetapi mengalami kesulitan atau membutuhkan bantuan.
- **Tidak berhasil:** pengguna tidak dapat menyelesaikan tugas sesuai tujuan skenario.

## 3. Kuesioner System Usability Scale (SUS)

### 3.1 Petunjuk Pengisian

Kuesioner SUS digunakan untuk mengetahui tingkat kemudahan penggunaan aplikasi EduLink Tutor berdasarkan pengalaman pengguna setelah mencoba aplikasi.

Responden diminta memberikan penilaian terhadap setiap pernyataan berdasarkan pengalaman mereka. Penilaian menggunakan skala 1 sampai 5 dengan keterangan sebagai berikut:

| Skor | Keterangan |
|---|---|
| 1 | Sangat Tidak Setuju |
| 2 | Tidak Setuju |
| 3 | Netral |
| 4 | Setuju |
| 5 | Sangat Setuju |

### 3.2 Daftar Pernyataan SUS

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

**Catatan:** Kolom skor diisi oleh responden setelah menyelesaikan UAT. Pernyataan nomor ganjil merupakan pernyataan positif, sedangkan nomor genap merupakan pernyataan negatif.

## 4. Metode Perhitungan Skor SUS

Perhitungan skor SUS dilakukan berdasarkan sepuluh pernyataan yang telah dijawab oleh setiap responden. Setiap jawaban memiliki skor 1 sampai 5.

Aturan perhitungan skor adalah sebagai berikut:

- Pernyataan nomor ganjil (1, 3, 5, 7, dan 9): skor kontribusi diperoleh dari nilai jawaban dikurangi 1.
- Pernyataan nomor genap (2, 4, 6, 8, dan 10): skor kontribusi diperoleh dari 5 dikurangi nilai jawaban.
- Seluruh skor kontribusi dijumlahkan, kemudian dikalikan dengan 2,5.

Rumus perhitungan:

**Skor SUS = (Jumlah skor kontribusi seluruh pernyataan) × 2,5**

Skor SUS berada pada rentang 0 sampai 100. Semakin tinggi skor yang diperoleh, semakin baik tingkat persepsi kemudahan penggunaan aplikasi.

### 4.1 Target Penilaian

Target rata-rata skor SUS yang ditetapkan oleh tim adalah **minimal 68**. Nilai tersebut digunakan sebagai acuan evaluasi tingkat kemudahan penggunaan aplikasi EduLink Tutor.

Apabila rata-rata skor belum mencapai target, tim akan meninjau kembali bagian antarmuka atau alur penggunaan yang dianggap menyulitkan pengguna.

### 4.2 Formulir Rekapitulasi Skor SUS

| No. Responden | Jumlah Skor Kontribusi | Skor SUS |
|---|---|---|
| R01 | Belum diisi | Belum dihitung |
| R02 | Belum diisi | Belum dihitung |
| R03 | Belum diisi | Belum dihitung |
| R04 | Belum diisi | Belum dihitung |
| R05 | Belum diisi | Belum dihitung |

**Rata-rata Skor SUS:** Belum dihitung.

**Target Tim:** ≥ 68.

*Catatan: Jumlah responden pada tabel dapat disesuaikan dengan jumlah pengguna yang benar-benar mengikuti UAT.*

## 5. Pembagian Tanggung Jawab

Pelaksanaan UAT melibatkan beberapa peran dengan tanggung jawab sebagai berikut:

| Peran | Tanggung Jawab |
|---|---|
| SA/UI-UX | Menyusun skenario UAT, menyiapkan kuesioner SUS, mengamati pelaksanaan pengujian, serta mencatat pengalaman dan kendala pengguna. |
| Pengguna/Perwakilan Pengguna | Menjalankan tugas berdasarkan skenario UAT dan mengisi kuesioner SUS setelah pengujian. |
| QA | Melakukan pengujian fungsional berdasarkan test case black-box serta mencatat hasil pengujian dan defect yang ditemukan. |
| Tim Pengembang | Menindaklanjuti perbaikan aplikasi berdasarkan hasil evaluasi dan temuan pengujian. |

## 6. Penutup

Dokumen ini merupakan rancangan instrumen pengujian yang akan digunakan dalam pelaksanaan UAT aplikasi EduLink Tutor. Sembilan skenario pengujian disiapkan untuk mengevaluasi alur penggunaan berdasarkan peran pengguna, sedangkan kuesioner SUS digunakan untuk mengukur persepsi kemudahan penggunaan aplikasi.

Hasil pelaksanaan UAT, catatan kendala, jawaban kuesioner, dan perhitungan skor SUS akan dilengkapi setelah pengujian dilaksanakan. Hasil tersebut selanjutnya digunakan sebagai bahan evaluasi dan penyusunan laporan UAT.
