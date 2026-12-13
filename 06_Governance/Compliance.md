# Compliance EduLink Tutor

> **Pemilik dokumen:** CEO / Product Owner (Indah Khoerunisa)\
> **Disusun bersama:** Programmer + Database, Network, QA\
> **Acuan:** Katalog Prinsip Arsitektur (Tabel 3.1 Laporan Tugas Akhir TOGAF EduLink), [ADR-001](ADR-001_Tech_Stack.md), [ADR-002](ADR-002_Aturan_Data_di_Basis_Data.md), [Architecture Roadmap](../05_Opportunities/02_Architecture_Roadmap.md)

Compliance (kepatuhan) memastikan implementasi EduLink Tutor **sesuai dengan arsitektur yang dirancang** dan **sesuai dengan peraturan yang berlaku**. Dokumen ini adalah bagian dari tata kelola implementasi (Phase G TOGAF) dan memuat tiga hal: tinjauan kepatuhan MVP terhadap prinsip dan keputusan arsitektur, rencana kepatuhan terhadap peraturan, dan daftar penyimpangan yang disetujui sementara.

## Daftar isi

1. [Status kepatuhan](#1-status-kepatuhan)
2. [Kepatuhan terhadap prinsip arsitektur](#2-kepatuhan-terhadap-prinsip-arsitektur)
3. [Kepatuhan terhadap keputusan arsitektur (ADR)](#3-kepatuhan-terhadap-keputusan-arsitektur-adr)
4. [Kepatuhan terhadap peraturan](#4-kepatuhan-terhadap-peraturan)
5. [Penyimpangan yang disetujui sementara](#5-penyimpangan-yang-disetujui-sementara)
6. [Checklist tinjauan kepatuhan setiap rilis](#6-checklist-tinjauan-kepatuhan-setiap-rilis)

---

## 1. Status kepatuhan

| Status | Arti |
|---|---|
| **Sesuai** | Implementasi sudah memenuhi prinsip atau keputusan |
| **Sesuai sebagian** | Sebagian sudah dipenuhi; sisanya punya rencana dan tenggat |
| **Belum** | Belum dipenuhi; dicatat sebagai penyimpangan sementara (Bagian 5) |

Tinjauan dilakukan pada MVP v1.0 (P15). Tinjauan berikutnya dilakukan pada setiap transition architecture roadmap.

## 2. Kepatuhan terhadap prinsip arsitektur

| No | Prinsip | Bukti pada MVP | Status | Tindak lanjut |
|:-:|---|---|---|---|
| P1 | Keselarasan arsitektur dengan tujuan bisnis | Fitur MVP diturunkan dari Vision v1.0, MoSCoW, dan proses To-Be T1–T2; KPI diukur dari view laporan | Sesuai | – |
| P2 | Integrasi sistem dan penggunaan kembali layanan | Integrasi EduManage belum dibangun; data master masih diimpor dari seeder | Belum | Penyimpangan D2; API Gateway dan adapter pada fase 2 |
| P3 | Konsistensi dan kepemilikan data | Foreign key, unique, dan transaksi basis data pada tujuh proses kritis; riwayat status pesanan dan akun | Sesuai sebagian | Data owner lintas sistem disahkan pada fase 2 (WP1) |
| P4 | Keamanan dan perlindungan data | HTTPS; kata sandi di-*hash*; nomor rekening tutor terenkripsi; dokumen tutor di penyimpanan privat; pembatasan percobaan login; hak akses per peran; data uji anonim | Sesuai sebagian | `APP_KEY` disimpan terpisah dari backup; uji keamanan pada fase 3 |
| P5 | Arsitektur layanan modular dan terintegrasi | Monolit modular: controller, lapisan service, dan model dipisah per modul (ADR-001) | Sesuai sebagian | Penyimpangan D1; pemisahan layanan inti A6 pada fase 3 |
| P6 | Jaminan kualitas dan kepercayaan terhadap tutor | Hanya tutor terverifikasi tampil di pencarian; verifikasi dokumen oleh admin dengan riwayat; rating dan keluhan | Sesuai | SOP verifikasi disahkan pada fase 2 |
| P7 | Kemudahan dan kenyamanan penggunaan | Pengujian usability dengan SUS tiga peran; tampilan responsif | Sesuai sebagian | Perbaikan dari temuan SUS sebelum P16 |
| P8 | Keberlangsungan operasional bisnis | EduLink Tutor berjalan di Railway, terpisah dari EduManage; backup harian dan simulasi pemulihan 11 menit | Sesuai | – |
| P9 | Kepatuhan terhadap peraturan dan kebijakan | Halaman Kebijakan Privasi dan Syarat dan Ketentuan; persetujuan pengguna dicatat saat registrasi | Sesuai sebagian | Rencana pada Bagian 4 |
| P10 | Efisiensi sumber daya dan pengembangan bertahap | MVP lebih dulu, lalu fase 2 dan fase 3; TCO Railway lebih murah dari VPS lokal | Sesuai | – |

Ringkasan: 5 prinsip **Sesuai**, 4 **Sesuai sebagian**, 1 **Belum** (P2, sesuai rencana roadmap).

## 3. Kepatuhan terhadap keputusan arsitektur (ADR)

| Keputusan | Yang diperiksa | Hasil | Status | Tindak lanjut |
|---|---|---|---|---|
| ADR-001 Tech Stack | Laravel 13, PHP 8.4, Blade, Tailwind CSS 4, MySQL/MariaDB, Railway, gateway pembayaran tiruan dengan webhook HMAC | Sesuai dengan repositori dan deploy staging | Sesuai | – |
| ADR-002 Aturan Data di Basis Data | Primary key, foreign key, unique, indeks, 3 view laporan | Ada di basis data staging (30 foreign key, 3 view) | Sesuai | – |
| ADR-002 Aturan Data di Basis Data | 8 check constraint aturan bisnis (rating, status, nominal, persentase komisi) | Sudah digabung ke cabang `dev` (pull request #14), tetapi belum ke `main`; basis data staging baru memuat 3 check constraint validasi JSON | Sesuai sebagian | Gabung `dev` ke `main` sebelum rilis v1.0, lalu ulangi uji restore |
| Aturan cabang dan review | Perubahan masuk melalui pull request yang direview | Pull request #14–#18 tercatat di repositori | Sesuai | Feature freeze sejak akhir P15 |

## 4. Kepatuhan terhadap peraturan

Bagian ini adalah **rencana**. Pemenuhan formal (pendaftaran, kontrak, dan pengesahan kebijakan) dilakukan oleh mitra pada fase 2 dan fase 3 roadmap.

| Peraturan | Kewajiban yang relevan | Kondisi MVP | Rencana | Fase |
|---|---|---|---|---|
| UU No. 27 Tahun 2022 tentang Pelindungan Data Pribadi | Dasar pemrosesan yang sah dan persetujuan; data anak diproses dengan persetujuan orang tua atau wali; hak subjek data (akses, koreksi, penghapusan); pemberitahuan kegagalan pelindungan data paling lambat 3 × 24 jam | Persetujuan Kebijakan Privasi dicatat saat registrasi; akun siswa dibuat oleh orang tua; data uji anonim | Menetapkan petugas pelindungan data dan data owner; prosedur permintaan akses, koreksi, dan penghapusan data; prosedur pemberitahuan insiden 3 × 24 jam; masa simpan data | Fase 2 (WP1) |
| PP No. 71 Tahun 2019 dan Permenkominfo No. 5 Tahun 2020 tentang Penyelenggara Sistem Elektronik Lingkup Privat | Pendaftaran sebagai Penyelenggara Sistem Elektronik sebelum layanan dibuka untuk publik | Belum dibuka untuk publik | Mitra mendaftarkan EduLink Tutor sebagai PSE lingkup privat | Fase 3, sebelum peluncuran publik |
| Ketentuan Bank Indonesia tentang sistem pembayaran | Pembayaran digital diproses oleh penyedia jasa pembayaran berizin | Pembayaran simulasi di dalam aplikasi; tidak ada uang nyata | Memilih payment gateway berizin Bank Indonesia; data kartu tidak disimpan di EduLink Tutor | Fase 3 (WP6) |
| Ketentuan perpajakan atas komisi dan penghasilan tutor | Pencatatan komisi dan pencairan dana untuk pelaporan pajak | Komisi dan pencairan tercatat di basis data | Laporan komisi bulanan untuk Divisi Keuangan | Fase 3 (WP8) |
| Kebijakan internal mitra | SOP verifikasi tutor, skema komisi, kebijakan rating | Diterapkan di aplikasi, belum disahkan resmi | Pengesahan oleh Direksi | Fase 2 (WP1) |

## 5. Penyimpangan yang disetujui sementara

Penyimpangan (*dispensation*) adalah perbedaan antara MVP dan arsitektur target yang diterima secara sadar, dengan alasan dan batas waktu.

| ID | Arsitektur target | Kondisi MVP | Alasan | Berlaku sampai | Disetujui |
|:-:|---|---|---|---|---|
| D1 | Aplikasi orang tua, tutor, dan admin terpisah dari layanan inti A6 | Satu aplikasi monolit modular | Satu programmer dan waktu empat minggu (ADR-001) | Fase 3 (TA3) | CEO / PO |
| D2 | Pertukaran data dengan EduManage melalui API Gateway | Belum ada integrasi; data dari seeder | EduManage belum memiliki antarmuka integrasi (Won't have pada MoSCoW) | Fase 2 (TA2) | CEO / PO |
| D3 | Login terpusat dengan SSO (OAuth 2.0/OIDC) | Login aplikasi dengan hak akses per peran | SSO bergantung pada Identity Provider fase 2 | Fase 2 (TA2) | CEO / PO |
| D4 | Payment gateway berizin | Gateway tiruan dengan webhook HMAC | Akun merchant belum tersedia | Fase 3 (TA4) | CEO / PO |
| D5 | Lingkungan Development, Staging, Production terpisah di cloud dengan VPN | Lokal dan staging Railway | Biaya dan lingkup MVP | Fase 3 (TA4) | CEO / PO dan Network |
| D6 | Check constraint ADR-002 aktif di semua lingkungan | Baru di cabang `dev` | Menunggu penggabungan sebelum rilis v1.0 | Rilis v1.0 (P16) | Programmer + Database |

## 6. Checklist tinjauan kepatuhan setiap rilis

Checklist ini diisi Programmer + Database dan QA sebelum setiap rilis bertag, lalu disetujui CEO / PO.

- [ ] Perubahan masuk melalui pull request yang sudah direview
- [ ] Semua test otomatis lolos
- [ ] Tidak ada cacat kritis terbuka pada lembar uji
- [ ] Migration baru tidak menghapus constraint atau foreign key tanpa ADR
- [ ] Tidak ada kata sandi, `APP_KEY`, atau kredensial di repositori
- [ ] Data pribadi baru (bila ada) tercantum di Kebijakan Privasi dan kamus data
- [ ] Backup dibuat sebelum deploy dan restore terakhir masih berhasil
- [ ] `APP_DEBUG=false` dan HTTPS aktif di staging/Production
- [ ] CHANGELOG dan tag versi diperbarui
- [ ] Penyimpangan baru (bila ada) dicatat di Bagian 5
