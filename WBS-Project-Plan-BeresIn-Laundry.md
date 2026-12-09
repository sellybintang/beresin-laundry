# Work Breakdown Structure & Project Plan
# BeresIn Laundry v1

| Item | Keterangan |
|---|---|
| Dokumen acuan | [BRD-BeresIn-Laundry.md](BRD-BeresIn-Laundry.md) v0.7 |
| Versi | 0.9 (9 Des 2026) |
| Tanggal | 6 Desember 2026 |
| Mulai proyek | Senin, 7 Desember 2026 |
| Target rilis Shopee | Senin, 19 April 2027 (usulan) |
| Teknologi | Flutter (Android), database lokal, full offline |
| Pelaksana | **Claude (AI agent)** untuk desain teknis, coding, unit test, dan dokumentasi · **Owner** sebagai product owner, penguji (script testing milik owner), pilot, dan urusan bisnis |

---

## 1. Ringkasan

Proyek dibagi menjadi **6 fase** dalam ±23 minggu, dari 7 Des 2026 sampai rilis 19 Apr 2027, ditambah 4 minggu pendampingan setelah rilis.

| Fase | Periode | Hasil utama |
|---|---|---|
| 0. Inisiasi & Desain | 7–18 Des 2026 (2 minggu) | PRD/user story, alur layar, arsitektur, desain mesin antrian & lisensi |
| 1. Pembangunan MVP | 21 Des 2026 – 29 Jan 2027 (6 sprint) | Semua kebutuhan prioritas **M** |
| 2. QA & Persiapan Pilot | 1–12 Feb 2027 (2 minggu) | Release Candidate 1 (APK pilot) |
| 3. Pilot di Laundry Sendiri | 15 Feb – 9 Apr 2027 (8 minggu) | Aplikasi teruji di operasional nyata, durasi terkalibrasi |
| 4. Persiapan Jual | 1 Mar – 16 Apr 2027 (paralel dengan pilot) | Fitur **S**, alat penerbit lisensi, materi Shopee, harga final |
| 5. Rilis & Pendampingan | 19 Apr – 14 Mei 2027 | Listing tayang, penjualan pertama, perbaikan cepat |

> **Kenapa tetap 23 minggu walau dikerjakan AI agent?** Coding bisa sangat cepat, tetapi jadwal ditentukan oleh hal yang butuh manusia dan waktu nyata: review & keputusan owner, uji di HP dan printer fisik, serta **pilot 1–2 bulan** sesuai BRD untuk mengkalibrasi antrian.

---

## 2. Pembagian Peran (RACI)

R = Responsible (mengerjakan), A = Accountable (menyetujui), C = Consulted, I = Informed

| Aktivitas | Claude (AI agent) | Owner |
|---|---|---|
| Menurunkan BRD ke PRD/user story | R | A |
| Desain alur layar & wireframe | R | A |
| Arsitektur, model data, algoritma antrian | R | A, C |
| Coding aplikasi Flutter & unit test | R | I |
| Menjalankan script testing milik owner | C (membantu memperbaiki) | R, A |
| Uji di HP fisik & printer Bluetooth | C | R, A |
| Build & tanda tangan APK (keystore milik owner) | R (script build) | A (menyimpan keystore) |
| Alat penerbit lisensi (internal) | R | A |
| Draft template email, panduan install, FAQ, teks listing | R | A |
| Pilot di laundry, input data asli | C | R, A |
| Harga final, pembelian printer, distributor | C | R, A |
| Cek kebijakan Shopee, membuat & menayangkan listing | C | R, A |
| Mengirim email ke pembeli, menerbitkan kode | — | R, A |

> Claude tidak menayangkan listing Shopee, mengirim email ke pembeli, membeli printer, atau memegang keystore produksi. Semua langkah yang keluar ke pihak luar dilakukan dan disetujui owner.

---

## 3. Work Breakdown Structure (WBS)

### 3.1 Struktur Tingkat Atas

```mermaid
flowchart TD
    A[BeresIn Laundry v1] --> W1[1. Manajemen Proyek]
    A --> W2[2. Analisis & Desain]
    A --> W3[3. Fondasi Aplikasi]
    A --> W4[4. Modul Operasional]
    A --> W5[5. Modul Antrian Mesin]
    A --> W6[6. Keuangan, Laporan & Nota]
    A --> W7[7. Lisensi, Backup & Distribusi]
    A --> W8[8. Pengujian & QA]
    A --> W9[9. Pilot]
    A --> W10[10. Komersialisasi Shopee]
    A --> W11[11. Rilis & Pasca Rilis]
```

### 3.2 Rincian WBS

Ukuran: **S** = kecil, **M** = sedang, **L** = besar (relatif terhadap pekerjaan Claude + waktu review owner).

#### 1. Manajemen Proyek

| Kode | Paket Kerja | Hasil (Deliverable) | Ukuran |
|---|---|---|---|
| 1.1 | Project plan & WBS | Dokumen ini | S |
| 1.2 | Review mingguan (demo sprint) | Catatan review & keputusan | S/minggu |
| 1.3 | Pengelolaan keputusan & perubahan | BRD/PRD diperbarui, riwayat perubahan | S |
| 1.4 | Pemantauan risiko | Daftar risiko diperbarui tiap sprint | S |

#### 2. Analisis & Desain

| Kode | Paket Kerja | Hasil | Acuan BRD | Ukuran |
|---|---|---|---|---|
| 2.1 | PRD & user story + kriteria penerimaan | `PRD.md`, backlog per sprint | Bab 7 | M |
| 2.2 | Alur layar (user flow) | Diagram alur semua modul | Bab 6 | M |
| 2.3 | Wireframe & desain UI | Wireframe semua layar, panduan gaya (warna, tombol besar) | NFR Kemudahan | M |
| 2.4 | Arsitektur aplikasi | Dokumen arsitektur: struktur folder, state management, database lokal, notifikasi, Bluetooth | NFR | M |
| 2.5 | Model data | ERD: layanan, kelas, mesin, pelanggan, order, item, siklus, pembayaran, pengeluaran, pengaturan, log | — | M |
| 2.6 | **Spesifikasi mesin antrian** | Algoritma pemecahan siklus, prioritas, penempatan mesin, jam tutup, estimasi + kasus uji | RB-02..09, RB-07a/b, 8.1 | L |
| 2.7 | Desain lisensi & aktivasi offline | Skema ID Perangkat, format kode, validasi offline, kode per versi mayor | 7.1, BR-LIC-08 | M |
| 2.8 | Strategi pengujian | Pemetaan script testing owner ke modul, target unit test, daftar HP & printer uji | — | S |

#### 3. Fondasi Aplikasi

| Kode | Paket Kerja | Hasil | Acuan BRD | Ukuran |
|---|---|---|---|---|
| 3.1 | Setup proyek Flutter, linting, struktur folder, build script | Repo siap dikembangkan | — | S |
| 3.2 | Database lokal, migrasi, enkripsi, soft delete | Lapisan data | NFR Keamanan, RB-13 | M |
| 3.3 | Komponen UI dasar & navigasi | Kit komponen, tema | — | M |
| 3.4 | PIN aplikasi | Layar PIN | BR-SET-04 | S |
| 3.5 | Profil usaha & pengaturan umum | Nama, logo, S&K nota, format nota, jam operasional & libur | BR-SET-01..05 | M |
| 3.6 | Aturan jam tutup | Pengaturan 3 pilihan + toleransi | BR-SET-06, 8.2.2 | S |
| 3.7 | Data bawaan (seed) | Kelas, layanan satuan, durasi pasca-cuci bawaan | 8.2 | S |

#### 4. Modul Operasional

| Kode | Paket Kerja | Hasil | Acuan BRD | Ukuran |
|---|---|---|---|---|
| 4.1 | Master layanan & harga | Kiloan, satuan, berat minimal, pembulatan, pakai mesin, bobot setara, durasi pasca-cuci | BR-SVC-01..08 | M |
| 4.2 | Kelas kecepatan (konfigurasi) | Nama, prioritas, biaya, janji minimum, boleh menyalip | BR-SVC-04, 8.2.1 | M |
| 4.3 | Data pelanggan | Tambah, cari, riwayat, piutang per pelanggan | BR-CUS-01..04 | M |
| 4.4 | Penerimaan order | Multi-layanan, kondisi & jumlah potong, foto, diskon, hitung total | BR-ORD-01..08, RB-01 | L |
| 4.5 | Status order & proses pasca-cuci | Diterima → … → Selesai/Dibatalkan, penanda tenggat | 6.2, BR-PRC-01..03 | M |
| 4.6 | Pengambilan cucian | Cari order, wajib lunas, nama pengambil | BR-PCK-01..03, RB-10 | M |
| 4.7 | Cucian tidak diambil | Penanda H+7 / H+30, daftar, catatan tindak lanjut | BR-PCK-04..06 | M |

#### 5. Modul Antrian Mesin

| Kode | Paket Kerja | Hasil | Acuan BRD | Ukuran |
|---|---|---|---|---|
| 5.1 | Master mesin cuci | CRUD mesin, kapasitas, durasi, status | BR-MCH-01..04 | S |
| 5.2 | **Mesin antrian (inti logika)** | Pemecahan siklus, prioritas kelas & menyalip, penempatan mesin tercepat, jam operasional & jam tutup, hitung ulang otomatis | BR-QUE-01..07, RB-02..06 | L |
| 5.3 | **Perhitungan estimasi** | Estimasi antrian, estimasi janji (jam kalender, libur tidak dihitung), maks keduanya, penanda Berisiko Terlambat | RB-07..09, RB-14, BR-QUE-08 | L |
| 5.4 | Pratinjau & peringatan di layar order | No. antrian, estimasi, peringatan kuota penuh | BR-ORD-04..05 | M |
| 5.5 | Tampilan kapasitas | Kapasitas hari ini & hari berikutnya | BR-QUE-11..12 | M |
| 5.6 | Papan mesin | Kartu mesin, Mulai/Selesai, mesin rusak di tengah siklus | BR-BRD-01..03, 05..06 | L |
| 5.7 | Timer & notifikasi offline | Notifikasi siklus selesai saat aplikasi tertutup/HP restart | BR-BRD-04, NFR Keandalan | M |
| 5.8 | Atur antrian manual | Naik/turun urutan, pindah mesin, pengingat mesin kosong | BR-QUE-09..10, BR-BRD-07 | M |

#### 6. Keuangan, Laporan & Nota

| Kode | Paket Kerja | Hasil | Acuan BRD | Ukuran |
|---|---|---|---|---|
| 6.1 | Pembayaran & piutang | Lunas/DP/bayar saat ambil, metode bayar, kembalian, bertahap, daftar piutang | BR-PAY-01..05 | M |
| 6.2 | Pengeluaran | Catat pengeluaran & kategori | BR-EXP-01..02 | S |
| 6.3 | Dashboard hari ini | Omzet, uang masuk, kapasitas, siap diambil, berisiko terlambat, belum diambil | BR-RPT-01 | M |
| 6.4 | Laporan inti | Omzet vs uang masuk, pengeluaran, laba rugi, piutang | BR-RPT-02..05, RB-15 | M |
| 6.5 | Laporan tambahan | Utilisasi mesin, ketepatan waktu, layanan & pelanggan teratas | BR-RPT-06..08 | M |
| 6.6 | Ekspor laporan | Excel/PDF | BR-RPT-09 | S |
| 6.7 | Integrasi printer Bluetooth | Cari & sambung printer 58/80 mm | BR-PRT-01 | M |
| 6.8 | Template cetak | Nota terima, label, nota pengambilan, cetak ulang | BR-PRT-02..05 | M |

#### 7. Lisensi, Backup & Distribusi

| Kode | Paket Kerja | Hasil | Acuan BRD | Ukuran |
|---|---|---|---|---|
| 7.1 | Layar aktivasi di aplikasi | ID Perangkat, salin/kirim email, input kode, validasi offline, kunci fitur | BR-LIC-01..05 | M |
| 7.2 | Info lisensi & catatan perubahan | Menu Info Lisensi, versi, changelog | BR-LIC-06, 09 | S |
| 7.3 | Kode per versi mayor | Validasi kode berdasarkan versi mayor | BR-LIC-08 | S |
| 7.4 | **BeresIn Penerbit (aplikasi Android internal)** | Aplikasi di HP owner untuk membuat No. Lisensi & Kode Aktivasi, register, backup, bagikan email (LISENSI 6) | BR-SAL-04 | M |
| 7.5 | Register lisensi | Format register (spreadsheet) + panduan pengisian | BR-SAL-05 | S |
| 7.6 | Backup & pulihkan | Backup otomatis harian, bagikan file, pulihkan, pengingat | BR-BAK-01..04 | M |
| 7.7 | Build & rilis APK | Script build bertanda tangan, penomoran versi, checklist rilis | BR-SAL-07 | S |

#### 8. Pengujian & QA

| Kode | Paket Kerja | Hasil | Ukuran |
|---|---|---|---|
| 8.1 | Unit test mesin antrian & estimasi | Seluruh contoh di BRD 8.1 + kasus tepi (mesin rusak, libur, jam tutup, menyalip) lulus | L |
| 8.2 | Unit/widget test modul lain | Cakupan logika harga, pembayaran, laporan | M |
| 8.3 | Integrasi dengan script testing owner | Script owner dijalankan **setelah development selesai** (Fase 2 QA, 1–12 Feb 2027) | M |
| 8.4 | Uji perangkat fisik | Minimal 1 HP kelas bawah (RAM 2–3 GB) + 3–5 merek printer | M |
| 8.5 | Uji kinerja & keandalan | Hitung ulang antrian ≤ 1 dtk untuk 200 siklus; tutup paksa tanpa kehilangan data | M |
| 8.6 | Uji aktivasi & backup | Kode salah HP ditolak, update tetap aktif, pulihkan di HP baru | S |
| 8.7 | UAT owner | Berita acara UAT sebelum pilot dan sebelum rilis | S |

#### 9. Pilot

| Kode | Paket Kerja | Hasil | Ukuran |
|---|---|---|---|
| 9.1 | Persiapan data pilot | Layanan, harga, mesin, pelanggan lama diinput | S |
| 9.2 | Go-live pilot | Semua order baru dicatat di aplikasi | S |
| 9.3 | Kalibrasi | Durasi siklus, durasi pasca-cuci, janji minimum disesuaikan data nyata | M |
| 9.4 | Perbaikan mingguan | Rilis minor (1.0.x) tiap minggu bila perlu | M |
| 9.5 | Evaluasi KPI pilot | Laporan: % order tercatat, waktu input, % tepat estimasi | S |

#### 10. Komersialisasi Shopee

| Kode | Paket Kerja | Hasil | Acuan BRD | Ukuran |
|---|---|---|---|---|
| 10.1 | Cek kebijakan Shopee | Kesimpulan: produk digital, meminta email via catatan pesanan | R5, D-26 | S |
| 10.2 | Harga final & target | Harga lisensi, paket, pindah HP, promo peluncuran | OI-09 | S |
| 10.3 | Pemilihan printer bundling | Model terpilih, distributor, garansi, stok awal | OI-18, BR-SHP-02..03 | M |
| 10.4 | Template email | Email #1, #2, pindah HP, update, upgrade | BR-SAL-02..03, 08 | S |
| 10.5 | Panduan pembeli | Panduan install APK, aktivasi, sambung printer (teks + video) | BR-SHP-04 | M |
| 10.6 | Materi listing | Judul, deskripsi, foto/screenshot, video demo, FAQ | BR-SHP-01 | M |
| 10.7 | Setup toko & produk | 3 produk awal: Lisensi, Paket + Printer, Pindah Lisensi (Upgrade v2 menyusul) | 7.17 | S |

#### 11. Rilis & Pasca Rilis

| Kode | Paket Kerja | Hasil | Ukuran |
|---|---|---|---|
| 11.1 | Go/No-Go | Checklist kesiapan disetujui owner | S |
| 11.2 | Rilis v1.0.0 & tayang listing | APK final di Google Drive, listing aktif | S |
| 11.3 | Pendampingan 4 minggu | Respons aktivasi sesuai SLA, perbaikan cepat 1.0.x | M |
| 11.4 | Backlog v1.x & v2 | Daftar fitur kecil gratis (1.x) dan fitur besar (v2) | S |

---

## 4. Jadwal

### 4.1 Gantt Chart

```mermaid
gantt
    title BeresIn Laundry v1 — Project Plan
    dateFormat YYYY-MM-DD
    axisFormat %d %b

    section 0. Inisiasi & Desain
    PRD, user flow, wireframe          :d1, 2026-12-07, 10d
    Arsitektur, model data, spek antrian & lisensi :d2, 2026-12-07, 10d
    M1 Desain disetujui                :milestone, m1, 2026-12-18, 0d

    section 1. Pembangunan MVP
    Sprint 1 Fondasi                   :s1, 2026-12-21, 5d
    Sprint 2 Layanan, pelanggan, order :s2, 2026-12-28, 5d
    Sprint 3 Mesin antrian & estimasi  :s3, 2027-01-04, 5d
    Sprint 4 Papan mesin & notifikasi  :s4, 2027-01-11, 5d
    Sprint 5 Bayar, ambil, printer     :s5, 2027-01-18, 5d
    Sprint 6 Laporan, lisensi, backup  :s6, 2027-01-25, 5d
    M2 MVP fitur lengkap               :milestone, m2, 2027-01-29, 0d

    section 2. QA
    Regresi, uji perangkat, perbaikan  :q1, 2027-02-01, 12d
    M3 RC1 & UAT pilot                 :milestone, m3, 2027-02-12, 0d

    section 3. Pilot
    Pilot di laundry sendiri           :p1, 2027-02-15, 54d
    M4 Evaluasi pilot                  :milestone, m4, 2027-04-09, 0d

    section 4. Persiapan Jual
    Kebijakan Shopee, harga, printer   :j3, 2027-03-01, 32d
    Fitur prioritas S                  :j1, 2027-03-08, 26d
    Alat penerbit & register lisensi   :j2, 2027-03-08, 12d
    Email, panduan, video, listing     :j4, 2027-03-22, 26d
    M5 Go/No-Go                        :milestone, m5, 2027-04-16, 0d

    section 5. Rilis
    Rilis v1.0.0 & listing tayang      :milestone, m6, 2027-04-19, 0d
    Pendampingan pasca rilis           :h1, 2027-04-19, 26d
```

### 4.2 Rincian Sprint Pembangunan MVP

| Sprint | Tanggal | Isi (kode WBS) | Demo di akhir sprint |
|---|---|---|---|
| 1 | 21–24 Des 2026 | 3.1–3.7 Fondasi, PIN, pengaturan, jam operasional, data bawaan | Aplikasi terbuka dengan PIN, pengaturan tersimpan |
| 2 | 28 Des 2026 – 1 Jan 2027 | 4.1–4.4 Layanan, kelas, pelanggan, penerimaan order (tanpa antrian) | Membuat order multi-layanan dengan total benar |
| 3 | 4–8 Jan 2027 | 5.1–5.5, 8.1 Master mesin, **mesin antrian**, estimasi, pratinjau & peringatan, kapasitas | Contoh 1 & 2 di BRD 8.1 menghasilkan angka yang sama |
| 4 | 11–15 Jan 2027 | 5.6–5.8, 4.5 Papan mesin, timer, notifikasi, atur manual, status order | Menjalankan siklus, notifikasi muncul saat aplikasi ditutup |
| 5 | 18–22 Jan 2027 | 6.1, 4.6–4.7, 6.7–6.8 Pembayaran, pengambilan, tidak diambil, printer & nota | Siklus penuh order → nota terima → ambil → nota pengambilan |
| 6 | 25–29 Jan 2027 | 6.2–6.4, 7.1–7.3, 7.6–7.7 Pengeluaran, dashboard, laporan inti, aktivasi, backup, build APK | APK bertanda tangan, aktivasi offline, backup & pulihkan |

> Sprint 1 dan 2 jatuh di libur Natal & Tahun Baru. Coding tetap berjalan, tetapi review owner bisa bergeser. Bila demo sprint tertunda, sprint berikutnya tetap jalan dan review digabung.

### 4.3 Kalender yang Perlu Diperhatikan

| Periode | Dampak |
|---|---|
| 25 Des 2026, 1 Jan 2027 | Libur; review owner melambat |
| ± Feb – Mar 2027 (Ramadan & Idul Fitri, **tanggal perkiraan** — cek kalender resmi) | Jatuh di tengah pilot. Lonjakan cucian menjelang Lebaran = uji beban nyata untuk antrian, tetapi owner lebih sibuk. Hindari rilis perubahan besar di minggu Lebaran |

---

## 5. Milestone & Kriteria Kelulusan (Gate)

| ID | Milestone | Tanggal | Kriteria lulus | Disetujui |
|---|---|---|---|---|
| M1 | Desain disetujui | 18 Des 2026 — **tercapai 7 Des 2026** | PRD, wireframe, arsitektur, spesifikasi antrian & lisensi disetujui owner | Owner ✓ |
| M2 | MVP fitur lengkap | 29 Jan 2027 | Semua kebutuhan **M** berjalan; unit test antrian lulus; demo sprint 6 diterima | Owner |
| M3 | RC1 & UAT pilot | 12 Feb 2027 | Script testing owner lulus; tidak ada bug kritis; uji di HP & printer fisik lulus | Owner |
| M4 | Evaluasi pilot | 9 Apr 2027 | 100% order pilot tercatat; ≥ 90% order selesai sesuai estimasi; tidak ada kehilangan data | Owner |
| M5 | Go/No-Go | 16 Apr 2027 | Fitur **S** siap; alat penerbit lisensi teruji; materi listing, email, panduan siap; harga & printer final; kebijakan Shopee dicek | Owner |
| M6 | Rilis v1.0.0 | 19 Apr 2027 | Listing tayang, APK final tersedia | Owner |

---

## 6. Definisi Selesai (Definition of Done)

Sebuah paket kerja dianggap selesai bila:

1. Memenuhi kriteria penerimaan di PRD/user story.
2. Unit test terkait lulus; untuk mesin antrian, **semua kasus di spesifikasi 2.6 lulus**.
3. Widget/integration test untuk alur utama modul tersebut lulus (script testing owner dijalankan di Fase 2 QA).
4. Berjalan di HP uji kelas bawah tanpa internet.
5. Sudah didemokan dan diterima owner.

---

## 7. Ketergantungan Utama

| Pekerjaan | Bergantung pada |
|---|---|
| Sprint 3 (mesin antrian) | 2.6 spesifikasi antrian disetujui; 4.1–4.2 layanan & kelas |
| Sprint 5 (printer) | Owner menyediakan minimal 1 printer Bluetooth untuk uji |
| 7.1 Aktivasi & 7.4 Alat penerbit | 2.7 desain lisensi disetujui |
| 7.7 Build APK rilis | Owner membuat & menyimpan keystore produksi |
| 8.3 Integrasi script testing | Owner membagikan script testing & cara menjalankannya **sebelum Fase 2 QA (1 Feb 2027)** |
| 9. Pilot | M3 lulus; HP & printer di outlet siap |
| 10.3 Printer bundling | Hasil uji kompatibilitas di 8.4 dan pilot |
| 10.6 Video demo listing | Aplikasi stabil dari pilot |

---

## 8. Risiko Proyek

| ID | Risiko | Dampak | Mitigasi |
|---|---|---|---|
| PR-01 | Logika antrian & estimasi salah di kasus tepi (libur, jam tutup, mesin rusak, menyalip) | Tinggi | Spesifikasi + kasus uji disetujui sebelum coding (2.6); unit test lengkap (8.1); kalibrasi di pilot |
| PR-02 | Review & keputusan owner menjadi hambatan karena pekerjaan AI agent jauh lebih cepat | Sedang | Demo singkat tiap akhir sprint; keputusan dicatat di BRD/PRD; review bisa digabung |
| PR-03 | Hal yang tidak bisa diuji AI agent (Bluetooth, notifikasi saat HP restart, HP kelas bawah) | Tinggi | Uji perangkat fisik oleh owner di setiap sprint terkait (8.4) |
| PR-04 | Script testing owner belum mencakup semua modul | Sedang | Pemetaan di 2.8; Claude menambah unit test untuk celah yang ada |
| PR-05 | Pilot bertepatan dengan musim Lebaran | Sedang | Hindari perubahan besar di minggu Lebaran; manfaatkan sebagai uji beban |
| PR-06 | Kebijakan Shopee tidak mengizinkan cara pengumpulan email/produk digital | Sedang | Cek di awal Fase 4 (10.1) agar masih ada waktu mengubah alur |
| PR-07 | Keystore APK hilang, sehingga update tidak bisa dipasang di atas versi lama | Tinggi | Keystore dicadangkan owner di dua tempat aman |
| PR-08 | Ruang lingkup bertambah selama pilot | Sedang | Permintaan baru masuk backlog 1.x/v2 kecuali bug atau kebutuhan **M** |

---

## 9. Komunikasi & Pelaporan

| Kegiatan | Frekuensi | Isi |
|---|---|---|
| Demo sprint | Akhir tiap sprint (Jumat) | Fitur yang selesai, hasil test, keputusan yang dibutuhkan |
| Laporan pilot | Mingguan selama pilot | Bug, catatan kalibrasi, KPI berjalan |
| Pembaruan dokumen | Setiap ada keputusan | BRD/PRD dan riwayat perubahan |
| Go/No-Go | Sekali, 16 Apr 2027 | Checklist M5 |

---

## 10. Riwayat Perubahan

| Versi | Tanggal | Perubahan |
|---|---|---|
| 0.3 | 7 Des 2026 | M1 tercapai (Fase 0 disetujui owner). Sprint 1 ditunda: development dipindah ke laptop lain yang akan dipasangi Flutter, JDK 17, Android SDK |
| 0.4 | 7 Des 2026 | Laptop Windows baru siap (Flutter 3.50.2, JDK 17, Android SDK 36). **Sprint 1 dikerjakan lebih awal** (jadwal asli 21–24 Des): WBS 3.1–3.7 dan US-201..206 selesai dengan tes otomatis; menunggu demo & penerimaan owner. Catatan: unggah logo (US-203 KP1) dipindah ke Sprint 5 bersama printer; reset PIN (P-07) menunggu fitur lisensi di Sprint 6 |
| 0.5 | 8 Des 2026 | Feedback uji Sprint 1 selesai (P-14, P-15). **Sprint 2 dikerjakan lebih awal** (jadwal asli 28 Des–1 Jan): US-301..303, 305, 401..403, 501, 502, 504..506 selesai dengan tes otomatis (137 tes lulus); keputusan P-16 & P-17; skema database v2. Menunggu demo & penerimaan owner. Catatan: antrian mesin & estimasi penuh di Sprint 3 (sementara estimasi = janji minimum kelas); pembayaran, refund saat batal & cetak nota di Sprint 5; daftar order per status di Sprint 4–5 |
| 0.6 | 9 Des 2026 | **Sprint 3 dikerjakan lebih awal** (jadwal asli 4–8 Jan 2027): WBS 5.1–5.5 dan 8.1 — master mesin + status (US-304), mesin antrian & estimasi (US-601..608), pratinjau & peringatan antrian penuh/horizon, estimasi manual (US-607 KP3), kapasitas hari ini & 7 hari (US-613). SPEC-Antrian TC-01..TC-24 lulus sebagai unit test (185 tes lulus, TC-25 notifikasi menyusul Sprint 4). Keputusan P-18 (versi dasar Mulai/Selesai & status mesin ditarik dari Sprint 4) dan P-19. Menunggu demo & penerimaan owner |
| 0.7 | 9 Des 2026 | **Sprint 4 dikerjakan lebih awal** (jadwal asli 11–15 Jan 2027): WBS 4.5 (status pasca-cuci & Siap Diambil), 5.6–5.8 — papan mesin lengkap (timer hitung mundur, pilih siklus lain, Selesai – keluarkan cucian), notifikasi offline siklus selesai + pengingat 10 menit (TC-25) + pengingat mesin kosong, atur antrian manual (naik/turun, kunci ke mesin), daftar order per status + pencarian no. HP, Siap Diambil dengan Batalkan 5 detik, riwayat status order; izin notifikasi & panduan penghemat baterai (sisa Sprint 1). 207 tes lulus; SPEC-Antrian TC-01..TC-25 lulus semua. Keputusan P-20..P-22. Menunggu demo & penerimaan owner; uji notifikasi wajib di HP fisik (TEST-STRATEGY) |
| 0.8 | 9 Des 2026 | **Sprint 5 dikerjakan lebih awal** (jadwal asli 18–22 Jan 2027): WBS 6.1 pembayaran & piutang (Lunas/DP/Bayar saat ambil, Lunas Tunai Pas, kembalian, pembayaran tambahan, koreksi = batalkan dengan alasan, daftar piutang + umur), 4.6 pengambilan (wajib lunas, nama pengambil, ambil sebelum siap dengan konfirmasi), 4.7 cucian belum diambil (H+7/H+30, telepon, tindak lanjut), 6.7–6.8 printer Bluetooth 58/80 mm & template (nota terima dengan no. antrian & S&K, label per kantong, nota pengambilan, cetak ulang tercatat) + bagikan nota sebagai gambar (P-26) + logo nota; pengembalian dana saat batal (P-23). 245 tes lulus. Perbaikan bug Sprint 4: detail order bisa gagal tampil setelah status order berubah (riwayat status dibaca sebagai JSON). Keputusan P-23..P-26. Menunggu demo & penerimaan owner; uji printer fisik wajib (WBS 8.4) |
| 0.9 | 9 Des 2026 | **Sprint 6 dikerjakan lebih awal** (jadwal asli 25–29 Jan 2027): WBS 7.1–7.3 aktivasi lisensi offline (ID Perangkat, tempel dari email, batas 5× gagal, cek versi mayor, info lisensi, catatan versi, cek sertifikat APK L-04) + reset PIN lewat lisensi (P-07); paket `packages/lisensi` + alat baris perintah laptop untuk kunci produksi, No. Lisensi & Kode Aktivasi (P-27); 6.2 pengeluaran (ubah, batal dengan alasan); 6.3–6.4 dashboard Beranda (kartu yang bisa diketuk, pengingat backup) & laporan (Omzet vs Uang Masuk per metode, pengeluaran per kategori, laba, piutang, periode); 7.6 backup harian otomatis + manual terenkripsi PIN di Documents/BeresIn (P-29), bagikan, pulihkan ke HP baru; 7.7 APK build 6. 268 tes aplikasi + 15 tes paket lisensi lulus. Keputusan P-27..P-29. Menunggu demo & penerimaan owner; berikutnya Fase 2 QA (mulai 1 Feb 2027) |
| 0.2 | 6 Des 2026 | Script testing owner dipindah ke Fase 2 QA (setelah development selesai); Definition of Done sprint memakai widget/integration test |
| 0.1 | 6 Des 2026 | Draft awal WBS & project plan dari BRD v0.7: pelaksana Claude (AI agent) + owner, Flutter, mulai 7 Des 2026, target rilis 19 Apr 2027 |
