# Change Management EduLink Tutor

> **Pemilik dokumen:** CEO / Product Owner (Indah Khoerunisa)\
> **Disusun bersama:** SA / UI-UX, Programmer + Database, Network, QA\
> **Acuan:** Phase H TOGAF ADM (Architecture Change Management), Bagian 4.2.3 Laporan Tugas Akhir TOGAF EduLink, [Log CR](CR_Log.md), [Compliance](Compliance.md)

Change management (pengelolaan perubahan) mengatur bagaimana setiap perubahan pada EduLink Tutor diusulkan, dinilai, diputuskan, diterapkan, dan dipantau setelah arsitektur berjalan. Dokumen ini mencakup tiga sisi: perubahan **arsitektur** (Phase H TOGAF), perubahan **kode dan rilis**, serta perubahan **organisasi** agar pengguna di pihak mitra siap memakai sistem.

## Daftar isi

1. [Pemicu perubahan](#1-pemicu-perubahan)
2. [Peran dan Change Control Board](#2-peran-dan-change-control-board)
3. [Klasifikasi perubahan](#3-klasifikasi-perubahan)
4. [Alur pengelolaan perubahan](#4-alur-pengelolaan-perubahan)
5. [Aturan perubahan kode dan rilis](#5-aturan-perubahan-kode-dan-rilis)
6. [Pengelolaan perubahan organisasi](#6-pengelolaan-perubahan-organisasi)
7. [Pemantauan arsitektur](#7-pemantauan-arsitektur)

---

## 1. Pemicu perubahan

| Pemicu | Contoh | Dicatat di |
|---|---|---|
| Permintaan mitra | Kartu Kejutan Pasar, permintaan divisi saat pengujian | [Log CR](CR_Log.md) |
| Temuan pengujian | Cacat dari uji black-box, temuan SUS, uji keamanan | Lembar uji di `07_Evidence` |
| Insiden operasional | Gangguan layanan, kegagalan pembayaran, kehilangan data | Laporan insiden dan [simulasi pemulihan](../04_Technology/07_Simulasi_Pemulihan.md) |
| Perubahan peraturan | Ketentuan pelindungan data pribadi atau sistem pembayaran | [Compliance](Compliance.md) |
| Perubahan teknologi | Versi framework baru, harga hosting naik, layanan pihak ketiga berubah | ADR baru |
| Hasil evaluasi KPI | KPI tidak tercapai setelah pilot | Laporan evaluasi fase 3 |

## 2. Peran dan Change Control Board

Change Control Board (CCB, yaitu forum yang memutuskan perubahan) terdiri atas seluruh peran tim dan dipimpin CEO / PO. Pada fase 2 dan fase 3, perwakilan Divisi TI mitra ikut sebagai anggota.

| Peran | Tanggung jawab dalam pengelolaan perubahan |
|---|---|
| CEO / PO (ketua CCB) | Menerima CR, memimpin analisis dampak, memutuskan, dan mengomunikasikan ke mitra |
| SA / UI-UX | Menilai dampak pada proses bisnis, user story, dan tampilan |
| Programmer + Database | Menilai dampak pada kode, data, migration, dan ADR |
| Network | Menilai dampak pada hosting, keamanan, biaya, dan backup |
| QA | Menyiapkan uji regresi dan memastikan perubahan lolos sebelum rilis |
| Direksi mitra | Menyetujui perubahan yang mengubah lingkup, biaya, atau jadwal roadmap |

## 3. Klasifikasi perubahan

Klasifikasi mengikuti tiga jenis perubahan pada Phase H TOGAF.

| Jenis | Arti | Contoh pada EduLink Tutor | Yang memutuskan | Jalur |
|---|---|---|---|---|
| **Penyederhanaan** (*simplification change*) | Perbaikan kecil tanpa mengubah arsitektur | Perbaikan teks, perbaikan bug, penyesuaian tampilan dari temuan SUS | Programmer + Database dengan review QA | Pull request biasa; boleh saat feature freeze bila perbaikan bug |
| **Bertahap** (*incremental change*) | Perubahan fitur atau data di dalam arsitektur yang sama | Kode promo (CR-001), notifikasi WhatsApp (CR-002), kolom atau tabel baru | CCB | Dicatat di Log CR, masuk backlog atau roadmap |
| **Arsitektur ulang** (*re-architecting change*) | Perubahan yang menggeser arsitektur target | Pindah dari Railway ke VPS lokal, mengganti cara integrasi dengan EduManage, memisahkan layanan inti | CCB dan Direksi | ADR baru, pembaruan roadmap, dapat memicu siklus ADM berikutnya |

## 4. Alur pengelolaan perubahan

```mermaid
flowchart LR
    A[Permintaan perubahan] --> B[Catat di Log CR]
    B --> C[Analisis dampak per domain]
    C --> D{Klasifikasi}
    D -->|Penyederhanaan| E[Pull request + review]
    D -->|Bertahap| F[Keputusan CCB]
    D -->|Arsitektur ulang| G[CCB + Direksi, ADR baru]
    F -->|Diterima| H[Backlog atau roadmap]
    F -->|Ditunda| H
    F -->|Ditolak| I[Komunikasikan alasan]
    G --> H
    E --> J[Uji, rilis, pantau]
    H --> J
    H --> I
```

1. **Catat:** permintaan dicatat apa adanya di Log CR beserta peminta dan waktunya.
2. **Analisis dampak:** dampak pada bisnis, data, aplikasi, teknologi, jadwal, dan risiko dinilai oleh peran terkait.
3. **Putuskan:** masuk MVP, ditunda ke roadmap, atau ditolak, dengan alasan tertulis.
4. **Komunikasikan:** keputusan disampaikan ke mitra; tanggapan mitra dicatat.
5. **Terapkan dan pantau:** perubahan yang diterima dikerjakan sesuai Bagian 5 dan dicek pada tinjauan kepatuhan berikutnya.

## 5. Aturan perubahan kode dan rilis

| Aturan | Ketentuan |
|---|---|
| Cabang | `main` (rilis), `dev` (integrasi), `feature/*` (pekerjaan per fitur) |
| Pull request | Setiap perubahan masuk melalui pull request yang direview minimal satu anggota lain; test otomatis harus lolos |
| Feature freeze | Sejak akhir P15 hanya perbaikan bug, dokumentasi, dan persiapan demo yang boleh digabung |
| Versi | Format `MAJOR.MINOR.PATCH`: v1.0.0 untuk MVP; MINOR untuk fitur baru di fase 2 dan fase 3; PATCH untuk perbaikan bug |
| Tag dan changelog | Setiap rilis diberi tag Git dan dicatat di `CHANGELOG.md` (tambahan, perubahan, perbaikan) |
| Promosi lingkungan | Development → Staging → Production; tidak ada perubahan langsung di Production |
| Perubahan basis data | Hanya melalui migration baru; constraint dan foreign key tidak dihapus tanpa ADR |
| Sebelum rilis | Backup basis data dan [checklist kepatuhan](Compliance.md#6-checklist-tinjauan-kepatuhan-setiap-rilis) |
| Rollback | Bila ada masalah kritis, kembali ke tag sebelumnya dan pulihkan basis data dari backup sebelum rilis |

## 6. Pengelolaan perubahan organisasi

EduLink Tutor mengubah cara kerja beberapa divisi mitra: pemesanan tidak lagi melalui admin, verifikasi tutor dilakukan di portal, dan pembayaran dicatat secara digital. Agar perubahan diterima, rencana berikut dijalankan bersama fase 3 roadmap.

| Kelompok | Perubahan yang dirasakan | Kegiatan pendukung | Waktu (rencana) | Penanggung jawab |
|---|---|---|---|---|
| Direksi | Keputusan berdasarkan dasbor dan KPI | Laporan kemajuan setiap transition architecture | Sepanjang fase 2–3 | CEO / PO |
| Admin Divisi Operasional | Tidak lagi mencatat pesanan manual; memantau pesanan di portal | Pelatihan portal admin, panduan pengguna | Fase 3, sebelum pilot | SA / UI-UX |
| Divisi Akademik dan Mutu | Verifikasi tutor di portal dengan SOP baru | Pelatihan verifikasi, uji coba pada pilot tutor eksternal | Fase 3 | SA / UI-UX |
| Divisi Keuangan | Rekonsiliasi pembayaran dan komisi digital | Pelatihan laporan pembayaran dan pencairan | Fase 3 | Programmer + Database |
| Tutor internal dan eksternal | Mengelola profil, jadwal, dan pesanan sendiri | Sosialisasi, panduan singkat, video tutorial | Fase 3, saat pilot | SA / UI-UX dan Divisi Pemasaran |
| Orang tua dan siswa | Mencari, memesan, dan membayar sendiri | Panduan di aplikasi, brosur saat pembagian rapor, layanan pelanggan | Peluncuran bertahap | Divisi Pemasaran dan CS |

Kesiapan pengguna diukur dengan skor SUS (target minimal 68), jumlah keluhan per bulan, dan jumlah pesanan selama pilot.

## 7. Pemantauan arsitektur

| Yang dipantau | Ukuran | Frekuensi | Pemilik |
|---|---|---|---|
| KPI bisnis | Tutor terverifikasi, pesanan dibayar per bulan, keberhasilan pembayaran | Bulanan | CEO / PO |
| Kesehatan layanan | Ketersediaan aplikasi, galat server, waktu respons | Harian | Network |
| Backup | Backup harian berhasil; uji restore | Harian; uji restore setiap bulan | Network dan Programmer + Database |
| Biaya | Tagihan hosting dibanding TCO | Bulanan | Network |
| Kepatuhan | Checklist kepatuhan setiap rilis; tinjauan prinsip arsitektur | Setiap rilis dan setiap transition architecture | CEO / PO |
| Permintaan perubahan | Jumlah CR terbuka dan waktu keputusan | Setiap stand-up | CEO / PO |

Bila pemantauan menunjukkan arsitektur tidak lagi memenuhi tujuan bisnis, misalnya biaya Railway melampaui VPS lokal atau integrasi EduManage berubah total, CCB mengusulkan **siklus ADM berikutnya** kepada Direksi, dimulai dari pembaruan Architecture Vision.
