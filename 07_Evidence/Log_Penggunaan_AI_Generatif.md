# Log Penggunaan AI Generatif

> **Pengunggah:** QA (Nasywa Yafi Arsa) &nbsp;|&nbsp; **Acuan:** Lampiran F dan halaman Pernyataan Penggunaan AI pada laporan akhir

Dokumen ini berisi **contoh** penggunaan AI generatif (Claude) untuk brainstorming dan menimbang keputusan. Percakapan lengkap tidak dilampirkan karena tersebar di banyak sesi. Yang dicatat di sini adalah prompt yang paling berpengaruh pada keputusan tim. Setiap jawaban AI dibahas dulu oleh tim sebelum dipakai.

## Ringkasan alat AI yang dipakai

| Alat | Dipakai untuk | Cara verifikasi |
|---|---|---|
| ChatGPT (OpenAI), versi web | Sketsa awal alur BPMN, use case, dan diagram lain | Diagram digambar ulang manual dengan bpmn.io dan draw.io |
| Claude Opus 5.5 (Anthropic) | Brainstorming keputusan, draf surat fiktif mitra, koreksi penulisan, pengecekan tambahan | Keputusan dibahas di rapat dan disetujui CEO; pengecekan utama tetap manual |

## Contoh log brainstorming

| No | Tanggal | Anggota | Prompt (diringkas) | Ringkasan jawaban AI | Keputusan atau tindak lanjut tim |
|:-:|---|---|---|---|---|
| 1 | 27 Nov 2026 | Muhamad Maulana Riski | Apakah proyek saya sudah siap untuk pertemuan 14 sebagai programmer dan database engineer? | Membandingkan isi repositori dengan tugas P14 dan menyebut dokumen yang belum ada, seperti ADR, log deploy, dan kasus uji | Kekurangan dibagi per peran dan dicatat di notulensi P14 |
| 2 | 28 Nov 2026 | Muhamad Maulana Riski | Dokumen apa yang bisa dibuat seperti ADR atau migration check? | Menyarankan format ADR (konteks, keputusan, alternatif, konsekuensi) dan daftar periksa migrasi | ADR-001 dan ADR-002 ditulis programmer, lalu disetujui CEO |
| 3 | 29 Nov 2026 | Muhamad Maulana Riski, Indah Khoerunisa | Kartu Kejutan itu dari mana, dan apa yang harus dilakukan bila tidak dibagikan di kelas? | Menjelaskan bahwa Kartu Kejutan adalah pemicu CR dari skenario mitra; bila tidak ada, tim dapat menyusun skenario sendiri yang masuk akal | Tim membuat skenario kode promo 10% sebagai CR-001 |
| 4 | 4 Des 2026 | Muhamad Maulana Riski | Apa sebenarnya tugas QA dan apakah uji non-fungsional wajib ada? | Menjelaskan keluaran QA (kasus uji, hasil uji black box, log cacat) dan bahwa pada MVP uji non-fungsional cukup berupa daftar periksa | Pembagian tugas QA diperjelas; SUS dipegang SA, uji fungsional dipegang QA |
| 5 | 6 Des 2026 | Muhamad Maulana Riski | Rating baru bisa diberikan setelah 24 jam, bagaimana cara mengujinya? | Menyarankan memakai pesanan yang sudah selesai dari data demo, bukan menunggu 24 jam | TC-18 diuji memakai pesanan selesai dari data demo |
| 6 | 7 Des 2026 | Muhamad Maulana Riski | KPI 2 dan KPI 3 belum tercapai; apakah ini temuan atau harus dicapai sebelum presentasi? | Menjelaskan bahwa KPI adalah target saat pilot; pada MVP cukup diukur dengan data uji dan dilaporkan sebagai temuan | Dicatat di Bab 8.1 sebagai capaian tersimulasi dan diukur ulang saat pilot |
| 7 | 14 Des 2026 | Muhamad Maulana Riski | Apakah WBS MPSI sama dengan WBS di laporan ASP, dan bisakah dipakai? | Menjelaskan bahwa WBS MPSI untuk mengatur pekerjaan satu bulan, sedangkan WBS ASP untuk keberlanjutan setelah MVP | Trello tetap mengikuti WBS MPSI; penjelasan ditambahkan di laporan dan [Papan_Tugas_Trello.md](Papan_Tugas_Trello.md) |
