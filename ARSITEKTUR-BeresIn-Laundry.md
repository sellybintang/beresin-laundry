# Arsitektur & Model Data
# BeresIn Laundry v1

| Item | Keterangan |
|---|---|
| Dokumen acuan | [PRD](PRD-BeresIn-Laundry.md) v0.3 · [SPEC-Antrian](SPEC-Antrian-BeresIn-Laundry.md) v0.2 · [BRD](BRD-BeresIn-Laundry.md) v0.8 |
| Paket WBS | 2.4 Arsitektur aplikasi · 2.5 Model data |
| Versi | 0.8 (disetujui di Milestone M1; diperbarui hasil Sprint 6) |
| Tanggal | 6 Desember 2026 |

Bagian A menjelaskan **bagaimana aplikasi dibangun**, bagian B menjelaskan **data apa yang disimpan**. Pilihan teknologi yang dicatat sebagai *kandidat* akan dikunci lewat uji coba singkat (spike) di sprint yang disebut.

---

# Bagian A — Arsitektur Aplikasi

## A1. Prinsip

| Prinsip | Artinya untuk BeresIn |
|---|---|
| **Offline total** | Tidak ada server. APK rilis **tanpa izin `INTERNET`**, sehingga aplikasi secara teknis tidak bisa mengirim data ke mana pun. Email & bagikan file memakai aplikasi lain lewat *intent* Android |
| **Logika inti bebas UI** | Mesin antrian, perhitungan harga, estimasi, dan validasi lisensi ditulis dalam Dart murni, tanpa Flutter, sehingga bisa diuji cepat dan pasti (SPEC-Antrian TC-23) |
| **Waktu bisa disuntik** | Semua logika menerima "jam" dari luar (`Clock`), sehingga tes bisa memakai tanggal tetap seperti *Senin, 11 Jan 2027 08.10* |
| **Data tidak pernah hilang diam-diam** | Transaksi database untuk setiap aksi, soft delete, riwayat perubahan, backup harian |
| **Ringan untuk HP kelas bawah** | Android 8.0+, RAM 2–3 GB; tanpa layanan latar belakang yang berjalan terus |

## A2. Stack Teknologi

| Kebutuhan | Pilihan | Status | Catatan |
|---|---|---|---|
| Framework | Flutter (Dart), Android | Dipilih | Keputusan owner |
| Minimum Android | 8.0 (API 26) | Dipilih | NFR-02 |
| State management & DI | Riverpod | Dipilih | Mudah diuji, dependensi bisa ditukar saat tes |
| Navigasi | go_router | Dipilih | Deep link dari notifikasi ke Papan Mesin |
| Database lokal | SQLite via **Drift** | Dipilih | Query bertipe, migrasi terkelola, stream untuk UI reaktif |
| Enkripsi database | **SQLite3MultipleCiphers** (biner bawaan `package:sqlite3`, `source: sqlite3mc`) | Dipilih — spike Sprint 1 (ADR-09) | NFR-05 |
| Penyimpanan kunci | Android Keystore (flutter_secure_storage) | Dipilih | Kunci database acak, tidak diturunkan dari PIN |
| Notifikasi terjadwal | flutter_local_notifications (alarm tepat + jadwal ulang setelah restart) | Dipilih — Sprint 4 (ADR-11) | US-611, TC-25 |
| Printer Bluetooth ESC/POS | Perintah ESC/POS disusun **Dart murni** (`lib/domain/nota/escpos.dart`) + koneksi Bluetooth klasik (SPP) lewat kanal native `id.beresin.laundry/printer` (ADR-12) | Dipilih — Sprint 5 | Diuji ke 3–5 merek printer (WBS 8.4) |
| Foto | Kamera + kompresi gambar | Kandidat — Fase 4 | Maks. 3 foto, ±200 KB (P-05) |
| Ekspor | Pembuat .xlsx dan PDF | Kandidat — Fase 4 | US-1006 |
| Bagikan & pilih file | share_plus (Sprint 5: bagikan gambar nota, P-26), image_picker (Sprint 5: logo nota), file_picker (Sprint 6) | Dipilih | Backup & ekspor; tanpa izin internet |
| Kriptografi lisensi | Tanda tangan digital Ed25519 (verifikasi di aplikasi) | Dipilih, detail di WBS 2.7 | Kunci rahasia hanya di aplikasi **BeresIn Penerbit** (HP owner) |
| Tes | flutter_test, integration_test, + script testing owner | Dipilih | Bentuk script owner perlu diketahui (A-01) |

## A3. Lapisan Aplikasi

```mermaid
flowchart TB
    subgraph UI["Presentasi (Flutter)"]
        S[Layar & widget] --> C[Controller / Notifier Riverpod]
    end
    subgraph DOM["Domain (Dart murni)"]
        U[Use case: BuatOrder, MulaiSiklus, CatatBayar, ...]
        E[Mesin Antrian & Estimasi]
        H[Kalkulator Harga]
        K[Kalender Operasional]
        L[Validator Lisensi]
    end
    subgraph DATA["Data"]
        R[Repository] --> D[(SQLite + SQLCipher via Drift)]
        F[File: foto, logo, backup]
    end
    subgraph PLAT["Layanan Platform"]
        N[Notifikasi terjadwal]
        P[Printer Bluetooth]
        X[Keystore, Share, File picker, Device ID]
    end
    C --> U
    U --> E & H & K & L
    U --> R
    U --> N & P & X
```

Aturan ketergantungan: **Presentasi → Domain → (antarmuka) Data/Platform**. Domain tidak mengimpor Flutter, Drift, atau plugin apa pun; implementasinya disuntik lewat Riverpod.

## A4. Struktur Folder

```
beresin_laundry/
├─ lib/
│  ├─ main.dart
│  ├─ app/                 # router, tema, provider global, Clock
│  ├─ core/                # util uang/berat/waktu, error, format Indonesia
│  ├─ domain/
│  │  ├─ antrian/          # mesin antrian & estimasi (SPEC-Antrian)
│  │  ├─ kalender/         # kalender operasional (SPEC 2.x)
│  │  ├─ harga/            # kalkulator harga (RB-01)
│  │  ├─ lisensi/          # validator kode aktivasi
│  │  └─ usecase/          # aksi bisnis per fitur
│  ├─ data/
│  │  ├─ db/               # skema Drift, DAO, migrasi
│  │  ├─ repository/
│  │  └─ file/             # foto, logo, backup
│  ├─ platform/            # notifikasi, printer, keystore, device id, share
│  └─ features/            # UI per epic: aktivasi, setup, order, mesin,
│                          #   pembayaran, laporan, pelanggan, pengeluaran,
│                          #   pengaturan, backup
├─ test/
│  ├─ domain/antrian/      # TC-01..TC-25 (wajib lulus)
│  ├─ domain/harga/
│  └─ data/migrasi/        # uji migrasi skema
├─ integration_test/       # alur utama end-to-end
└─ tool/
   └─ …

apps/penerbit/            # Aplikasi Android "BeresIn Penerbit" — pembuat lisensi,
                          #   hanya di HP owner, tidak pernah dijual (LISENSI 6)
packages/lisensi/         # Kode lisensi bersama: format, normalisasi, verifikasi
                          #   (dipakai BeresIn Laundry & BeresIn Penerbit)
```

## A5. Alur Kunci

### A5.1 Membuat Order

```mermaid
sequenceDiagram
    participant UI as Layar Order Baru
    participant UC as BuatOrder
    participant ENG as Mesin Antrian
    participant DB as Database
    participant PR as Printer
    UI->>UC: pratinjau(dataOrder)
    UC->>DB: baca antrian, mesin, kalender
    UC->>ENG: jadwalkan(salinan + order baru, sekarang)
    ENG-->>UI: no. antrian, siklus, estimasi, peringatan
    UI->>UC: simpan(dataOrder, pembayaran)
    UC->>DB: transaksi: nomor nota, order, item, pembayaran, riwayat
    UC->>ENG: jadwalkan(data terbaru)
    UC->>DB: simpan siklus Rencana & estimasi
    UC->>PR: cetak nota terima + label
    PR-->>UI: berhasil / gagal (order tetap tersimpan, tombol Cetak Ulang)
```

### A5.2 Penjadwalan Ulang & Notifikasi

- Setiap aksi pemicu (SPEC 5.1) memanggil `JadwalUlangAntrian` dalam **satu transaksi**: baca status → jalankan mesin antrian → tulis siklus `Rencana`, estimasi terkini, penanda Berisiko Terlambat.
- Saat **Mulai** siklus: jadwalkan 2 notifikasi — *siklus selesai* (mulai + durasi) dan *pengingat belum ditekan Selesai* (+10 menit). Keduanya dibatalkan saat **Selesai** ditekan.
- *Pengingat mesin kosong* (US-614) dijadwalkan ulang setiap kali antrian dihitung, pada `selesaiRencana + 10 menit` untuk mesin yang masih punya antrian.
- Aplikasi **tidak memakai layanan latar belakang**. Saat dibuka, aplikasi menghitung ulang dan menyinkronkan jadwal notifikasi dengan data.
- Risiko: beberapa merek HP mematikan alarm aplikasi. Saat setup, aplikasi memandu owner mengecualikan BeresIn dari penghemat baterai (lihat A-03).

### A5.3 Nomor Nota

Dalam transaksi yang sama dengan penyimpanan order: baca `penghitung_nota` untuk tanggal hari ini → +1 → simpan → bentuk `BRS-YYYYMMDD-NNNN` (P-02). Karena hanya ada satu perangkat dan satu transaksi, nomor dijamin unik dan berurutan.

### A5.4 Backup & Pulihkan

| Langkah | Rincian |
|---|---|
| Isi backup | Salinan database **tanpa kunci perangkat** (`VACUUM INTO` lalu `PRAGMA rekey = ''` — kunci database Keystore tidak bisa dibawa ke HP lain) + logo + manifest (versi aplikasi, versi skema, waktu, no. lisensi, nama laundry) (ADR-13) |
| Enkripsi | Satu file `.beresin`: header `BRSBAK` v1 + salt + nonce, isi dienkripsi AES-256-GCM dengan kunci PBKDF2-SHA256 (60.000 iterasi) dari **PIN aplikasi saat backup dibuat** (`lib/domain/backup/arsip_backup.dart`) |
| Kapan | Otomatis sekali sehari setelah PIN benar pertama hari itu (US-1201 KP1), atau manual dengan PIN |
| Lokasi | Folder aplikasi `backup/` **dan** `Documents/BeresIn` (P-29, tetap ada walau aplikasi di-uninstall) lewat kanal native `id.beresin.laundry/berkas` (`Berkas.kt`: MediaStore di Android 10+, file langsung + izin di Android 8–9); simpan 7 terakhir; **Bagikan** lewat menu bagikan Android; pengingat bila > 7 hari belum dibagikan |
| Pulihkan | Pilih file (pemilih dokumen Android) → PIN backup → tolak bila versi skema lebih baru → konfirmasi "Data di HP ini akan diganti" → file database baru dienkripsi kunci HP ini (`hexrekey`) dan **disiapkan** sebagai `beresin_laundry.pulihkan` → aplikasi mulai ulang dan menukar file sebelum database dibuka. Baris lisensi HP ini dipertahankan (lisensi HP lama tidak ikut). Bisa dari Lainnya › Backup atau dari layar Buat PIN di HP baru |

> Catatan: backup lama tetap memakai PIN lama. Layar pulihkan menjelaskan hal ini.

## A6. Keamanan

| Aspek | Penanganan |
|---|---|
| Database | Terenkripsi; kunci acak 256-bit tersimpan di Android Keystore |
| PIN | Disimpan sebagai hash + salt (bukan teks); 5× salah → jeda bertahap 30 dtk, 1, 5, 15, lalu 30 mnt; PIN terlalu mudah (111111, 123456, 654321) ditolak |
| Lupa PIN | Reset dengan No. Lisensi + Kode Aktivasi (P-07); data tetap utuh karena kunci database tidak bergantung pada PIN |
| Lisensi | Aplikasi hanya menyimpan **kunci publik**; kode = tanda tangan atas (No. Lisensi, ID Perangkat, versi mayor). Tanpa kunci rahasia, kode tidak bisa dipalsukan |
| ID Perangkat | Diturunkan dari ID Android aplikasi (tetap saat install ulang dengan kunci tanda tangan APK yang sama; berubah saat reset pabrik — sesuai kebijakan OI-15) |
| Privasi | Tanpa izin `INTERNET`, tanpa analitik/pelacak; no. HP pelanggan disamarkan di nota (P-08) |
| Kunci tanda tangan APK | Dipegang owner (WBS 7.7). Hilang = update tidak bisa dipasang dan ID Perangkat bisa berubah |

## A7. Izin Android

| Izin | Untuk | Kapan diminta |
|---|---|---|
| `POST_NOTIFICATIONS` (Android 13+) | Notifikasi mesin selesai | Saat aplikasi dibuka (sekali) dan di ringkasan wizard / Pengaturan › Notifikasi & baterai |
| `USE_EXACT_ALARM` (Android 13+, otomatis) / `SCHEDULE_EXACT_ALARM` (Android 12 ke bawah) | Notifikasi tepat menit (US-611 KP1, ±1 menit) | Otomatis |
| `RECEIVE_BOOT_COMPLETED` | Menjadwal ulang notifikasi setelah HP restart | Otomatis |
| `REQUEST_IGNORE_BATTERY_OPTIMIZATIONS` | Dialog "izinkan berjalan di latar belakang" agar notifikasi tidak ditahan penghemat baterai (P-22) | Saat owner menekan "Matikan penghemat baterai" |
| `BLUETOOTH_CONNECT` (Android 12+), `BLUETOOTH` / `BLUETOOTH_ADMIN` (Android 8–11). **Tanpa** `BLUETOOTH_SCAN` / lokasi: hanya printer yang sudah dipasangkan di Pengaturan Bluetooth HP | Printer (US-1101) | Saat membuka Lainnya › Printer |
| `WRITE_EXTERNAL_STORAGE` (hanya Android 8–9, `maxSdkVersion 28`) | Menyimpan backup ke Documents/BeresIn (P-29). Android 10+ memakai MediaStore tanpa izin | Saat backup pertama |
| Kamera | Foto cucian | Saat pertama memotret (Fase 4) |
| ~~`INTERNET`~~ | **Tidak dipakai** di APK rilis | — |

## A8. Build, Versi & Rilis

- Versi `MAYOR.MINOR.PATCH+build` (mis. `1.2.0+12`). **MAYOR** dipakai validator lisensi (BR-LIC-08).
- Dua mode build: `dev` (data contoh, log rinci, boleh `INTERNET` untuk debugging) dan `prod` (tanpa `INTERNET`, log minimal).
- APK `prod` ditandatangani dengan keystore owner; file kunci **tidak pernah masuk repositori**.
- Checklist rilis: semua tes lulus → script owner lulus → uji di HP fisik → naikkan versi → isi catatan perubahan → build → unggah ke Google Drive (owner).

## A9. Strategi Pengujian Teknis (ringkas, detail di WBS 2.8)

| Lapisan | Jenis tes | Target |
|---|---|---|
| Domain | Unit test | SPEC-Antrian TC-01..TC-25, RB-01, RB-15, validator lisensi: **100% kasus lulus** |
| Data | Tes DAO & migrasi | Setiap versi skema bisa dimigrasi dari versi sebelumnya |
| UI | Widget test | Alur Order Baru, Papan Mesin, Pengambilan |
| Ujung ke ujung | integration_test + script owner | Alur order → cuci → ambil → laporan, dalam mode pesawat |
| Kinerja | Data sintetis | 50.000 order, 10.000 pelanggan, 200 siklus aktif (NFR-03, NFR-06) |

## A10. Keputusan Arsitektur (ADR ringkas)

| ID | Keputusan | Alasan | Alternatif yang ditolak |
|---|---|---|---|
| ADR-01 | Drift + SQLite | Relasional, query laporan kompleks, migrasi teruji | Hive/Isar (kurang cocok untuk laporan & relasi) |
| ADR-02 | Riverpod | Ringan, mudah ditukar saat tes | Bloc (lebih banyak kode boilerplate) |
| ADR-03 | Mesin antrian Dart murni + `Clock` disuntik | Tes pasti & cepat | Logika di dalam widget/DAO |
| ADR-04 | Uang dalam **Rupiah bulat (int)**, berat dalam **gram (int)**, jumlah satuan dalam **mili-unit (int)** | Tidak ada galat pembulatan desimal | `double` |
| ADR-05 | Waktu disimpan sebagai **epoch milidetik UTC**, dihitung dengan zona waktu HP | Aman saat zona berubah; Indonesia tanpa DST | Teks tanggal lokal |
| ADR-06 | ID baris memakai **UUID** | Backup/pulihkan & kemungkinan sinkronisasi di v2 tanpa bentrok | Auto-increment |
| ADR-07 | Tanpa izin `INTERNET` di rilis | Jaminan offline & privasi, nilai jual | Izin internet "untuk jaga-jaga" |
| ADR-08 | Kunci database acak di Keystore, bukan dari PIN | Reset PIN tidak memusnahkan data | Kunci turunan PIN |
| ADR-09 | Enkripsi memakai **SQLite3MultipleCiphers** (spike Sprint 1, 7 Des 2026) | Biner resmi `package:sqlite3` (terverifikasi sha256), tanpa OpenSSL & tanpa kompilasi NDK; aplikasi menolak jalan bila library enkripsi tidak termuat, sehingga data tidak pernah tersimpan polos. Teruji: file tidak terbaca tanpa kunci, kunci salah ditolak | SQLCipher (butuh OpenSSL, APK lebih besar) |
| ADR-10 | **Backup otomatis Android dimatikan** (`allowBackup=false`, aturan ekstraksi data) | Kunci di Keystore tidak ikut dicadangkan, jadi salinan otomatis tidak bisa dibuka; backup resmi lewat fitur Backup & Pulihkan (A5.4) | Membiarkan backup otomatis Google |
| ADR-11 | **Notifikasi mesin = notifikasi lokal terjadwal** (`flutter_local_notifications`, AlarmManager tepat waktu) yang **diselaraskan** dengan papan mesin: daftar notifikasi yang seharusnya ada disusun Dart murni (`RencanaNotifikasi`, diuji TC-25), lalu dibandingkan dengan yang terjadwal di HP (yang kurang dijadwalkan, yang tidak perlu dibatalkan). Id notifikasi = hash stabil dari kunci (`selesai|<siklus>`) | Tetap muncul saat aplikasi ditutup, tanpa internet, dan setelah restart; tidak perlu layanan latar belakang yang boros baterai; penyelarasan membuat notifikasi tidak dobel | Foreground service / WorkManager berkala |
| ADR-12 | **Printer: ESC/POS Dart murni + kanal native SPP**, hanya printer yang sudah dipasangkan (paired). Isi nota disusun sebagai baris abstrak (`isi_nota.dart`) lalu dipakai bersama oleh pencetak ESC/POS dan tampilan gambar nota (bagikan, P-26); logo dicetak sebagai gambar 1 bit (`GS v 0`) | Isi nota diuji otomatis tanpa printer; satu sumber untuk cetak & gambar; tanpa izin lokasi/scan; tanpa library pihak ketiga yang mungkin membawa izin internet | Library printer pihak ketiga; cetak seluruh nota sebagai gambar (lambat di printer murah) |
| ADR-13 | **Backup = salinan database tanpa kunci perangkat dalam wadah terenkripsi PIN; pulihkan = tukar file saat mulai ulang.** Lisensi: paket Dart murni `packages/lisensi` (format, verifikasi Ed25519, berkas kunci rahasia) dipakai bersama aplikasi, tes, dan alat baris perintah laptop (P-27); aplikasi `prod` memeriksa sidik sertifikat APK saat berjalan (L-04) | Backup bisa dibuka di HP lain tanpa Keystore; tanpa perubahan skema; database tidak pernah ditimpa saat sedang terbuka; satu sumber kode lisensi untuk aplikasi & penerbit | Salin file database terenkripsi apa adanya (tidak bisa dibuka di HP lain); ekspor/impor per tabel ke JSON (lambat, rawan lupa kolom baru) |

---

# Bagian B — Model Data

## B1. Konvensi

| Hal | Aturan |
|---|---|
| Nama tabel & kolom | `snake_case` bahasa Indonesia |
| Kunci utama | `id TEXT` (UUID) |
| Waktu | `INTEGER` epoch ms UTC, akhiran `_pada` (mis. `dibuat_pada`) |
| Uang | `INTEGER` Rupiah, akhiran `_rp` |
| Berat | `INTEGER` gram, akhiran `_g` |
| Jumlah satuan | `INTEGER` mili-unit (1 pcs = 1000; 3,5 m² = 3500), akhiran `_milli` |
| Durasi | `INTEGER` menit, akhiran `_menit`; janji minimum `_jam` |
| Soft delete | `dibatalkan_pada` / `nonaktif` + alasan; tidak ada `DELETE` untuk data transaksi (RB-13) |
| Jejak | Setiap tabel punya `dibuat_pada`, `diubah_pada` |

## B2. Diagram Relasi

```mermaid
erDiagram
    PELANGGAN ||--o{ PESANAN : memiliki
    KELAS_KECEPATAN ||--o{ PESANAN : "kelas saat dibuat"
    PESANAN ||--|{ ITEM_PESANAN : berisi
    LAYANAN ||--o{ ITEM_PESANAN : "acuan"
    SATUAN_HITUNG ||--o{ LAYANAN : memakai
    LAYANAN ||--o{ LAYANAN_PASCA_CUCI : "durasi per kelas"
    KELAS_KECEPATAN ||--o{ LAYANAN_PASCA_CUCI : ""
    PESANAN ||--o{ SIKLUS : dijadwalkan
    MESIN ||--o{ SIKLUS : menjalankan
    PESANAN ||--o{ PEMBAYARAN : dibayar
    PESANAN ||--o{ TINDAK_LANJUT : "jika tak diambil"
    PESANAN ||--o{ RIWAYAT_PESANAN : mencatat
    PESANAN ||--o{ FOTO_PESANAN : "bukti kondisi"
    KATEGORI_PENGELUARAN ||--o{ PENGELUARAN : mengelompokkan
```

Tabel berdiri sendiri: `pengaturan`, `jam_operasional`, `hari_libur`, `penghitung_nota`, `lisensi`, `printer`, `log_backup`.

## B3. Tabel Master & Pengaturan

### `pengaturan` (1 baris)

| Kolom | Tipe | Keterangan |
|---|---|---|
| id | TEXT PK | selalu `'utama'` |
| nama_laundry | TEXT NOT NULL | |
| alamat, no_hp | TEXT | |
| logo_path | TEXT | file lokal |
| catatan_kaki_nota | TEXT | S&K |
| prefix_nota | TEXT | bawaan `BRS` |
| aturan_jam_tutup | TEXT | `harus_selesai` / `toleransi` / `bebas` |
| toleransi_menit | INTEGER | bawaan 30 |
| horizon_antrian_hari | INTEGER | bawaan 60, 7–180 |
| batas_belum_diambil_hari | INTEGER | bawaan 7 |
| batas_tindak_lanjut_hari | INTEGER | bawaan 30 |
| cetak_otomatis_pengambilan | INTEGER (bool) | bawaan 1 |
| pin_hash, pin_salt | TEXT | PBKDF2-HMAC-SHA256, format `pbkdf2-sha256$<iterasi>$<hash>` |
| pin_gagal | INTEGER | PIN salah berturut-turut (jeda bertahap A6) |
| pin_terkunci_sampai | INTEGER | epoch ms; PIN tidak bisa dicoba sebelum waktu ini |
| setup_selesai | INTEGER (bool) | |
| langkah_setup | INTEGER | langkah wizard terakhir (0–4), agar wizard lanjut setelah aplikasi ditutup |

### `jam_operasional`

| Kolom | Tipe | Keterangan |
|---|---|---|
| hari | INTEGER PK | 1 = Senin … 7 = Minggu |
| tutup | INTEGER (bool) | hari libur mingguan |
| buka_menit | INTEGER | menit sejak 00.00 (08.00 = 480) |
| tutup_menit | INTEGER | 20.00 = 1200 |

### `hari_libur`

| Kolom | Tipe | Keterangan |
|---|---|---|
| tanggal | TEXT PK | `YYYY-MM-DD` |
| keterangan | TEXT | mis. Idul Fitri |

### `kelas_kecepatan`

| Kolom | Tipe | Keterangan |
|---|---|---|
| id | TEXT PK | |
| nama | TEXT NOT NULL | Reguler, Express, Kilat |
| prioritas | INTEGER UNIQUE | 1 = tertinggi |
| jenis_biaya | TEXT | `persen` / `nominal` (skema v2: `per_kg` digabung ke `nominal` = Rp per satuan hitung, P-16) |
| nilai_biaya | INTEGER | Rp, atau persen ×100 (50% = 5000). Biaya **bawaan** kelas; bisa ditimpa per layanan di `layanan_biaya_kelas` |
| janji_minimum_jam | INTEGER | |
| boleh_menyalip | INTEGER (bool) | |
| warna | TEXT | untuk kartu antrian |
| nonaktif | INTEGER (bool) | |

### `satuan_hitung`

| Kolom | Tipe | Keterangan |
|---|---|---|
| id | TEXT PK | |
| nama | TEXT UNIQUE | pcs, pasang, m², m, set |
| nonaktif | INTEGER (bool) | |

### `layanan`

| Kolom | Tipe | Keterangan |
|---|---|---|
| id | TEXT PK | |
| nama | TEXT NOT NULL | |
| kategori | TEXT | Cuci Setrika, Cuci Kering Lipat, … |
| tipe | TEXT | `kiloan` / `satuan` |
| harga_rp | INTEGER | per kg atau per satuan |
| berat_minimal_g | INTEGER | kiloan |
| pembulatan_g | INTEGER | 100 / 500 / 1000 |
| satuan_hitung_id | TEXT FK | satuan |
| izinkan_desimal | INTEGER (bool) | satuan |
| pakai_mesin | INTEGER (bool) | |
| bobot_setara_g | INTEGER | per satuan, bila pakai mesin |
| nonaktif | INTEGER (bool) | |

### `layanan_pasca_cuci`

| Kolom | Tipe | Keterangan |
|---|---|---|
| layanan_id | TEXT FK | PK gabungan |
| kelas_id | TEXT FK | PK gabungan |
| durasi_menit | INTEGER | 8 jam = 480 |

### `layanan_biaya_kelas` (skema v2, P-16)

| Kolom | Tipe | Keterangan |
|---|---|---|
| layanan_id | TEXT FK | PK gabungan |
| kelas_id | TEXT FK | PK gabungan |
| jenis | TEXT | `persen` / `nominal` |
| nilai | INTEGER | persen ×100, atau Rp per kg/pcs/pasang/m² |

Baris hanya ada bila biaya layanan itu **berbeda** dari biaya bawaan kelas; tanpa baris → pakai `kelas_kecepatan.jenis_biaya/nilai_biaya`.

### `mesin`

| Kolom | Tipe | Keterangan |
|---|---|---|
| id | TEXT PK | |
| nama | TEXT NOT NULL | Mesin A |
| urutan | INTEGER UNIQUE | penentu seri (SPEC 5.2) |
| kapasitas_g | INTEGER | 8 kg = 8000 |
| durasi_siklus_menit | INTEGER | |
| status | TEXT | `aktif` / `rusak` / `perawatan` / `nonaktif` |

### `kategori_pengeluaran`

| Kolom | Tipe | Keterangan |
|---|---|---|
| id | TEXT PK | |
| nama | TEXT UNIQUE | |
| nonaktif | INTEGER (bool) | |

## B4. Tabel Transaksi

### `pelanggan`

| Kolom | Tipe | Keterangan |
|---|---|---|
| id | TEXT PK | |
| nama | TEXT NOT NULL | |
| no_hp | TEXT | dinormalisasi `08…`; boleh kosong (P-10) |
| alamat, catatan | TEXT | |
| nonaktif | INTEGER (bool) | |

Indeks: `no_hp`, `nama`.

### `pesanan`

| Kolom | Tipe | Keterangan |
|---|---|---|
| id | TEXT PK | |
| no_nota | TEXT UNIQUE | `BRS-20270111-0001` |
| pelanggan_id | TEXT FK | |
| nama_pelanggan_snapshot, no_hp_snapshot | TEXT | untuk nota & laporan bila data pelanggan berubah |
| kelas_id | TEXT FK | |
| kelas_nama_snapshot | TEXT | |
| prioritas_snapshot | INTEGER | SPEC 4.2, RB-14 |
| boleh_menyalip_snapshot | INTEGER (bool) | |
| janji_minimum_jam_snapshot | INTEGER | |
| pasca_cuci_menit_snapshot | INTEGER | durasi terlama di order |
| status | TEXT | `diterima` / `antri` / `dicuci` / `diproses` / `siap_diambil` / `selesai` / `dibatalkan` |
| berat_mesin_g | INTEGER | total berat yang masuk mesin |
| jumlah_potong | INTEGER | opsional |
| kondisi | TEXT | JSON daftar pilihan cepat |
| catatan_kondisi | TEXT | |
| subtotal_rp, biaya_kelas_rp, diskon_rp, total_rp | INTEGER | total = subtotal + biaya kelas − diskon (P-17) |
| diskon_jenis, diskon_nilai | TEXT, INTEGER | skema v2: masukan diskon (`nominal` Rp / `persen` ×100) agar bisa diubah ulang (US-505) |
| estimasi_nota_pada | INTEGER | tercetak, tidak berubah otomatis |
| estimasi_manual | INTEGER (bool) | P-06 |
| estimasi_terkini_pada | INTEGER | hasil hitung ulang |
| berisiko_terlambat | INTEGER (bool) | |
| urut_manual | INTEGER | SPEC 7.2 |
| kunci_mesin_id | TEXT FK | SPEC 7.2 |
| siap_diambil_pada, diambil_pada | INTEGER | |
| nama_pengambil | TEXT | |
| dibatalkan_pada, alasan_batal | | |
| dibuat_pada, diubah_pada | INTEGER | |

Indeks: `status`, `pelanggan_id`, `dibuat_pada`, `estimasi_nota_pada`.

### `item_pesanan`

| Kolom | Tipe | Keterangan |
|---|---|---|
| id | TEXT PK | |
| pesanan_id | TEXT FK | |
| layanan_id | TEXT FK | |
| nama_snapshot, tipe_snapshot, satuan_snapshot | TEXT | |
| berat_g | INTEGER | kiloan (setelah pembulatan & minimal) |
| berat_input_g | INTEGER | angka yang diketik owner |
| jumlah_milli | INTEGER | satuan |
| harga_rp_snapshot | INTEGER | RB-12 |
| pakai_mesin_snapshot | INTEGER (bool) | |
| bobot_setara_g_snapshot | INTEGER | |
| izinkan_desimal_snapshot | INTEGER (bool) | menentukan potongan dapat dibagi (SPEC 3) |
| subtotal_rp | INTEGER | |
| biaya_kelas_rp | INTEGER | skema v2: biaya kelas baris ini |
| biaya_jenis_snapshot, biaya_nilai_snapshot | TEXT, INTEGER | skema v2: biaya kelas yang berlaku saat order dibuat (RB-14) |
| berat_minimal_g_snapshot, pembulatan_g_snapshot | INTEGER | skema v2: aturan berat saat order dibuat, untuk hitung ulang saat diubah |
| urutan | INTEGER | skema v2: urutan baris di order/nota |

Saat order diubah (US-505), baris item dihapus lalu ditulis ulang; isi sebelum & sesudah disimpan sebagai JSON di `riwayat_pesanan` bersama alasan.

### `siklus`

| Kolom | Tipe | Keterangan |
|---|---|---|
| id | TEXT PK | |
| pesanan_id | TEXT FK | |
| mesin_id | TEXT FK | |
| status | TEXT | `rencana` / `berjalan` / `selesai` / `dibatalkan` |
| berat_g | INTEGER | |
| isi | TEXT | JSON potongan: `[{"layanan_id":"…","berat_g":5000,"utuh":true}]`. Memakai id layanan (bukan id baris item) agar unit yang sudah dicuci tetap dikenali walau baris order ditulis ulang saat diubah (US-505) |
| urutan_antrian | INTEGER | |
| mulai_rencana_pada, selesai_rencana_pada | INTEGER | |
| mulai_aktual_pada, selesai_aktual_pada | INTEGER | |
| posisi_darurat | INTEGER (bool) | SPEC 7.1 |
| id_notif_selesai, id_notif_pengingat | INTEGER | untuk membatalkan notifikasi |

Indeks: `(status, mesin_id)`, `pesanan_id`.

Siklus `rencana` adalah **hasil hitungan** mesin antrian (SPEC 10), bukan data transaksi: setiap hitung ulang menulis ulang baris `rencana` (id lama dipakai ulang per pasangan order–mesin agar tombol di layar tetap mengenai siklus yang sama) dan menghapus sisanya. Siklus `berjalan`, `selesai`, dan `dibatalkan` tidak pernah dihapus (RB-13). Siklus yang dibatalkan karena mesin Rusak/Perawatan memakai `diubah_pada` sebagai waktu pembatalan untuk posisi darurat.

### `pembayaran`

| Kolom | Tipe | Keterangan |
|---|---|---|
| id | TEXT PK | |
| pesanan_id | TEXT FK | |
| jenis | TEXT | `dp` / `lunas` / `pelunasan` / `tambahan` / `pengembalian` |
| metode | TEXT | `tunai` / `transfer` / `qris` / `ewallet` |
| nominal_rp | INTEGER | pengembalian bernilai positif, jenis menentukan arah |
| diterima_rp, kembalian_rp | INTEGER | tunai |
| dibayar_pada | INTEGER | dasar **Uang Masuk** (RB-15) |
| dibatalkan_pada, alasan_batal | | US-805 |

Indeks: `dibayar_pada`, `pesanan_id`.

### `pengeluaran`

| Kolom | Tipe | Keterangan |
|---|---|---|
| id | TEXT PK | |
| tanggal | TEXT | `YYYY-MM-DD` |
| kategori_id | TEXT FK | |
| nominal_rp | INTEGER | |
| catatan | TEXT | |
| dibatalkan_pada, alasan_batal | | |

### `tindak_lanjut`

| Kolom | Tipe | Keterangan |
|---|---|---|
| id | TEXT PK | |
| pesanan_id | TEXT FK | |
| tanggal_pada | INTEGER | |
| catatan | TEXT | |
| janji_ambil_tanggal | TEXT | opsional |

### `riwayat_pesanan`

| Kolom | Tipe | Keterangan |
|---|---|---|
| id | TEXT PK | |
| pesanan_id | TEXT FK | |
| terjadi_pada | INTEGER | |
| jenis | TEXT | `dibuat`, `diubah`, `status`, `siklus_mulai`, `siklus_selesai`, `bayar`, `bayar_batal`, `cetak_ulang`, `dibatalkan`, … |
| sebelum, sesudah | TEXT | JSON ringkas |
| alasan | TEXT | |

Hanya bisa ditambah, tidak bisa diubah/dihapus (BR-AUD semangat audit).

### `foto_pesanan` (Fase 4)

| Kolom | Tipe | Keterangan |
|---|---|---|
| id | TEXT PK | |
| pesanan_id | TEXT FK | maks. 3 per pesanan |
| path | TEXT | file lokal terkompresi |

## B5. Tabel Sistem

| Tabel | Kolom utama | Keterangan |
|---|---|---|
| `penghitung_nota` | tanggal (PK), terakhir | P-02, A5.3 |
| `lisensi` (1 baris) | no_lisensi, email, id_perangkat, kode_aktivasi, versi_mayor, diaktifkan_pada | BR-LIC |
| `printer` (1 baris) | nama, alamat_mac, lebar_mm | US-1101 |
| `log_backup` | id, dibuat_pada, path, ukuran, dibagikan_pada | US-1202 pengingat |

## B6. Contoh Perhitungan Laporan (acuan query)

| Angka | Sumber |
|---|---|
| **Omzet** periode | Σ `pesanan.total_rp` dengan `dibuat_pada` di periode dan `dibatalkan_pada IS NULL` |
| **Uang Masuk** periode | Σ `pembayaran.nominal_rp` (jenis selain `pengembalian`) − Σ jenis `pengembalian`, dengan `dibayar_pada` di periode dan `dibatalkan_pada IS NULL` |
| **Pengeluaran** | Σ `pengeluaran.nominal_rp` di periode, tidak dibatalkan |
| **Laba** | Uang Masuk − Pengeluaran |
| **Piutang** | Untuk setiap pesanan tidak dibatalkan: `total_rp` − pembayaran bersih > 0 |
| **Kapasitas terpakai** | Jumlah `siklus` (rencana, berjalan, selesai) yang mulai pada hari itu |
| **Ketepatan waktu** | % pesanan dengan `siap_diambil_pada ≤ estimasi_nota_pada` |

## B7. Data Bawaan (Seed)

Diisi saat setup awal: 3 kelas kecepatan (BRD 8.2.1), satuan hitung (pcs, pasang, m², m, set), layanan contoh kiloan & satuan (8.2.3) dengan durasi pasca-cuci (8.2.4), 10 kategori pengeluaran (US-305), jam operasional 08.00–20.00 setiap hari.

## B8. Migrasi

- Versi skema dimulai dari 1; setiap perubahan menaikkan versi dengan langkah migrasi tertulis.
- **v1 → v2 (Sprint 2):** buat tabel `layanan_biaya_kelas`; tambah kolom `pesanan.diskon_jenis/diskon_nilai` dan kolom snapshot biaya/berat + `urutan` di `item_pesanan`; ubah `jenis_biaya = 'per_kg'` menjadi `'nominal'`; isi durasi pasca-cuci layanan satuan bawaan sesuai P-13 (tanpa menimpa yang sudah ada). Diuji di `test/data/sprint2_repository_test.dart`.
- Setiap migrasi diuji: database versi N-1 berisi data contoh → dimigrasi → dicek (WBS 8.x).
- Backup menyimpan versi skema; pulihkan dari versi lebih lama → dimigrasi, dari versi lebih baru → ditolak dengan pesan *"Perbarui aplikasi terlebih dahulu"*.

---

## C. Keputusan & Pertanyaan Terbuka

### C1. Keputusan (disetujui owner 6 Des 2026)

| ID | Keputusan |
|---|---|
| A-02 | APK rilis **tanpa izin `INTERNET`** (ADR-07). Dicantumkan sebagai nilai jual di listing: *"Data 100% tersimpan di HP Anda"* |
| A-03 | Setup awal memandu owner **mengecualikan BeresIn dari penghemat baterai** agar notifikasi mesin tepat waktu (A5.2) |
| A-04 | Backup memakai **PIN yang berlaku saat backup dibuat**; layar pulihkan menjelaskannya (A5.4) |

### C2. Pertanyaan Terbuka

| ID | Pertanyaan | Usulan |
|---|---|---|
| A-01 | Script testing owner memakai alat apa, dan bagaimana cara menjalankannya? | **Ditunda** (keputusan owner 6 Des 2026): script owner dipakai **setelah development selesai**, di Fase 2 QA. Selama development: unit, widget, dan integration test (A9). Setiap tombol & kolom tetap diberi ID elemen (key) stabil agar script owner mudah dipasang nanti |

---

## D. Riwayat Perubahan

| Versi | Tanggal | Perubahan |
|---|---|---|
| 0.1 | 6 Des 2026 | Draft awal: prinsip, stack, lapisan, struktur folder, alur kunci, keamanan, izin, build & rilis, 8 ADR; model data 22 tabel dengan konvensi, relasi, indeks, query laporan, seed, migrasi; 4 pertanyaan terbuka |
| 0.2 | 6 Des 2026 | A-02, A-03, A-04 disetujui owner; A-01 (alat script testing) masih terbuka |
| 0.3 | 7 Des 2026 | Sprint 1: ADR-09 enkripsi SQLite3MultipleCiphers (hasil spike), ADR-10 backup otomatis Android dimatikan; tabel `pengaturan` + `pin_gagal`, `pin_terkunci_sampai`, `langkah_setup`; rincian jeda PIN. Aplikasi berada di folder `beresin_laundry/` pada repositori |
| 0.4 | 8 Des 2026 | Sprint 2: skema v2 (23 tabel) — tabel `layanan_biaya_kelas` (P-16), kolom diskon di `pesanan`, kolom snapshot biaya/berat + urutan di `item_pesanan`, `per_kg` digabung ke `nominal`; langkah migrasi v1→v2 (B8); ubah order menulis ulang item + jejak di riwayat |
| 0.5 | 9 Des 2026 | Sprint 3: mesin antrian Dart murni di `lib/domain/antrian/` (`PenjadwalAntrian`) + `AntrianRepository` (hitung ulang dalam satu transaksi, setiap kejadian pemicu & tiap 5 menit). Format `siklus.isi` memakai `layanan_id`; aturan penulisan ulang siklus `rencana`. Tanpa perubahan skema (tetap v2) |
| 0.6 | 9 Des 2026 | Sprint 4: ADR-11 notifikasi lokal terjadwal yang diselaraskan dengan papan mesin; izin Android A7 diperbarui (alarm tepat, pengecualian baterai); kanal `id.beresin.laundry/perangkat` di `MainActivity` untuk panduan baterai; riwayat order tetap append-only (urungkan Siap Diambil dicatat sebagai baris baru, perubahan status order tercatat). compileSdk 37 (syarat plugin notifikasi; minSdk 26 & targetSdk tetap). Tanpa perubahan skema (tetap v2) |
| 0.7 | 9 Des 2026 | Sprint 5: ADR-12 printer ESC/POS Dart murni + kanal native SPP (`PrinterBluetooth.kt`); A2 stack printer, share_plus & image_picker dipilih; A7 izin Bluetooth tanpa scan/lokasi; pembayaran tidak pernah dihapus (batal = `dibatalkan_pada` + alasan), pengembalian dana = baris `pengembalian`; no. antrian di nota terima diambil dari riwayat `dibuat`; S&K `catatan_kaki_nota` null = teks bawaan (P-25). Build: `kotlin.incremental=false` dan lint rilis Android dimatikan (plugin image_picker membuat lint mogok di JDK 17). Tanpa perubahan skema (tetap v2) |
| 0.8 | 9 Des 2026 | Sprint 6: ADR-13 format backup & pulihkan (tukar file saat mulai ulang) dan paket `packages/lisensi`; A5.4 diperbarui; A7 izin `WRITE_EXTERNAL_STORAGE` hanya Android 8–9 (P-29); kanal native `id.beresin.laundry/berkas` (Documents/BeresIn, pemilih file) dan tambahan kanal perangkat (ID Android, versi aplikasi, sidik sertifikat untuk L-04, kirim email, mulai ulang). Tanpa perubahan skema (tetap v2) |
