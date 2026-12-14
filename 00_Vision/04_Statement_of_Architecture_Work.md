# Statement of Architecture Work EduLink Tutor

> **Pemilik dokumen:** CEO / Product Owner (Indah Khoerunisa) &nbsp;|&nbsp; **Fase TOGAF:** Preliminary dan Fase A &nbsp;|&nbsp; **Acuan:** [Vision v1.0](01_Vision.md), [Stakeholder](02_Stakeholder.md), [Team Charter](03_Team_Charter.md)

Statement of Architecture Work (SAW) adalah kesepakatan tertulis antara tim arsitektur dan sponsor tentang pekerjaan arsitektur yang akan dilakukan. Dokumen ini menjelaskan siapa sponsornya, apa saja yang dikerjakan, kapan selesai, dan kapan pekerjaan dianggap diterima.

## 1. Identitas pekerjaan

| Unsur | Isi |
|---|---|
| Nama pekerjaan | Perancangan arsitektur dan pembangunan MVP EduLink Tutor |
| Organisasi mitra | PT EduLink Teknologi Indonesia, Kota Jambi |
| Sponsor | Direksi PT EduLink Teknologi Indonesia |
| Wakil sponsor di tim | Indah Khoerunisa (CEO / Product Owner) |
| Tim arsitektur | I MANN: CEO / PO, SA / UI-UX, Programmer + Database, Network, QA |
| Dasar persetujuan | Surat konfirmasi mitra No. 012/EDULINK-DIR/XI/2026 tanggal 21 November 2026 |

## 2. Latar belakang singkat

Les privat PT EduLink hanya bisa dipesan melalui admin bimbel karena EduManage hanya dipakai di dalam perusahaan. Tutor eksternal belum bisa mendaftar sendiri, dan belum ada pembayaran digital. EduLink Tutor dirancang sebagai marketplace yang melengkapi EduManage, bukan menggantikannya.

## 3. Lingkup pekerjaan

| Masuk lingkup | Di luar lingkup (masuk roadmap) |
|---|---|
| Arsitektur bisnis, data, aplikasi, dan teknologi (Fase A–D) | Integrasi langsung dengan EduManage |
| MVP: registrasi tiga peran, verifikasi tutor, pencarian, pemesanan, pembayaran simulasi, rating, pemantauan admin, komisi, dan pencairan dana | Single Sign-On (SSO, satu kali login untuk beberapa sistem) |
| Hosting staging, HTTPS, backup harian, dan uji pemulihan | Payment gateway berizin dan akun merchant |
| Roadmap, model biaya, log perubahan, kepatuhan, dan register risiko (Fase E–H) | Lingkungan Production terpisah dan peluncuran publik |

## 4. Jadwal

| Pertemuan | Fase TOGAF | Hasil utama |
|---|---|---|
| P1–P12 | Preliminary, A, B, rancangan awal | Laporan Tugas Akhir TOGAF |
| P13 | C (Architecture Freeze) | Vision v1.0, MoSCoW, ERD, use case, prototipe |
| P14 | D (build sprint) | ADR, basis data, deploy staging, kasus uji |
| P15 | E–F | Black box testing, SUS, roadmap, model biaya, uji pemulihan |
| P16 | G–H dan Demo Day | Rilis v1.0, presentasi, serah terima dokumen |

## 5. Kriteria penerimaan

1. Seluruh skenario Must lulus black box testing tanpa cacat kritis.
2. Skor SUS (System Usability Scale) minimal 68.
3. Backup dapat dipulihkan dalam waktu kurang dari 15 menit.
4. MVP dapat diakses dosen melalui alamat staging.
5. Tiga KPI diukur memakai data uji.

## 6. Risiko awal

| Risiko | Penanganan |
|---|---|
| Waktu empat pertemuan untuk satu programmer | Lingkup dibatasi dengan MoSCoW dan feature freeze |
| Akses EduManage dan payment gateway belum tersedia | Memakai data uji dan pembayaran simulasi; integrasi masuk roadmap |
| Kebocoran data anak dan transaksi | Data fiktif, hash kata sandi, akses per peran, HTTPS |

Rincian risiko ada di [Register Risiko](../06_Governance/Register_Risiko.md).

## 7. Persetujuan

| Peran | Nama | Keputusan | Tanggal |
|---|---|---|---|
| CEO / Product Owner | Indah Khoerunisa | Disetujui | 21 November 2026 |
| Wakil mitra | Direksi PT EduLink Teknologi Indonesia | Dikonfirmasi melalui surat No. 012/EDULINK-DIR/XI/2026 | 21 November 2026 |
