# Gap Analysis per Domain EduLink Tutor

> **Penyusun:** Indah Khoerunisa (CEO / PO)\
> **Tugas:** PR P14, sebelum P15\
> **Acuan:** Tabel 3.9, 3.22, 3.26, dan 4.1 Laporan Tugas Akhir TOGAF
> EduLink; status modul di repositori aplikasi

Gap analysis (analisis kesenjangan) ini memperbarui konsolidasi gap G1
sampai G13 pada laporan TOGAF dengan **hasil pembangunan MVP EduLink
Tutor v0.9 Beta**. Untuk setiap gap dicatat apa yang sudah dipenuhi oleh
MVP, apa yang masih tersisa, dan ke mana sisa gap tersebut dibawa:
perbaikan sebelum evaluasi usability atau roadmap fase berikutnya.

**Catatan metode evaluasi:** Pada tahap ini tidak dilakukan User
Acceptance Testing (UAT). Evaluasi terhadap pengalaman penggunaan sistem
dilakukan menggunakan **System Usability Scale (SUS)**. Responden
mencoba sistem terlebih dahulu, kemudian mengisi kuesioner SUS yang
terdiri dari 10 pernyataan. SUS digunakan untuk mengukur persepsi
kemudahan penggunaan, bukan untuk menyatakan bahwa seluruh kebutuhan
bisnis atau fungsi sistem telah diterima secara formal oleh mitra.

## Daftar isi

1.  [Ringkasan](#1-ringkasan)
2.  [Domain bisnis](#2-domain-bisnis)
3.  [Domain data](#3-domain-data)
4.  [Domain aplikasi](#4-domain-aplikasi)
5.  [Domain teknologi](#5-domain-teknologi)
6.  [Tindak lanjut](#6-tindak-lanjut)

------------------------------------------------------------------------

## 1. Ringkasan

Status yang dipakai:

  -----------------------------------------------------------------------
  Status                              Arti
  ----------------------------------- -----------------------------------
  **Tertutup**                        Kebutuhan pada kondisi target sudah
                                      dipenuhi oleh MVP

  **Sebagian**                        Fitur utama sudah ada, tetapi masih
                                      ada bagian yang disimulasikan atau
                                      belum dikerjakan

  **Belum**                           Belum dikerjakan; sengaja ditunda
                                      sesuai MoSCoW (*Won't have this
                                      time*)
  -----------------------------------------------------------------------

  Domain       Gap         Tertutup   Sebagian   Belum
  ------------ ---------- ---------- ---------- -------
  Bisnis       G1--G6         3          3         0
  Data         G7             0          1         0
  Aplikasi     G8--G11        0          3         1
  Teknologi    G12--G13       0          2         0
  **Jumlah**   **13**       **3**      **9**     **1**

Dari 16 modul aplikasi pada laporan (MD01 sampai MD16), **11 modul
selesai**, **4 modul sebagian** (MD07 Pembayaran, MD09 Pencairan Dana,
MD10 Pelaksanaan Sesi, MD13 Notifikasi), dan **1 modul belum** (MD14
Integrasi EduManage).

Evaluasi usability direncanakan/dilakukan melalui SUS setelah responden
memperoleh kesempatan mencoba sistem. Hasil SUS menjadi masukan untuk
menilai persepsi kemudahan penggunaan dan menentukan perbaikan antarmuka
atau alur. **Hasil SUS tidak menggantikan pengujian fungsional, tidak
membuktikan seluruh kebutuhan bisnis telah terpenuhi, dan tidak dapat
disebut sebagai hasil UAT.**

## 2. Domain bisnis

  -----------------------------------------------------------------------------------
      ID      Area           Kondisi target Hasil MVP       Status    Sisa gap
                             (laporan)                                
  ----------- -------------- -------------- ------------- ----------- ---------------
      G1      Pencarian dan  Orang tua      Pencarian      Tertutup   Kemudahan
              pemesanan      mencari dan    dengan filter             menemukan tutor
              tutor          memesan tutor  mapel,                    dan
                             secara mandiri jenjang,                  menyelesaikan
                                            kecamatan,                alur pemesanan
                                            tarif, dan                dievaluasi
                                            rating                    melalui SUS;
                                            (MD05);                   perbaikan
                                            pemesanan                 dilakukan jika
                                            slot dengan               ditemukan
                                            penahanan 24              kendala
                                            jam (MD06)                penggunaan

      G2      Registrasi dan Pendaftaran    Pendaftaran    Tertutup   SOP verifikasi
              verifikasi     mandiri dan    tutor 5                   tertulis perlu
              tutor          verifikasi     langkah,                  disahkan Divisi
                             terstandar     unggah                    Akademik dan
                                            dokumen ke                Mutu (S3)
                                            penyimpanan               
                                            privat,                   
                                            verifikasi                
                                            admin dengan              
                                            riwayat                   
                                            (MD02)                    

      G3      Pembayaran,    Pembayaran     Alur           Sebagian   Gateway
              komisi, dan    digital,       pembayaran                pembayaran
              pencairan dana komisi, dan    lengkap                   masih tiruan;
                             pencairan dana dengan                    transfer
                             tutor          webhook                   pencairan masih
                                            bertanda                  dicatat manual
                                            tangan                    
                                            (MD07),                   
                                            komisi diatur             
                                            admin (MD08),             
                                            saldo dan                 
                                            pengajuan                 
                                            pencairan                 
                                            (MD09)                    

      G4      Pelaksanaan    Pembelajaran   Pilihan        Sebagian   SOP
              pembelajaran   online dan     metode saat               pembelajaran
                             kunjungan ke   memesan,                  online dan
                             rumah          pencatatan                keselamatan
                                            dan                       kunjungan
                                            konfirmasi                rumah; layanan
                                            sesi, jadwal              video belajar
                                            ulang, tautan             sendiri (A11)
                                            Meet/Zoom                 belum ada
                                            dari tutor                
                                            (MD10)                    

      G5      Penilaian mutu Rating,        Rating satu    Tertutup   Kebijakan
              tutor          ulasan, dan    kali per                  evaluasi tutor
                             keluhan        pesanan,                  berdasarkan
                             digital        moderasi                  rating perlu
                                            ulasan,                   ditetapkan S3
                                            penanganan                
                                            keluhan                   
                                            (MD11, MD12)              

      G6      Pelaporan      Laporan        Dasbor         Sebagian   Laporan belum
                             terpadu bimbel ringkasan                 menggabungkan
                             dan            admin dengan              data
                             marketplace    ekspor CSV                operasional
                                            (MD15) dan                bimbel dari
                                            tiga view                 EduManage
                                            laporan di                
                                            basis data                
  -----------------------------------------------------------------------------------

## 3. Domain data

  ----------------------------------------------------------------------------
      ID      Area        Kondisi     Hasil MVP       Status    Sisa gap
                          target                                
                          (laporan)                             
  ----------- ----------- ----------- ------------- ----------- --------------
      G7      Tata kelola Data owner, Hak akses per  Sebagian   Penetapan data
              data        hak akses,  peran;                    owner lintas
                          dan         persetujuan               EduManage dan
                          kebijakan   kebijakan                 EduLink Tutor
                          privasi     privasi saat              serta aturan
                          jelas       mendaftar;                sinkronisasi
                                      dokumen                   menunggu fase
                                      verifikasi di             integrasi
                                      penyimpanan               
                                      privat;                   
                                      rekening                  
                                      pencairan                 
                                      dienkripsi; 8             
                                      check                     
                                      constraint                
                                      dan aturan                
                                      foreign key               
                                      (ADR-002);                
                                      seluruh data              
                                      uji berupa                
                                      data tiruan               

  ----------------------------------------------------------------------------

## 4. Domain aplikasi

  ------------------------------------------------------------------------------------
      ID      Area          Kondisi target Hasil MVP          Status    Sisa gap
                            (laporan)                                   
  ----------- ------------- -------------- ---------------- ----------- --------------
      G8      Integrasi     Pertukaran     Tidak               Belum    Sesuai MoSCoW
              EduManage     data melalui   dikerjakan;                  *Won't have
                            API Gateway    tutor internal               this time*;
                            dan adapter    diimpor melalui              masuk roadmap
                                           seeder dan                   fase 2
                                           mengaktifkan                 
                                           akun sendiri                 

      G9      Autentikasi   SSO terpusat   Login email dan   Sebagian   SSO lintas
              dan hak akses (OAuth         kata sandi                   aplikasi masuk
                            2.0/OIDC)      dengan                       roadmap
                                           pembatasan                   bersama
                                           percobaan,                   integrasi
                                           middleware                   EduManage
                                           peran, dan                   
                                           policy (MD01)                

      G10     Modul         16 modul MD01  11 modul          Sebagian   MD07 gateway
              aplikasi      sampai MD16    selesai, 4                   nyata, MD09
              marketplace                  sebagian, 1                  transfer
                                           belum                        otomatis, MD10
                                                                        video belajar,
                                                                        MD13 push
                                                                        notification
                                                                        dan WhatsApp,
                                                                        MD14 integrasi

      G11     Kontrak API   Katalog API    Kontrak webhook   Sebagian   Spesifikasi
                            marketplace,   pembayaran sudah             OpenAPI untuk
                            integrasi,     tetap; daftar                integrasi
                            webhook, dan   route aplikasi               EduManage
                            event          terdokumentasi               belum disusun
  ------------------------------------------------------------------------------------

## 5. Domain teknologi

  -----------------------------------------------------------------------------------------
      ID      Area            Kondisi target  Hasil MVP           Status    Sisa gap
                              (laporan)                                     
  ----------- --------------- --------------- ----------------- ----------- ---------------
      G12     Infrastruktur   Infrastruktur   Railway dipilih    Sebagian   VPN ke kantor
              aplikasi        cloud terpisah  untuk staging dan             mitra dan WAF
                              dari EduManage  evaluasi                      belum dipasang;
                                              usability                     menunggu fase
                                              (ADR-001);                    integrasi
                                              deployment                    
                                              diagram dan TCO               
                                              12 bulan tersedia             
                                              di                            
                                              `04_Technology`               

      G13     Pemisahan       Development,    Development di     Sebagian   Lingkungan
              lingkungan      staging, dan    komputer lokal                production
                              production      dan staging di                dibuat ketika
                              terpisah        Railway; seluruh              implementasi
                                              data di luar                  operasional
                                              production berupa             disetujui dan
                                              data tiruan                   kesiapan
                                                                            infrastruktur
                                                                            terpenuhi
  -----------------------------------------------------------------------------------------

## 6. Tindak lanjut

  -------------------------------------------------------------------------
  Waktu             Tindakan                   Gap        Penanggung jawab
  ----------------- ------------------- ----------------- -----------------
  Sebelum evaluasi  Deploy aplikasi ke      G12, G13      Network
  SUS P15           staging Railway dan                   
                    memastikan                            
                    lingkungan dapat                      
                    diakses responden                     
                    serta checklist                       
                    keamanan dasar                        
                    terpenuhi                             

  Sebelum evaluasi  Memastikan alur        G1, G2, G5     QA, Programmer +
  SUS P15           utama dan akun uji                    Database
                    siap digunakan;                       
                    memperbaiki kendala                   
                    fungsional yang                       
                    ditemukan selama                      
                    pemeriksaan                           
                    internal                              

  Saat evaluasi SUS Meminta responden    G1, G2, G5, G10  CEO / PO, SA /
  P15               mencoba sistem                        UI-UX
                    menggunakan alur                      
                    penggunaan yang                       
                    relevan, kemudian                     
                    mengisi kuesioner                     
                    SUS 10 pernyataan                     

  Setelah evaluasi  Menghitung skor      G1, G2, G5, G10  CEO / PO, SA /
  SUS P15           SUS, merangkum                        UI-UX
                    hasil,                                
                    mengidentifikasi                      
                    aspek penggunaan                      
                    yang perlu                            
                    diperbaiki, dan                       
                    mendokumentasikan                     
                    keterbatasan                          
                    evaluasi                              

  P15 (Architecture Memasukkan sisa gap  G3, G8, G9, G11  CEO / PO
  Roadmap)          ke roadmap fase 2:                    
                    gateway pembayaran                    
                    nyata, integrasi                      
                    EduManage, SSO                        

  P15 (Architecture Memasukkan SOP             G4         CEO / PO bersama
  Roadmap)          pembelajaran dan                      S3
                    kunjungan rumah,                      
                    serta video                           
                    belajar, ke roadmap                   
                    fase 3                                

  Fase integrasi    Menetapkan data            G7         CEO / PO bersama
                    owner lintas sistem                   Divisi TI (S2)
                    dan aturan                            
                    sinkronisasi                          
  -------------------------------------------------------------------------

### Catatan pelaksanaan evaluasi SUS

1.  Responden harus mencoba sistem secara langsung sebelum mengisi
    kuesioner.
2.  Responden sebaiknya berasal dari kelompok pengguna yang relevan
    dengan fitur yang dievaluasi, misalnya orang tua/siswa sebagai
    pemesan dan tutor sebagai penyedia jasa.
3.  Kuesioner SUS terdiri dari 10 pernyataan dengan pilihan jawaban
    skala 1--5.
4.  Skor SUS dihitung pada rentang 0--100. Skor tersebut merupakan skor
    usability, bukan persentase keberhasilan fungsi atau persetujuan
    UAT.
5.  Jika responden menemukan masalah fungsi ketika mencoba sistem,
    masalah tersebut dicatat sebagai temuan untuk ditindaklanjuti.
    Pengisian SUS sendiri tidak membuktikan bahwa fungsi tersebut telah
    lolos pengujian.

**Batasan evaluasi:** Karena tidak dilakukan UAT, dokumen ini tidak
menyatakan bahwa mitra telah menerima seluruh fungsi sistem secara
formal atau bahwa seluruh skenario penerimaan telah dinyatakan lulus.
Kesimpulan evaluasi pada tahap ini dibatasi pada hasil pembangunan MVP,
pemeriksaan internal yang benar-benar dilakukan, dan hasil pengukuran
usability menggunakan SUS.
