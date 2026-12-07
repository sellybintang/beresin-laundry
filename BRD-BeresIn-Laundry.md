# Business Requirements Document (BRD)
# BeresIn Laundry — Aplikasi Pencatatan & Antrian Laundry untuk Owner

| Item | Keterangan |
|---|---|
| Nama Produk | BeresIn Laundry |
| Jenis Dokumen | Business Requirements Document |
| Versi | 0.8 (Draft untuk diskusi) |
| Tanggal | 6 Desember 2026 |
| Status | Draft — menunggu keputusan pada bagian **14. Open Issues** |
| Platform | Aplikasi mobile Android, **full offline** |
| Model Bisnis | Lisensi **beli putus**, dijual di marketplace (Shopee) |

---

## 1. Ringkasan Eksekutif

BeresIn Laundry adalah aplikasi mobile **khusus untuk pemilik laundry (owner)**. Aplikasi ini mencatat seluruh perjalanan cucian, mulai dari **cucian diterima**, **masuk antrian mesin cuci**, **diproses**, sampai **diambil pelanggan dan nota keluar**.

Pembeda utama BeresIn adalah **sistem antrian berbasis kapasitas mesin cuci**. Owner mendaftarkan mesin cuci beserta kapasitas per siklusnya, lalu aplikasi:

- memecah order besar menjadi beberapa siklus,
- menyusun antrian berdasarkan **kelas layanan yang dikonfigurasi owner** (kelas berprioritas lebih tinggi boleh menyalip),
- menghitung **estimasi selesai yang realistis** sebelum nota dicetak, tanpa pernah menjanjikan lebih cepat dari standar kelas layanan.

Aplikasi berjalan **100% tanpa internet** dan dijual sebagai **lisensi beli putus** melalui Shopee kepada UMKM laundry. Sebelum dijual, aplikasi dipilot terlebih dahulu di laundry milik sendiri.

---

## 2. Latar Belakang & Permasalahan

| No | Masalah | Dampak |
|---|---|---|
| P1 | Nota kertas hilang/rusak, pencatatan di buku | Sengketa dengan pelanggan, cucian tertukar |
| P2 | **Estimasi selesai hanya ditebak** dan tidak melihat kapasitas mesin | Janji ke pelanggan meleset, pelanggan kecewa |
| P3 | Owner tidak tahu antrian sudah penuh saat menerima cucian baru | Cucian menumpuk dan Express ikut terlambat |
| P4 | Status cucian tidak terpantau | Ada cucian yang terlewat atau terlambat |
| P5 | Piutang (belum bayar) tidak terpantau | Uang tertahan |
| P6 | Pemasukan dan pengeluaran tidak tercatat rapi | Owner tidak tahu laba sebenarnya |
| P7 | Aplikasi laundry yang ada umumnya berlangganan bulanan dan wajib online | Memberatkan UMKM dengan budget dan sinyal terbatas |

---

## 3. Tujuan Bisnis & Indikator Keberhasilan

### 3.1 Tujuan

| Kode | Tujuan |
|---|---|
| G1 | Mendigitalkan seluruh pencatatan order dari diterima sampai diambil di laundry pilot |
| G2 | Memberi estimasi selesai yang akurat berdasarkan kapasitas dan antrian mesin cuci |
| G3 | Memberi owner gambaran omzet, piutang, pengeluaran, dan laba |
| G4 | Menjual lisensi beli putus ke UMKM laundry melalui Shopee |

### 3.2 Indikator Keberhasilan (usulan, perlu disepakati)

| KPI | Target |
|---|---|
| Order di laundry pilot yang tercatat di aplikasi | 100% dalam 1 bulan setelah go-live |
| Waktu input satu order | ≤ 60 detik |
| Order yang selesai sesuai estimasi di nota | ≥ 90% |
| Rating toko/produk di Shopee | ≥ 4,7 |
| Lisensi terjual | Ditentukan owner (lihat OI-09) |

---

## 4. Ruang Lingkup

### 4.1 Termasuk (In Scope)

1. Aktivasi aplikasi dengan kode lisensi yang dibeli di Shopee.
2. Profil usaha dan pengaturan.
3. Master layanan dan harga (kiloan, satuan) serta **kelas kecepatan yang dapat dikonfigurasi** (mis. Reguler/Express/Kilat).
4. **Master mesin cuci** (kapasitas per siklus, durasi siklus, status).
5. Data pelanggan.
6. Penerimaan order.
7. **Antrian mesin cuci & perhitungan estimasi selesai.**
8. **Papan mesin**: mulai/selesai siklus, timer, dan notifikasi.
9. Pelacakan status setelah cuci (kering, setrika/lipat, siap diambil).
10. Pembayaran (lunas di depan, DP, bayar saat ambil) dan piutang.
11. Pengambilan cucian dan nota.
12. Cetak nota melalui printer thermal Bluetooth.
13. Pencatatan pengeluaran.
14. Laporan.
15. Backup dan pemulihan data.

### 4.2 Tidak Termasuk (Out of Scope)

1. Akun karyawan dan pengaturan hak akses; **hanya owner** yang memakai aplikasi.
2. Sinkronisasi antar perangkat, server, dan cloud.
3. Antrian untuk **mesin pengering dan setrika**; tahap ini dicatat sebagai status saja.
4. Penggabungan cucian beberapa pelanggan dalam satu siklus mesin.
5. Jemput-antar, aplikasi kurir, dan aplikasi pelanggan.
6. Notifikasi WhatsApp/SMS dan payment gateway.
7. Multi-outlet.

---

## 5. Stakeholder & Pengguna

| Peran | Deskripsi | Menggunakan aplikasi? |
|---|---|---|
| **Owner** | Pemilik laundry: menerima cucian, mengatur antrian mesin, menerima pembayaran, melihat laporan | Ya, satu-satunya pengguna |
| **Pelanggan laundry** | Menyerahkan dan mengambil cucian, menerima nota cetak | Tidak |
| **Tim BeresIn (penjual)** | Menjual lisensi di Shopee, mengirim kode lisensi, memberi dukungan | Tidak (proses di luar aplikasi) |

---

## 6. Proses Bisnis

### 6.1 Alur Utama

```mermaid
flowchart TD
    A[Pelanggan datang membawa cucian] --> B[Owner cek kondisi & jumlah potong]
    B --> C[Timbang / hitung satuan]
    C --> D[Pilih layanan & kecepatan<br/>Reguler / Express / Kilat]
    D --> E[Sistem memecah order menjadi siklus<br/>sesuai kapasitas mesin]
    E --> F[Sistem menempatkan siklus di antrian<br/>kelas prioritas lebih tinggi menyalip]
    F --> G[Tampil: no. antrian + estimasi mulai cuci<br/>+ estimasi selesai = maks antrian, janji minimum]
    G --> H{Antrian penuh /<br/>estimasi mundur?}
    H -->|Ya| I[Peringatan ke owner:<br/>informasikan pelanggan / tawarkan Express]
    H -->|Tidak| J
    I --> J{Pembayaran}
    J -->|Lunas / DP| K[Catat pembayaran]
    J -->|Bayar saat ambil| L[Tercatat sebagai piutang]
    K --> M[Cetak nota terima + label]
    L --> M
    M --> N[Papan Mesin: owner tekan MULAI saat cucian masuk mesin]
    N --> O[Timer berjalan → notifikasi siklus selesai]
    O --> P{Semua siklus order selesai?}
    P -->|Belum| N
    P -->|Sudah| Q[Kering → Setrika/Lipat → Kemas]
    Q --> R[Status: Siap Diambil]
    R --> S[Pelanggan datang]
    S --> T{Lunas?}
    T -->|Belum| U[Pelunasan]
    T -->|Sudah| V[Serahkan cucian]
    U --> V
    V --> W[Cetak nota pengambilan → Order Selesai]
```

### 6.2 Status Order

| Status | Arti | Pemicu |
|---|---|---|
| **Diterima** | Order tercatat, nota terima tercetak | Owner menyimpan order |
| **Dalam Antrian** | Ada siklus cuci yang menunggu mesin | Otomatis setelah order disimpan |
| **Dicuci** | Minimal satu siklus sedang berjalan | Owner menekan *Mulai* pada siklus pertama |
| **Diproses** | Semua siklus cuci selesai; tahap kering, setrika/lipat, kemas | Otomatis setelah siklus terakhir selesai |
| **Siap Diambil** | Sudah dikemas | Owner menandai |
| **Selesai** | Diserahkan ke pelanggan dan lunas | Owner menandai saat pengambilan |
| **Dibatalkan** | Order dibatalkan (wajib alasan) | Owner |

> Layanan yang **tidak memakai mesin cuci** (mis. *Setrika Saja*, cuci sepatu manual) melewati status *Dalam Antrian* dan *Dicuci*, lalu langsung ke *Diproses*.

---

## 7. Kebutuhan Bisnis (Business Requirements)

Prioritas: **M** = Must (MVP), **S** = Should, **C** = Could (fase berikutnya).

### 7.1 Lisensi & Aktivasi

| ID | Kebutuhan | Prioritas |
|---|---|---|
| BR-LIC-01 | **Tidak ada mode demo.** Saat pertama dibuka, aplikasi langsung menampilkan layar aktivasi; fitur lain terkunci sampai aktif | M |
| BR-LIC-02 | Layar aktivasi menampilkan **ID Perangkat** yang unik per HP, dengan tombol **Salin** dan **Kirim via Email** (membuka aplikasi email berisi template balasan) | M |
| BR-LIC-03 | Owner memasukkan **No. Lisensi** dan **Kode Aktivasi** yang diterima lewat email; aplikasi memvalidasi **tanpa internet** | M |
| BR-LIC-04 | Kode aktivasi **hanya berlaku untuk ID Perangkat yang didaftarkan**; bila dipakai di HP lain, aplikasi menolak dengan pesan yang jelas | M |
| BR-LIC-05 | Aktivasi tetap berlaku setelah **update APK** atau **install ulang di HP yang sama** | M |
| BR-LIC-06 | Menu *Info Lisensi*: no. lisensi, email pemilik, ID perangkat, tanggal aktivasi, versi aplikasi | M |
| BR-LIC-07 | **Pindah HP selalu berbayar**: HP baru menampilkan ID Perangkat baru, owner mengajukan ke BeresIn, lalu menerima kode aktivasi baru. Data dipindahkan lewat fitur backup & pulihkan (BR-BAK-03). Pengecualian: reset pabrik/ganti ROM di HP yang sama gratis 1× | M |
| BR-LIC-08 | Kode aktivasi berlaku untuk **satu versi mayor** (mis. semua versi 1.x). APK versi mayor baru (mis. 2.0) meminta kode upgrade; pembeli yang tidak upgrade **tetap bisa memakai versi lamanya selamanya** | M |
| BR-LIC-09 | Menu *Info Lisensi* menampilkan versi aplikasi dan **catatan perubahan** (apa yang diperbaiki/ditambah) setelah update | S |

> Proses penjualan dan penerbitan kode di sisi BeresIn dijelaskan di **7.16**.

### 7.2 Profil Usaha & Pengaturan

| ID | Kebutuhan | Prioritas |
|---|---|---|
| BR-SET-01 | Nama laundry, alamat, no. HP, dan logo untuk header nota | M |
| BR-SET-02 | Catatan kaki nota (syarat & ketentuan) | M |
| BR-SET-03 | **Jam operasional** per hari dan hari libur (dasar perhitungan antrian) | M |
| BR-SET-04 | PIN untuk membuka aplikasi | M |
| BR-SET-05 | Format nomor nota (mis. `BRS-20261206-0001`) | S |
| BR-SET-06 | **Aturan siklus di jam tutup** dapat dikonfigurasi: *harus selesai sebelum tutup*, *boleh lewat maksimal X menit*, atau *bebas* (lihat 8.2.2) | M |

### 7.3 Master Layanan & Harga

| ID | Kebutuhan | Prioritas |
|---|---|---|
| BR-SVC-01 | Layanan **kiloan** dengan harga per kg dan **berat minimal** | M |
| BR-SVC-02 | Layanan **satuan** (bed cover, jas, boneka, sepatu, dll.) | M |
| BR-SVC-03 | Kategori layanan dapat ditambah owner (Cuci Kering Lipat, Cuci Setrika, Setrika Saja, dll.) | M |
| BR-SVC-04 | **Kelas kecepatan dapat dikonfigurasi owner**: tambah/ubah/nonaktifkan kelas, dengan atribut nama, **urutan prioritas**, tambahan biaya (nominal/persen/per kg), **janji minimum** (jam), dan **boleh menyalip antrian (Ya/Tidak)**. Disediakan nilai bawaan (lihat 8.2.1) | M |
| BR-SVC-05 | Setiap layanan punya pengaturan **"Pakai mesin cuci: Ya/Tidak"** | M |
| BR-SVC-06 | Setiap layanan punya **durasi pasca-cuci** (waktu kering + setrika/lipat + kemas, mis. 6 jam). Durasi ini dipakai untuk menghitung estimasi selesai | M |
| BR-SVC-07 | Layanan satuan yang memakai mesin punya **bobot setara kg per item** agar bisa dihitung dalam kapasitas mesin. Aplikasi menyediakan **nilai bawaan** yang bisa diubah owner (lihat 8.2.3) | M |
| BR-SVC-08 | Aturan pembulatan berat (mis. ke 0,1 / 0,5 kg ke atas) | S |

### 7.4 Master Mesin Cuci

| ID | Kebutuhan | Prioritas |
|---|---|---|
| BR-MCH-01 | Owner dapat menambah, mengubah, dan menonaktifkan mesin cuci | M |
| BR-MCH-02 | Data mesin: nama/nomor, **kapasitas per siklus (kg)**, **durasi satu siklus (menit)** | M |
| BR-MCH-03 | Status mesin: **Aktif**, **Rusak**, **Perawatan**. Mesin yang tidak aktif tidak menerima antrian | M |
| BR-MCH-04 | Mesin boleh punya kapasitas dan durasi yang berbeda-beda | M |
| BR-MCH-05 | Durasi siklus dapat dibedakan per jenis program (mis. normal 50 menit, cepat 30 menit) | C |

### 7.5 Data Pelanggan

| ID | Kebutuhan | Prioritas |
|---|---|---|
| BR-CUS-01 | Simpan nama, no. HP, alamat (opsional), dan catatan | M |
| BR-CUS-02 | Cari pelanggan berdasarkan nama atau no. HP | M |
| BR-CUS-03 | Riwayat order dan piutang per pelanggan | M |
| BR-CUS-04 | Tambah pelanggan baru langsung dari layar order | M |

### 7.6 Penerimaan Order

| ID | Kebutuhan | Prioritas |
|---|---|---|
| BR-ORD-01 | Buat order: pelanggan, layanan, berat/jumlah, kecepatan | M |
| BR-ORD-02 | Satu order boleh berisi beberapa layanan | M |
| BR-ORD-03 | Catat jumlah potong dan kondisi cucian (noda, luntur, robek, barang di saku) | M |
| BR-ORD-04 | **Sebelum disimpan**, tampilkan pratinjau: jumlah siklus, no. antrian, estimasi mulai cuci, dan **estimasi selesai** | M |
| BR-ORD-05 | Peringatan bila **kuota hari ini sudah penuh** dan estimasi mundur ke hari berikutnya, dengan pilihan: lanjut, ubah ke Express, atau batal | M |
| BR-ORD-06 | Total harga dihitung otomatis; diskon nominal/persen | M |
| BR-ORD-07 | Foto cucian sebagai bukti kondisi awal | S |
| BR-ORD-08 | Owner dapat mengubah estimasi selesai secara manual (mis. atas permintaan pelanggan) | S |

### 7.7 Antrian Mesin Cuci

| ID | Kebutuhan | Prioritas |
|---|---|---|
| BR-QUE-01 | Order yang memakai mesin **dipecah otomatis menjadi siklus** sesuai kapasitas mesin (lihat RB-02) | M |
| BR-QUE-02 | **Satu siklus hanya berisi cucian satu order**; tidak digabung dengan pelanggan lain | M |
| BR-QUE-03 | Urutan antrian mengikuti **urutan prioritas kelas** yang dikonfigurasi owner; di dalam kelas yang sama berlaku urutan waktu masuk (FIFO) | M |
| BR-QUE-04 | Kelas yang diizinkan menyalip mendahului siklus kelas berprioritas lebih rendah yang **belum dimulai**, tetapi **tidak menghentikan** siklus yang sedang berjalan | M |
| BR-QUE-05 | Setiap siklus ditempatkan otomatis ke **mesin aktif yang paling cepat kosong**. Siklus dari order yang sama boleh berjalan paralel di beberapa mesin | M |
| BR-QUE-06 | Siklus dijadwalkan dalam **jam operasional** sesuai **aturan jam tutup** yang dikonfigurasi (BR-SET-06); sisa antrian otomatis berpindah ke hari buka berikutnya | M |
| BR-QUE-07 | Antrian **dihitung ulang otomatis** saat ada order baru, Express menyalip, mesin rusak/aktif kembali, siklus terlambat dimulai, atau order dibatalkan | M |
| BR-QUE-08 | Order yang estimasi barunya **melewati estimasi di nota** (mis. karena disalip Express atau mesin rusak) ditandai **"Berisiko Terlambat"** | M |
| BR-QUE-09 | Owner dapat memindahkan urutan antrian secara manual (naik/turun) | S |
| BR-QUE-10 | Owner dapat memindahkan siklus ke mesin tertentu secara manual | S |
| BR-QUE-11 | Tampilan **kapasitas hari ini**: total siklus tersedia, terpakai, dan sisa (mis. "31 dari 42 siklus terpakai") | M |
| BR-QUE-12 | Tampilan kapasitas beberapa hari ke depan, sebagai dasar menerima atau menolak order besar | S |

### 7.8 Papan Mesin

| ID | Kebutuhan | Prioritas |
|---|---|---|
| BR-BRD-01 | Setiap mesin tampil sebagai kartu dengan status: **Kosong**, **Berjalan (sisa waktu)**, **Selesai – keluarkan cucian**, **Rusak/Perawatan** | M |
| BR-BRD-02 | Kartu menampilkan siklus berikutnya: no. nota, nama pelanggan, berat, kelas (Kilat/Express/Reguler) | M |
| BR-BRD-03 | Tombol **Mulai** untuk menjalankan siklus; timer berjalan sesuai durasi mesin | M |
| BR-BRD-04 | **Notifikasi di HP** saat siklus selesai, tetap berfungsi tanpa internet dan saat aplikasi ditutup | M |
| BR-BRD-05 | Tombol **Selesai**; setelah semua siklus order selesai, status order otomatis menjadi *Diproses* | M |
| BR-BRD-06 | Menandai mesin **Rusak** di tengah siklus; siklus tersebut kembali ke antrian paling depan | M |
| BR-BRD-07 | Pengingat bila mesin kosong tetapi masih ada antrian (mis. lebih dari 10 menit) | S |

### 7.9 Proses Setelah Cuci

| ID | Kebutuhan | Prioritas |
|---|---|---|
| BR-PRC-01 | Daftar order berstatus *Diproses* beserta tenggat masing-masing | M |
| BR-PRC-02 | Menandai order *Siap Diambil* dengan sekali ketuk | M |
| BR-PRC-03 | Penanda order yang mendekati atau melewati estimasi selesai | M |

### 7.10 Pembayaran & Piutang

| ID | Kebutuhan | Prioritas |
|---|---|---|
| BR-PAY-01 | Waktu bayar: **Lunas di depan**, **DP**, **Bayar saat ambil** | M |
| BR-PAY-02 | Metode bayar dicatat: Tunai, Transfer, QRIS (statis), E-wallet | M |
| BR-PAY-03 | Hitung kembalian untuk pembayaran tunai | M |
| BR-PAY-04 | Pembayaran bertahap (DP + pelunasan) | M |
| BR-PAY-05 | Daftar piutang beserta umurnya | M |

### 7.11 Pengambilan & Nota

| ID | Kebutuhan | Prioritas |
|---|---|---|
| BR-PCK-01 | Cari order berdasarkan no. nota, nama, atau no. HP | M |
| BR-PCK-02 | Order belum lunas wajib dilunasi sebelum berstatus *Selesai* | M |
| BR-PCK-03 | Catat tanggal ambil dan nama pengambil (bila diwakilkan) | S |
| BR-PCK-04 | **Cucian tidak diambil, bertahap**: order *Siap Diambil* ditandai **"Belum Diambil"** setelah H+7 dari estimasi selesai, dan **"Perlu Tindak Lanjut"** setelah H+30. Kedua batas hari dapat diatur owner | M |
| BR-PCK-05 | Daftar cucian per tahap penanda, diurutkan dari yang paling lama, beserta no. HP pelanggan dan sisa tagihan | M |
| BR-PCK-06 | Owner mencatat tindak lanjut (mis. sudah dihubungi, dijanjikan ambil tanggal X, diselesaikan sesuai S&K) dengan catatan & tanggal. Aplikasi **hanya menandai dan mencatat**; keputusan akhir mengikuti syarat & ketentuan yang tercetak di nota | S |

### 7.12 Cetak Nota & Label

| ID | Kebutuhan | Prioritas |
|---|---|---|
| BR-PRT-01 | Terhubung ke printer thermal Bluetooth 58 mm / 80 mm | M |
| BR-PRT-02 | **Nota terima**: identitas laundry, no. nota, pelanggan, rincian layanan, berat, total, status bayar, **no. antrian**, **estimasi selesai**, syarat & ketentuan | M |
| BR-PRT-03 | **Label cucian** (no. nota, nama, jumlah kantong) | M |
| BR-PRT-04 | **Nota pengambilan/pelunasan** | M |
| BR-PRT-05 | Cetak ulang nota | M |
| BR-PRT-06 | Bagikan nota sebagai gambar/PDF (tanpa internet, lewat menu bagikan di HP) | C |

### 7.13 Pengeluaran

| ID | Kebutuhan | Prioritas |
|---|---|---|
| BR-EXP-01 | Catat pengeluaran: tanggal, kategori, nominal, catatan | M |
| BR-EXP-02 | Kategori dapat diatur (deterjen, pewangi, plastik, listrik, air, gas, gaji, sewa, servis mesin, lain-lain) | M |

### 7.14 Laporan

| ID | Kebutuhan | Prioritas |
|---|---|---|
| BR-RPT-01 | **Dashboard hari ini**: order masuk, total kg, **omzet**, **uang masuk**, pengeluaran, kapasitas mesin terpakai, order siap diambil, order berisiko terlambat, cucian belum diambil | M |
| BR-RPT-02 | Laporan pemasukan per periode dengan dua angka: **Omzet** (nilai order yang dibuat pada periode itu) dan **Uang Masuk** (pembayaran yang diterima pada periode itu, per metode bayar) | M |
| BR-RPT-03 | Laporan pengeluaran per kategori | M |
| BR-RPT-04 | Laba rugi sederhana per periode = **Uang Masuk − Pengeluaran** | M |
| BR-RPT-05 | Laporan piutang | M |
| BR-RPT-06 | **Utilisasi mesin**: jumlah siklus dan jam pemakaian per mesin per periode | S |
| BR-RPT-07 | **Ketepatan waktu**: persentase order selesai sesuai estimasi | S |
| BR-RPT-08 | Layanan terlaris dan pelanggan teratas | S |
| BR-RPT-09 | Ekspor laporan ke Excel/PDF | S |

### 7.15 Backup & Pemulihan

| ID | Kebutuhan | Prioritas |
|---|---|---|
| BR-BAK-01 | Backup otomatis harian ke penyimpanan HP | M |
| BR-BAK-02 | Bagikan file backup ke Google Drive/WhatsApp/lainnya lewat menu bagikan di HP | M |
| BR-BAK-03 | Pulihkan data dari file backup (mis. saat ganti HP) | M |
| BR-BAK-04 | Pengingat bila sudah lebih dari 7 hari belum ada backup di luar HP | S |

### 7.16 Penjualan & Penerbitan Lisensi (Proses di Sisi BeresIn)

Proses ini dijalankan tim BeresIn di luar aplikasi laundry.

```mermaid
flowchart TD
    A[Pembeli checkout di Shopee<br/>& mencantumkan email] --> B[BeresIn kirim email #1:<br/>No. Lisensi + link Google Drive APK + panduan install]
    B --> C[Pembeli install APK<br/>aplikasi menampilkan ID Perangkat]
    C --> D[Pembeli balas email dengan ID Perangkat]
    D --> E[BeresIn terbitkan Kode Aktivasi<br/>untuk No. Lisensi + ID Perangkat]
    E --> F[BeresIn kirim email #2: Kode Aktivasi]
    F --> G[Pembeli masukkan kode → aplikasi aktif<br/>selanjutnya full offline]
    G --> H[Pesanan Shopee diselesaikan]
```

| ID | Kebutuhan | Prioritas |
|---|---|---|
| BR-SAL-01 | Email pembeli dikumpulkan lewat **catatan pesanan (pesan untuk penjual) saat checkout**. Deskripsi produk meminta pembeli menulis email; bila kosong atau salah, penjual menanyakan lewat chat Shopee | M |
| BR-SAL-02 | **Email #1** berisi: No. Lisensi, link Google Drive APK, panduan install (termasuk cara mengizinkan instalasi dari sumber tidak dikenal), dan cara mengirim ID Perangkat | M |
| BR-SAL-03 | **Email #2** berisi Kode Aktivasi dan panduan memasukkannya | M |
| BR-SAL-04 | **BeresIn Penerbit**: aplikasi Android internal di HP owner untuk membuat No. Lisensi dan Kode Aktivasi dari No. Lisensi + ID Perangkat. Kode tidak bisa dipalsukan tanpa aplikasi ini (detail: LISENSI-BeresIn-Laundry.md) | M |
| BR-SAL-05 | **Buku register lisensi**: no. pesanan Shopee, email, no. lisensi, ID perangkat, kode aktivasi, tanggal aktivasi, riwayat pindah HP | M |
| BR-SAL-06 | **Pindah HP berbayar**: pembeli membeli produk *"Jasa Pindah Lisensi"* di Shopee, mengirim no. lisensi + ID Perangkat baru via email, lalu BeresIn menerbitkan kode baru dan mencatatnya di register | M |
| BR-SAL-07 | **Distribusi update**: setiap versi baru, baik **perbaikan bug** maupun **update fitur**, dikirim via email ke semua pembeli terdaftar (link Google Drive baru + catatan perubahan) | M |
| BR-SAL-08 | Template email baku (email #1, #2, pindah HP, update versi, upgrade versi mayor) agar respons cepat dan konsisten | S |
| BR-SAL-09 | **Kebijakan update**: perbaikan bug dan fitur kecil **gratis** (versi minor, mis. 1.1 → 1.2, aktivasi tetap berlaku). Fitur besar dirilis sebagai **versi mayor berbayar** (mis. 2.0) dengan harga upgrade khusus untuk pembeli lama, dijual sebagai produk *"Upgrade BeresIn v2"* di Shopee | M |
| BR-SAL-10 | **SLA balasan email aktivasi**: ≤ 2 jam pada jam kerja dan maksimal 1×24 jam | M |
| BR-SAL-11 | Reset pabrik/ganti ROM di HP yang sama: kode baru **gratis 1×** per lisensi bila pembeli dapat menunjukkan HP yang sama (mis. foto info perangkat); selanjutnya mengikuti tarif pindah HP | M |

### 7.17 Produk & Harga di Shopee

| Produk | Jenis | Harga (usulan awal) | Keterangan |
|---|---|---|---|
| **Lisensi BeresIn Laundry v1** | Digital | **Rp 100–250 rb** (posisi terjangkau) | No. Lisensi + link APK via email |
| **Paket Lisensi + Printer Bluetooth 58 mm** | Digital + fisik | Harga lisensi + harga printer, dengan potongan paket | Printer dikirim fisik; lisensi tetap via email dan bisa diaktifkan sebelum printer tiba |
| **Jasa Pindah Lisensi** | Digital | **±25% harga lisensi** (≈ Rp 25–62,5 rb) | Untuk HP baru; reset pabrik di HP yang sama gratis 1× |
| **Upgrade BeresIn v2** | Digital | Ditentukan saat v2 dirilis | Harga khusus pembeli v1 (BR-SAL-09) |

| ID | Kebutuhan | Prioritas |
|---|---|---|
| BR-SHP-01 | Listing memuat: video demo, screenshot, daftar fitur, spesifikasi HP minimal, daftar printer yang didukung, alur aktivasi via email, kebijakan pindah HP & update | M |
| BR-SHP-02 | Varian bundling hanya memakai **model printer yang sudah diuji** dengan BeresIn | M |
| BR-SHP-03 | Pengelolaan **stok printer**, pengiriman, dan klaim garansi printer (mengikuti garansi distributor) dicatat di register penjualan | M |
| BR-SHP-04 | Pembeli bundling mendapat panduan **menyambungkan printer** ke BeresIn (bergambar/video) | M |
| BR-SHP-05 | Harga final ditetapkan setelah membandingkan harga pesaing dan memperhitungkan **potongan biaya admin/layanan Shopee** | M |

---

## 8. Aturan Bisnis (Business Rules)

| ID | Aturan |
|---|---|
| RB-01 | Total layanan kiloan = max(berat setelah pembulatan, berat minimal) × harga per kg + biaya kecepatan |
| RB-02 | **Pemecahan siklus**: berat yang masuk mesin (kg, atau bobot setara untuk satuan) dibagi sesuai kapasitas mesin yang ditempati. Setiap siklus berisi min(sisa berat, kapasitas mesin). Contoh: 12 kg di mesin 8 kg menjadi 2 siklus (8 kg + 4 kg) |
| RB-03 | Satu siklus = satu order. Sisa kapasitas mesin pada sebuah siklus **tidak** diisi cucian order lain |
| RB-04 | Prioritas antrian mengikuti urutan prioritas kelas (angka kecil = lebih prioritas), lalu urutan waktu order dibuat. Kelas yang tidak diizinkan menyalip diperlakukan setara dengan kelas di bawahnya dalam urutan FIFO |
| RB-05 | Siklus yang sedang berjalan tidak pernah dihentikan karena prioritas, kecuali mesin ditandai Rusak |
| RB-06 | Siklus dijadwalkan sesuai **aturan jam tutup** yang dipilih owner (8.2.2). Bawaan: boleh selesai maksimal 30 menit setelah jam tutup |
| RB-07 | **Estimasi antrian** = waktu selesai siklus cuci terakhir + durasi pasca-cuci layanan, disesuaikan dengan jam operasional |
| RB-07a | **Estimasi janji** = waktu order diterima + janji minimum kelas, dihitung dalam **jam kalender** dengan **hari libur tidak dihitung** (mis. Reguler 48 jam diterima Sabtu 10.00, Minggu libur → Selasa 10.00) |
| RB-07b | **Estimasi selesai di nota = yang paling lama antara Estimasi antrian dan Estimasi janji.** Bila jatuh di luar jam operasional, digeser ke jam buka berikutnya. Bila order berisi beberapa layanan, ambil yang paling lama |
| RB-08 | **Kuota harian** = Σ per mesin aktif jumlah siklus yang muat dalam jam operasional **sesuai aturan jam tutup**: *harus selesai* = ⌊menit buka ÷ durasi⌋; *toleransi X* = ⌊(menit buka + X) ÷ durasi⌋; *bebas* = ⌈menit buka ÷ durasi⌉. Contoh 3 mesin × 50 menit, buka 720 menit: harus selesai **42**, toleransi 30 (bawaan) **45**, bebas **45** siklus/hari. Rincian di SPEC-Antrian bagian 8 |
| RB-09 | Estimasi yang **sudah tercetak di nota tidak berubah otomatis**. Bila estimasi baru melewatinya, order ditandai *Berisiko Terlambat* |
| RB-10 | Order tidak bisa berstatus *Selesai* bila masih ada sisa tagihan |
| RB-11 | Nomor nota tidak dipakai ulang, termasuk untuk order yang dibatalkan |
| RB-12 | Harga pada order tersimpan tidak berubah bila master harga diubah |
| RB-13 | Data tidak dihapus permanen (soft delete) agar laporan tetap konsisten |
| RB-14 | Perubahan konfigurasi (kelas kecepatan, janji minimum, aturan jam tutup, durasi pasca-cuci, bobot setara) **hanya berlaku untuk order baru**. Estimasi di nota order lama tidak berubah; antrian order lama dihitung ulang dan penanda *Berisiko Terlambat* diperbarui |
| RB-15 | **Omzet** dicatat pada tanggal order dibuat (order dibatalkan dikeluarkan). **Uang Masuk** dicatat pada tanggal setiap pembayaran diterima. Contoh: order Rp 50 rb Senin, DP Rp 20 rb Senin, pelunasan Rp 30 rb Rabu → Senin: omzet Rp 50 rb, uang masuk Rp 20 rb; Rabu: omzet Rp 0, uang masuk Rp 30 rb |

### 8.1 Contoh Perhitungan Antrian

Kondisi: buka 08.00–20.00 setiap hari. Mesin A 8 kg/50 menit, Mesin B 8 kg/50 menit, Mesin C 10 kg/60 menit. Layanan Cuci Setrika dengan durasi pasca-cuci 8 jam (Reguler) dan 3 jam (Express). Kelas memakai nilai bawaan 8.2.1 (Reguler janji 48 jam, Express 24 jam). Hari ini = H.

**Contoh 1 — antrian lancar (janji minimum yang menentukan)**

| Masuk | Order | Siklus & penempatan | Estimasi antrian | Estimasi janji | **Di nota** |
|---|---|---|---|---|---|
| H 08.10 | #1 Reguler 12 kg | 8 kg di A 08.10–09.00, 4 kg di B 08.10–09.00 | H 17.00 | H+2 08.10 | **H+2 08.10** |
| H 08.20 | #2 Reguler 9 kg | 9 kg di C 08.20–09.20 | H 17.20 | H+2 08.20 | **H+2 08.20** |
| H 08.30 | #3 Reguler 5 kg | 5 kg di A 09.00–09.50 | H 17.50 | H+2 08.30 | **H+2 08.30** |
| H 08.40 | #4 **Express** 6 kg | **Menyalip #3** → A 09.00–09.50 | H 12.50 | H+1 08.40 | **H+1 08.40** |
| — | #3 dihitung ulang | 5 kg pindah ke B 09.00–09.50 | H 17.50 | — | tetap H+2 08.30 |

**Contoh 2 — antrian penuh (antrian yang menentukan)**

Pada H 15.00 antrian sudah terisi sampai H+2 siang. Order baru #50 Reguler 7 kg baru dapat mesin di H+2 13.00–13.50, lalu butuh 8 jam pasca-cuci. Sampai jam tutup H+2 20.00 baru terpakai 6 jam 10 menit, sisa 1 jam 50 menit dilanjutkan saat buka berikutnya, sehingga estimasi antrian = **H+3 09.50**. Ini lebih lama dari estimasi janji (H+2 15.00), maka nota mencetak **H+3 09.50** dan owner mendapat peringatan *"Antrian penuh, estimasi mundur 1 hari"* sebelum menyimpan order.

> Dengan aturan ini, nota **tidak pernah menjanjikan lebih cepat dari standar kelas**, tetapi otomatis mundur saat mesin memang penuh.

### 8.2 Konfigurasi Bawaan (dapat diubah owner)

#### 8.2.1 Kelas Kecepatan

| Kelas | Urutan prioritas | Tambahan biaya | Janji minimum | Boleh menyalip |
|---|---|---|---|---|
| Kilat | 1 | +100% | 6 jam | Ya |
| Express | 2 | +50% | 24 jam | Ya |
| Reguler | 3 | — | 48 jam | — |

Owner dapat menambah kelas (mis. *Super Kilat 3 jam*), mengganti nama, mengubah urutan, atau menonaktifkan kelas yang tidak dipakai (mis. hanya Reguler & Express).

#### 8.2.2 Aturan Siklus di Jam Tutup

| Pilihan | Perilaku | Catatan |
|---|---|---|
| Harus selesai sebelum tutup | Siklus yang selesainya melewati jam tutup dijadwalkan ke hari berikutnya | Paling aman, kapasitas sore berkurang |
| **Boleh lewat maksimal X menit** *(bawaan, X = 30)* | Siklus boleh dimulai bila selesai ≤ X menit setelah jam tutup | Seimbang |
| Bebas | Siklus boleh dimulai kapan saja dalam jam buka | Risiko cucian basah tertinggal semalaman di mesin (bau apek) — aplikasi menampilkan peringatan |

#### 8.2.3 Layanan Satuan & Bobot Setara

| Item | Pakai mesin cuci | Bobot setara |
|---|---|---|
| Bed cover single | Ya | 3 kg |
| Bed cover queen/king | Ya | 5 kg |
| Selimut | Ya | 3 kg |
| Boneka besar | Ya | 2 kg |
| Sepatu | Tidak (manual) | — |
| Tas | Tidak (manual) | — |
| Karpet | Tidak (manual) | — |
| Jas / dry clean | Tidak | — |

#### 8.2.4 Durasi Pasca-Cuci (dikalibrasi saat pilot)

| Layanan | Reguler | Express | Kilat |
|---|---|---|---|
| Cuci Kering Lipat | 4 jam | 2 jam | 1 jam |
| Cuci Setrika | 8 jam | 3 jam | 2 jam |
| Setrika Saja (tanpa mesin) | 6 jam | 3 jam | 2 jam |

---

## 9. Kebutuhan Non-Fungsional

| Kategori | Kebutuhan |
|---|---|
| Konektivitas | **Seluruh fitur berjalan tanpa internet** |
| Platform | Android 8.0 ke atas; lancar di HP kelas bawah–menengah (RAM 2–3 GB) |
| Kinerja | Perhitungan ulang antrian ≤ 1 detik untuk 200 siklus aktif; buka layar order ≤ 2 detik |
| Kemudahan | Bahasa Indonesia, tombol besar, input order ≤ 4 langkah, papan mesin terbaca sekilas |
| Keandalan | Timer dan notifikasi siklus tetap akurat meski aplikasi ditutup atau HP restart |
| Keamanan | PIN aplikasi, data lokal terenkripsi |
| Kapasitas | Minimal 3 tahun data (± 50.000 order) |
| Privasi | Data pelanggan tersimpan hanya di HP owner; mengikuti UU No. 27/2022 tentang Pelindungan Data Pribadi |

---

## 10. Fase Pengembangan (Usulan)

| Fase | Isi | Tujuan |
|---|---|---|
| **Fase 1 — MVP (Pilot)** | Semua kebutuhan **M** | Dipakai di laundry sendiri 1–2 bulan; mengkalibrasi durasi siklus & pasca-cuci |
| **Fase 2 — Siap Jual di Shopee** | Kebutuhan **S**, alat penerbit & register lisensi, template email, panduan install & penggunaan (video singkat), materi listing Shopee (video demo sebagai pengganti mode demo) | Rilis komersial |
| **Fase 3 — Pengembangan** | Kebutuhan **C**, program mesin berbeda, bagikan nota digital, kemungkinan antrian pengering/setrika dan iOS | Nilai tambah dan versi upgrade berbayar |

---

## 11. Asumsi

1. Owner adalah satu-satunya pengguna dan memakai satu HP Android.
2. Owner menekan **Mulai/Selesai** di papan mesin secara konsisten; akurasi antrian bergantung pada kebiasaan ini.
3. Mesin pengering dan setrika tidak menjadi hambatan utama; waktunya cukup diwakili oleh durasi pasca-cuci.
4. Laundry memiliki atau mau membeli printer thermal Bluetooth.
5. Pembeli di Shopee punya email aktif dan mampu meng-install APK serta memasukkan kode aktivasi dengan bantuan panduan.
6. Tim BeresIn dapat membalas email aktivasi dalam batas waktu yang disepakati (OI-13).

---

## 12. Batasan

1. Data hanya ada di satu HP; tidak bisa dipantau dari perangkat lain.
2. Antrian hanya untuk mesin cuci.
3. Tidak ada komunikasi otomatis ke pelanggan.
4. Satu lisensi untuk satu perangkat dan satu outlet.

---

## 13. Risiko

| ID | Risiko | Dampak | Mitigasi |
|---|---|---|---|
| R1 | HP hilang/rusak sehingga data hilang | Tinggi | Backup otomatis + pengingat backup di luar HP (BR-BAK) |
| R2 | Estimasi tidak akurat karena owner lupa menekan Mulai/Selesai | Sedang | Pengingat mesin kosong (BR-BRD-07), durasi bisa dikalibrasi |
| R3 | Pengering/setrika ternyata jadi hambatan sehingga estimasi meleset | Sedang | Kalibrasi durasi pasca-cuci saat pilot; antrian pengering di Fase 3 |
| R4 | Pembajakan (APK dan kode lisensi disebar) | Rendah | Link APK boleh tersebar karena aplikasi tidak bisa dipakai tanpa kode aktivasi yang terikat ID Perangkat (BR-LIC-04) |
| R5 | Kebijakan Shopee untuk produk digital dan meminta email pembeli | Sedang | Cek ketentuan kategori produk digital sebelum listing (OI-08, OI-16) |
| R8 | APK dari Google Drive memunculkan peringatan keamanan (Play Protect / sumber tidak dikenal), pembeli ragu atau gagal install | Sedang | Panduan install bergambar/video; APK ditandatangani konsisten; nama & ikon jelas (OI-17) |
| R9 | **Tanpa mode demo**, pembeli kecewa setelah membeli sehingga muncul komplain/refund atau ulasan buruk | Sedang | Video demo, screenshot, dan daftar fitur yang jelas di listing; FAQ sebelum membeli |
| R10 | Aktivasi bergantung pada **balasan email manual**; pembeli menunggu sebelum bisa memakai aplikasi | Sedang | SLA balasan (BR-SAL-10), template email, alat penerbit yang cepat |
| R11 | **Bundling printer**: modal stok tertahan, printer rusak saat pengiriman, retur & klaim garansi | Sedang | Mulai dengan stok kecil, satu model printer teruji, kemasan aman, garansi mengikuti distributor (OI-18) |
| R12 | **Harga terjangkau + aktivasi manual**: beban dukungan per penjualan (balas email, bantu install, sambung printer) bisa menggerus margin | Sedang | Template email, FAQ & video panduan; pertimbangkan otomatisasi penerbitan kode bila volume naik |
| R13 | Pembeli tidak menulis email di catatan pesanan atau salah ketik | Rendah | Instruksi jelas di judul/deskripsi listing; konfirmasi via chat Shopee |
| R6 | Kompatibilitas printer Bluetooth berbagai merek | Sedang | Uji 3–5 merek terlaris, cantumkan daftar printer yang didukung di listing |
| R7 | Beban dukungan purna jual tanpa pendapatan berulang | Sedang | Panduan video, FAQ, dan template jawaban chat Shopee |

---

## 14. Keputusan & Open Issues

### 14.1 Keputusan yang Sudah Disepakati

| ID | Keputusan |
|---|---|
| D-01 | Aplikasi **full offline** dan **hanya dipakai owner** |
| D-02 | Model bisnis **lisensi beli putus**, dijual di **Shopee** |
| D-03 | Kuota mesin = **kapasitas per siklus (kg)** |
| D-04 | Cucian **tidak digabung** antar pelanggan dalam satu siklus |
| D-05 | Antrian **hanya untuk mesin cuci** |
| D-06 | Kelas prioritas lebih tinggi **boleh menyalip** antrian (Express menyalip Reguler) |
| D-07 | Nota dicetak lewat **printer thermal Bluetooth** |
| D-08 | **Kelas kecepatan dikonfigurasi owner** (nama, prioritas, biaya, janji minimum, boleh menyalip); bawaan Kilat > Express > Reguler (8.2.1) — *menutup OI-01* |
| D-09 | **Aturan siklus di jam tutup dikonfigurasi owner**; bawaan toleransi 30 menit (8.2.2) — *menutup OI-03* |
| D-10 | **Estimasi di nota = maks(estimasi antrian, janji minimum kelas)** (RB-07b); durasi pasca-cuci memakai nilai bawaan yang dikalibrasi saat pilot (8.2.4) — *menutup OI-04* |
| D-11 | Layanan satuan memakai **nilai bawaan** pemakaian mesin & bobot setara, bisa diubah owner (8.2.3) — *menutup OI-05* |
| D-12 | Janji minimum dihitung dalam **jam kalender, hari libur tidak dihitung**, lalu digeser ke jam buka berikutnya (RB-07a) — *menutup OI-11* |
| D-13 | Perubahan konfigurasi **tidak mengubah nota yang sudah tercetak**; hanya memperbarui penanda *Berisiko Terlambat* (RB-14) — *menutup OI-12* |
| D-14 | Lisensi & link aplikasi dikirim **lewat email** yang diberikan pembeli — *menutup OI-02* |
| D-15 | Aplikasi didistribusikan sebagai **file APK via link Google Drive** di email (tidak lewat Play Store) |
| D-16 | Kode aktivasi **terikat ID Perangkat**; pembeli membalas email dengan ID Perangkat untuk mendapatkan kode |
| D-17 | **Pindah HP selalu berbayar** |
| D-18 | **Tidak ada mode demo**: alur Beli → Aktivasi |
| D-19 | SLA balasan email aktivasi ≤ 2 jam di jam kerja, maksimal 1×24 jam (BR-SAL-10) — *menutup OI-13* |
| D-20 | Reset pabrik di HP yang sama gratis 1×, selanjutnya berbayar (BR-SAL-11) — *menutup OI-15* |
| D-21 | Versi baru (bug fix maupun update fitur) diumumkan via **email** ke semua pembeli + info versi & catatan perubahan di aplikasi (BR-SAL-07, BR-LIC-09) — *menutup OI-17* |
| D-22 | **Bug fix & fitur kecil gratis; fitur besar = versi mayor berbayar**, versi lama tetap bisa dipakai selamanya (BR-SAL-09, BR-LIC-08) — *menutup OI-10* |
| D-23 | Toko Shopee menjual **Lisensi saja** dan **Paket Lisensi + Printer Bluetooth** (7.17) — *menutup OI-08* |
| D-24 | Posisi harga lisensi v1: **terjangkau, ±Rp 100–250 rb** — *menutup sebagian OI-09* |
| D-25 | Jasa Pindah Lisensi **±25% harga lisensi** — *menutup OI-14* |
| D-26 | Email pembeli dikumpulkan lewat **catatan pesanan saat checkout**, cadangan via chat Shopee — *menutup OI-16* (kepatuhan aturan Shopee tetap dicek sebelum listing, R5) |
| D-27 | Laporan menampilkan **Omzet** dan **Uang Masuk**; laba rugi memakai Uang Masuk (BR-RPT-02/04, RB-15) — *menutup OI-06* |
| D-28 | Cucian tidak diambil ditandai **bertahap** (bawaan H+7 "Belum Diambil", H+30 "Perlu Tindak Lanjut"), batas dapat diatur; tindakan akhir mengikuti S&K di nota (BR-PCK-04..06) — *menutup OI-07* |

### 14.2 Open Issues

| ID | Pertanyaan | Usulan |
|---|---|---|
| OI-09 | **Harga final** dalam rentang Rp 100–250 rb, harga paket bundling, dan target penjualan tahun pertama? | Ditetapkan setelah cek harga pesaing & biaya Shopee; pertimbangkan harga promo peluncuran |
| OI-18 | Model printer apa yang dijadikan bundling, dari distributor mana, dan bagaimana garansinya? | Pilih 1 model 58 mm terlaris yang lolos uji kompatibilitas saat pilot |

---

## 15. Glosarium

| Istilah | Arti |
|---|---|
| Siklus | Satu kali putaran mesin cuci dari mulai sampai selesai |
| Kapasitas per siklus | Berat maksimal cucian dalam satu siklus (kg) |
| Kuota harian | Jumlah siklus maksimal semua mesin dalam satu hari operasional |
| Durasi pasca-cuci | Perkiraan waktu kering + setrika/lipat + kemas setelah cuci selesai |
| Janji minimum | Waktu tercepat yang boleh dijanjikan untuk sebuah kelas layanan (mis. Reguler 48 jam) |
| Kelas kecepatan | Tingkat layanan (mis. Reguler/Express/Kilat) yang menentukan harga, janji minimum, dan prioritas antrian; dikonfigurasi owner |
| Bobot setara | Konversi item satuan ke kg untuk perhitungan kapasitas mesin |
| Kiloan / Satuan | Layanan dengan harga per kg / per item |
| Reguler / Express / Kilat | Kelas kecepatan layanan; menentukan harga dan prioritas antrian |
| Piutang | Tagihan order yang belum dibayar |
| Lisensi beli putus | Hak pakai aplikasi yang dibayar sekali |

---

## 16. Riwayat Perubahan

| Versi | Tanggal | Perubahan |
|---|---|---|
| 0.1 | 6 Des 2026 | Draft awal: owner + karyawan, offline-first dengan sinkronisasi, lisensi beli putus |
| 0.2 | 6 Des 2026 | Pivot ke **owner-only & full offline**; hapus modul karyawan, sinkronisasi, cloud, kas & audit karyawan. Tambah **Master Mesin**, **Antrian Mesin Cuci**, **Papan Mesin**, aturan pemecahan siklus & estimasi, backup lokal. Kanal penjualan: Shopee |
| 0.3 | 6 Des 2026 | Kelas kecepatan & aturan jam tutup **dapat dikonfigurasi owner**; estimasi nota = maks(antrian, janji minimum); konfigurasi bawaan (kelas, jam tutup, bobot satuan, durasi pasca-cuci) di 8.2; contoh perhitungan diperbarui; OI-01/03/04/05 ditutup. Tambahan: janji minimum pakai jam kalender tanpa hari libur (RB-07a), perubahan konfigurasi hanya berlaku untuk order baru (RB-14); OI-11/12 ditutup |
| 0.4 | 6 Des 2026 | **Lisensi & aktivasi**: tanpa mode demo; APK via Google Drive di email; kode aktivasi terikat ID Perangkat lewat balas email; pindah HP berbayar. Tambah 7.16 proses penjualan & penerbitan lisensi; risiko R8–R10; OI-02 ditutup, tambah OI-13 s.d. OI-17 |
| 0.5 | 6 Des 2026 | Kebijakan update: bug fix & fitur kecil gratis, fitur besar = versi mayor berbayar (kode aktivasi per versi mayor, versi lama tetap jalan); update diumumkan via email + catatan perubahan di aplikasi; SLA aktivasi; reset pabrik gratis 1×. OI-10/13/15/17 ditutup |
| 0.6 | 6 Des 2026 | Tambah 7.17 **Produk & Harga di Shopee**: lisensi Rp 100–250 rb, paket bundling printer, jasa pindah HP ±25%; email via catatan pesanan; risiko R11–R13. OI-08/14/16 ditutup, OI-09 dipersempit, tambah OI-18 |
| 0.7 | 6 Des 2026 | Laporan memakai **Omzet** & **Uang Masuk** (RB-15); cucian tidak diambil ditandai bertahap H+7 / H+30 dan dapat diatur. OI-06/07 ditutup |
| 0.8 | 6 Des 2026 | RB-08 dikoreksi: kuota harian mengikuti aturan jam tutup (bawaan toleransi 30 menit → 45 siklus/hari pada contoh) — keputusan Q-03 SPEC-Antrian |
