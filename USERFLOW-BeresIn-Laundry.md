# User Flow
# BeresIn Laundry v1

| Item | Keterangan |
|---|---|
| Dokumen acuan | [PRD](PRD-BeresIn-Laundry.md) v0.3 · [SPEC-Antrian](SPEC-Antrian-BeresIn-Laundry.md) v0.2 · [ARSITEKTUR](ARSITEKTUR-BeresIn-Laundry.md) v0.2 |
| Paket WBS | 2.2 Alur layar (user flow) |
| Versi | 0.2 (UF-01..UF-04 disetujui; draft final untuk Milestone M1, 18 Des 2026) |
| Tanggal | 6 Desember 2026 |

Dokumen ini menggambarkan **langkah owner di layar** untuk setiap tugas, termasuk percabangan dan kondisi gagal. Kode layar (SCR-xx) dan story (US-xxx) mengacu ke PRD. Dokumen ini menjadi dasar wireframe (WBS 2.3).

---

## 1. Peta Navigasi

```mermaid
flowchart TB
    START([Buka aplikasi]) --> AKT{Sudah aktif?}
    AKT -->|Tidak| F01[F01 Aktivasi & Setup]
    AKT -->|Ya| PIN[SCR-02 Masuk PIN]
    F01 --> HOME
    PIN --> HOME

    subgraph NAV[Navigasi bawah]
        HOME[Beranda SCR-04]
        MESIN[Mesin SCR-12]
        ORDER[Order SCR-11]
        LAP[Laporan SCR-19]
        LAIN[Lainnya]
    end

    HOME -->|+ Order Baru| F02[F02 Order Baru]
    HOME -->|kartu dashboard| ORDER
    MESIN --> F03[F03 Jalankan Siklus]
    MESIN --> F04[F04 Mesin Rusak]
    MESIN --> ANT[SCR-13 Antrian / SCR-14 Kapasitas]
    ORDER --> DET[SCR-10 Detail Order]
    DET --> F05[F05 Siap Diambil]
    DET --> F06[F06 Pengambilan]
    DET --> F07[F07 Bayar / Koreksi]
    DET --> F08[F08 Ubah / Batal]
    ORDER --> F09[F09 Belum Diambil]
    LAP --> F11[F11 Laporan]
    LAIN --> F10[F10 Pengeluaran]
    LAIN --> F12[F12 Backup & Pulihkan]
    LAIN --> F13[F13 Printer]
    LAIN --> SET[Pengaturan & Master Data]
    NOTIF([Notifikasi mesin]) -->|ketuk| MESIN
```

**Prinsip navigasi**
- Tombol **+ Order Baru** selalu ada di Beranda (tombol besar) dan bisa dicapai dalam 1 ketukan dari tab mana pun (tombol melayang).
- Setiap alur bisa dibatalkan dengan tombol kembali. Bila ada isian yang belum disimpan, muncul konfirmasi *"Buang perubahan?"*.
- Setelah aksi berhasil, aplikasi menampilkan pesan singkat (snackbar) dan kembali ke layar asal.

---

## 2. Daftar Alur

| Kode | Alur | Story utama | Sprint |
|---|---|---|---|
| F01 | Pertama kali: aktivasi → PIN → setup awal | US-101..102, 201..202 | 1, 6 |
| F02 | Order baru (inti) | US-401..402, 501..502, 504, 607, 801, 1102..1103 | 2–5 |
| F03 | Menjalankan siklus di papan mesin | US-609, 611 | 4 |
| F04 | Mesin rusak / perawatan | US-304, 610 | 4 |
| F05 | Proses setelah cuci → Siap Diambil | US-701..702 | 4 |
| F06 | Pengambilan & pelunasan | US-803..804, 1104 | 5 |
| F07 | Pembayaran tambahan & koreksi | US-802, 805 | 5 |
| F08 | Ubah atau batalkan order | US-505..506 | 2 |
| F09 | Cucian belum diambil & tindak lanjut | US-704 | 5 |
| F10 | Catat pengeluaran | US-901 | 6 |
| F11 | Melihat laporan | US-1001..1006 | 6 |
| F12 | Backup, bagikan, pulihkan (termasuk pindah HP) | US-1201..1203 | 6 |
| F13 | Sambungkan printer & cetak ulang | US-1101, 1105 | 5 |
| F14 | Lupa PIN | US-201, P-07 | 6 |
| F15 | Mengubah pengaturan antrian & master data | US-203..206, 301..305 | 1–3 |

---

## 3. Alur Rinci

### F01 — Pertama Kali Membuka Aplikasi

```mermaid
flowchart TD
    A([Install APK & buka]) --> B[SCR-01 Aktivasi<br/>tampil ID Perangkat]
    B --> C{Sudah punya<br/>Kode Aktivasi?}
    C -->|Belum| D[Ketuk Kirim via Email<br/>→ aplikasi email terbuka berisi ID]
    D --> E[Tunggu balasan email BeresIn]
    E --> F
    C -->|Sudah| F[Isi No. Lisensi + Kode Aktivasi<br/>tempel dari email]
    F --> G{Valid untuk HP ini?}
    G -->|Bukan untuk HP ini| G1[Pesan: kode bukan untuk HP ini]
    G -->|Salah ketik| G2[Pesan: kode tidak valid<br/>5× gagal → jeda 1 menit]
    G1 --> F
    G2 --> F
    G -->|Valid| H[SCR-02 Buat PIN 6 digit ×2]
    H --> I[Izin notifikasi & alarm tepat waktu]
    I --> J[Panduan: kecualikan dari penghemat baterai<br/>A-03 — boleh dilewati]
    J --> K[SCR-03 Wizard 1/4 Profil usaha<br/>nama laundry wajib]
    K --> L[2/4 Jam operasional<br/>bawaan 08.00–20.00]
    L --> M[3/4 Mesin cuci<br/>minimal 1 mesin]
    M --> N[4/4 Layanan & harga<br/>pakai nilai bawaan atau ubah]
    N --> O[Ringkasan + Coba sambungkan printer?]
    O -->|Nanti| P([Beranda])
    O -->|Ya| Q[F13 Printer] --> P
```

| Kondisi | Perilaku |
|---|---|
| Aplikasi ditutup di tengah wizard | Saat dibuka lagi, wizard lanjut dari langkah terakhir |
| Izin notifikasi ditolak | Lanjut; di Beranda muncul banner *"Notifikasi mesin mati — aktifkan"* |
| Pulihkan dari backup (HP baru) | Di langkah 1/4 ada tautan **Pulihkan dari backup** → F12 |

---

### F02 — Order Baru (alur inti, target ≤ 60 detik)

```mermaid
flowchart TD
    A([+ Order Baru]) --> B[SCR-05 Pilih pelanggan<br/>ketik nama / no. HP]
    B --> B1{Ditemukan?}
    B1 -->|Ya| C
    B1 -->|Tidak| B2[+ Pelanggan baru<br/>nama wajib, no. HP opsional]
    B2 --> B3{No. HP sudah ada?}
    B3 -->|Ya| B4[Tawarkan pakai pelanggan lama] --> C
    B3 -->|Tidak| C
    C[SCR-06 Pilih kelas: Reguler / Express / Kilat<br/>lalu tambah layanan] --> D[Isi berat kg 1 desimal<br/>atau jumlah satuan]
    D --> D1{Item satuan > kapasitas<br/>mesin terbesar?}
    D1 -->|Ya| D2[Pesan kapasitas, item tidak bisa ditambahkan] --> D
    D1 -->|Tidak| D3{Tambah layanan lain?}
    D3 -->|Ya| C
    D3 -->|Tidak| E[SCR-07 Kondisi & jumlah potong<br/>pilihan cepat + catatan — boleh dilewati]
    E --> F[SCR-08 Pratinjau<br/>total, siklus, no. antrian, estimasi selesai]
    F --> F1{Antrian penuh /<br/>estimasi mundur?}
    F1 -->|Ya| F2[Peringatan + pilihan:<br/>Lanjut · Ganti kelas · Batal]
    F2 -->|Ganti kelas| C
    F2 -->|Batal| Z([Kembali ke Beranda])
    F2 -->|Lanjut| G
    F1 -->|Tidak| G[SCR-09 Pembayaran<br/>Lunas · DP · Bayar saat ambil]
    G --> G1{Tunai?}
    G1 -->|Ya| G2[Isi uang diterima → kembalian]
    G1 -->|Tidak| H
    G2 --> H[Simpan]
    H --> I[Cetak nota terima]
    I --> J[Isi jumlah kantong → cetak label]
    J --> K([Selesai: kembali ke Beranda<br/>snackbar: Order BRS-… tersimpan])
```

| Kondisi | Perilaku |
|---|---|
| Diskon | Di SCR-08: ketuk **Diskon** → nominal atau persen |
| Ubah estimasi manual (P-06) | Di SCR-08: ketuk estimasi → pilih tanggal/jam; hanya boleh lebih lambat |
| Tidak ada mesin aktif | SCR-08 menampilkan *"Tidak ada mesin aktif"*, estimasi = janji minimum; tetap bisa disimpan |
| Antrian melebihi horizon | Peringatan *"Antrian melebihi {N} hari"*; tetap bisa disimpan |
| Printer tidak tersambung | Order tetap tersimpan; pesan *"Printer tidak tersambung"* + tombol **Coba lagi** / **Nanti** (cetak ulang dari detail order) |
| Order tanpa mesin (mis. Setrika Saja) | SCR-08 menampilkan *"Tidak masuk antrian mesin"*; status langsung *Diproses* |
| Ingin langsung bayar penuh dengan cepat | Tombol **Lunas Tunai Pas** di SCR-09 (1 ketukan) |

**Jumlah ketukan minimum** (pelanggan lama, 1 layanan kiloan, lunas tunai pas): cari pelanggan (1) → pilih (1) → kelas sudah bawaan Reguler → layanan (1) → berat (ketik) → Lanjut (1) → lewati kondisi (1) → Lanjut (1) → Lunas Tunai Pas (1) → Simpan & Cetak (1) → jumlah kantong OK (1) = **±9 ketukan + mengetik berat**.

---

### F03 — Menjalankan Siklus di Papan Mesin

```mermaid
flowchart TD
    A([Tab Mesin / ketuk notifikasi]) --> B[SCR-12 Kartu per mesin]
    B --> C{Status kartu}
    C -->|Kosong + ada antrian| D[Tampil siklus berikutnya:<br/>no. nota, nama, berat, kelas]
    D --> D1{Mau siklus lain?}
    D1 -->|Ya| D2[Pilih dari daftar antrian mesin ini] --> E
    D1 -->|Tidak| E[Ketuk MULAI]
    E --> F[Kartu: Berjalan, hitung mundur<br/>notifikasi dijadwalkan]
    F --> G([Notifikasi: Mesin A selesai — Ibu Sari])
    G --> H[Kartu: Selesai — keluarkan cucian]
    H --> I[Ketuk SELESAI]
    I --> J{Semua siklus order selesai?}
    J -->|Ya| K[Status order → Diproses<br/>snackbar]
    J -->|Belum| L[Order tetap Dicuci]
    K --> B
    L --> B
    F -->|+10 mnt setelah waktu selesai<br/>belum ditekan Selesai| M([Notifikasi pengingat]) --> H
    C -->|Kosong, tanpa antrian| N[Kartu abu-abu: Kosong]
```

| Kondisi | Perilaku |
|---|---|
| Owner terlambat menekan Mulai | Antrian dihitung ulang; order yang estimasinya lewat nota diberi tanda merah *Berisiko Terlambat* |
| Mesin kosong > 10 menit padahal ada antrian | Notifikasi pengingat (US-614) |
| Salah tekan Mulai | Di kartu Berjalan ada menu **⋮ → Batalkan siklus** (konfirmasi); siklus kembali ke antrian |

---

### F04 — Mesin Rusak / Perawatan

```mermaid
flowchart TD
    A([Kartu mesin → ⋮ Ubah status]) --> B{Pilih status}
    B -->|Rusak / Perawatan| C{Ada siklus berjalan?}
    C -->|Ya| D[Konfirmasi: siklus dibatalkan<br/>dan kembali ke antrian paling depan]
    C -->|Tidak| E
    D --> E[Antrian dihitung ulang ke mesin lain]
    E --> F[Ringkasan: X order berisiko terlambat<br/>→ lihat daftar]
    B -->|Aktif kembali| G[Antrian dihitung ulang] --> H([Papan Mesin])
    F --> H
```

---

### F05 — Proses Setelah Cuci → Siap Diambil

```mermaid
flowchart LR
    A([Tab Order → Diproses]) --> B[Daftar, diurutkan dari estimasi terdekat<br/>tanda merah bila berisiko/terlambat]
    B --> C[Ketuk Siap Diambil pada baris]
    C --> D[Snackbar: Siap Diambil · BATALKAN 5 dtk]
    D --> E([Pindah ke tab Siap Diambil])
```

---

### F06 — Pengambilan & Pelunasan

```mermaid
flowchart TD
    A([Tab Order → cari no. nota / nama / no. HP]) --> B[SCR-10 Detail order]
    B --> C{Status}
    C -->|Siap Diambil| D[Ketuk AMBIL]
    C -->|Belum siap| C1[Peringatan: cucian belum siap<br/>tetap serahkan?]
    C1 -->|Tidak| Z([Batal])
    C1 -->|Ya| C2[Siklus yang belum jalan dihapus dari antrian] --> D
    D --> E{Ada sisa tagihan?}
    E -->|Ya| F[SCR-15 Pelunasan: metode, uang diterima, kembalian]
    E -->|Tidak| G
    F --> G[Diambil oleh: pelanggan sendiri / nama lain]
    G --> H[Status → Selesai]
    H --> I{Cetak otomatis aktif?}
    I -->|Ya| J[Cetak nota pengambilan LUNAS]
    I -->|Tidak| K
    J --> K([Snackbar + kembali])
```

---

### F07 — Pembayaran Tambahan & Koreksi

```mermaid
flowchart TD
    A([SCR-10 Detail order → bagian Pembayaran]) --> B{Aksi}
    B -->|+ Tambah pembayaran| C[Nominal, metode → Simpan] --> D[Piutang diperbarui]
    B -->|Ketuk pembayaran → Batalkan| E[Isi alasan → konfirmasi]
    E --> F[Pembayaran bertanda DIBATALKAN<br/>tetap terlihat, laporan menyesuaikan]
    D --> G([Kembali ke detail])
    F --> G
```

---

### F08 — Ubah atau Batalkan Order

```mermaid
flowchart TD
    A([SCR-10 → ⋮]) --> B{Pilih}
    B -->|Ubah order| C{Status Selesai?}
    C -->|Ya| C1[Tidak bisa diubah] --> Z([Kembali])
    C -->|Tidak| D[Ubah layanan / berat / diskon]
    D --> E[Isi alasan wajib] --> F[Hitung ulang total, piutang, antrian]
    F --> F1{Estimasi baru > estimasi nota?}
    F1 -->|Ya| F2[Info: order ditandai Berisiko Terlambat<br/>nota tidak berubah]
    F1 -->|Tidak| G
    F2 --> G[Tawarkan cetak ulang nota]
    B -->|Batalkan order| H{Ada siklus berjalan?}
    H -->|Ya| H1[Selesaikan/batalkan siklus dulu di Papan Mesin] --> Z
    H -->|Tidak| I[Isi alasan]
    I --> J{Sudah ada pembayaran?}
    J -->|Ya| K[Catat pengembalian: nominal & metode<br/>atau tandai tidak dikembalikan + alasan]
    J -->|Tidak| L
    K --> L[Status → Dibatalkan, siklus Rencana dihapus]
    L --> Z
    G --> Z
```

---

### F09 — Cucian Belum Diambil & Tindak Lanjut

```mermaid
flowchart TD
    A([Beranda: kartu Belum diambil<br/>atau Tab Order → Belum Diambil]) --> B[SCR-16 Dua bagian:<br/>Perlu Tindak Lanjut ≥ H+30 · Belum Diambil ≥ H+7]
    B --> C[Pilih order: no. HP, sisa tagihan, umur]
    C --> D{Aksi}
    D -->|Telepon| E[Membuka aplikasi telepon]
    D -->|Catat tindak lanjut| F[Tanggal, catatan, janji ambil opsional]
    D -->|Pelanggan datang| G[F06 Pengambilan]
    E --> F
    F --> H([Kembali ke daftar])
```

---

### F10 — Catat Pengeluaran

```mermaid
flowchart LR
    A([Lainnya → Pengeluaran → +]) --> B[Tanggal hari ini, kategori, nominal, catatan]
    B --> C[Simpan] --> D([Daftar pengeluaran bulan ini + total])
```

---

### F11 — Melihat Laporan

```mermaid
flowchart TD
    A([Tab Laporan]) --> B[Pilih periode:<br/>Hari ini · 7 hari · Bulan ini · Rentang]
    B --> C[Ringkasan: Omzet · Uang Masuk · Pengeluaran · Laba · Piutang]
    C --> D{Ketuk rincian}
    D --> E[Uang masuk per metode]
    D --> F[Pengeluaran per kategori]
    D --> G[Daftar piutang → detail order]
    D --> H[Utilisasi mesin · Ketepatan waktu · Terlaris<br/>Fase 4]
    C --> I[Ekspor Excel/PDF → menu bagikan<br/>Fase 4]
```

---

### F12 — Backup, Bagikan, Pulihkan

```mermaid
flowchart TD
    A([Lainnya → Backup]) --> B[Daftar 7 backup terakhir<br/>+ status terakhir dibagikan]
    B --> C{Aksi}
    C -->|Backup sekarang| D[Buat backup] --> B
    C -->|Bagikan| E[Menu bagikan Android<br/>Google Drive / WhatsApp / lainnya] --> E1[Tandai sudah dibagikan] --> B
    C -->|Pulihkan| F[Pilih file backup]
    F --> G[Masukkan PIN saat backup dibuat]
    G --> G1{PIN benar?}
    G1 -->|Tidak| G
    G1 -->|Ya| H{Versi data}
    H -->|Lebih baru dari aplikasi| H1[Pesan: perbarui aplikasi dulu] --> B
    H -->|Sama / lebih lama| I[Konfirmasi: data di HP ini akan diganti]
    I --> J[Pulihkan + hitung ulang antrian & notifikasi]
    J --> K([Beranda])
```

**Pindah HP** = F01 di HP baru (aktivasi dengan kode baru, berbayar) → di wizard langkah 1/4 pilih **Pulihkan dari backup** → F12.

---

### F13 — Sambungkan Printer & Cetak Ulang

```mermaid
flowchart TD
    A([Lainnya → Printer]) --> B{Bluetooth aktif & izin diberikan?}
    B -->|Tidak| B1[Minta izin / ajak nyalakan Bluetooth] --> B
    B -->|Ya| C[Daftar printer yang sudah dipasangkan di HP]
    C --> C1{Printer ada di daftar?}
    C1 -->|Tidak| C2[Panduan: pasangkan printer di Pengaturan Bluetooth HP] --> C
    C1 -->|Ya| D[Pilih printer + lebar kertas 58/80 mm]
    D --> E[Tes Cetak]
    E --> F{Hasil bagus?}
    F -->|Ya| G([Simpan, tersambung otomatis berikutnya])
    F -->|Tidak| H[Panduan singkat: cek kertas, baterai, jarak] --> E
```

**Cetak ulang:** SCR-10 → ⋮ → **Cetak ulang** → pilih *Nota terima* / *Label* / *Nota pengambilan* → tercetak dengan tanda *CETAK ULANG* dan tercatat di riwayat.

---

### F14 — Lupa PIN

```mermaid
flowchart LR
    A([SCR-02 → Lupa PIN?]) --> B[Masukkan No. Lisensi + Kode Aktivasi<br/>dari email]
    B --> C{Cocok dengan lisensi HP ini?}
    C -->|Tidak| B
    C -->|Ya| D[Buat PIN baru ×2] --> E([Beranda, data utuh])
```

---

### F15 — Mengubah Pengaturan Antrian & Master Data

| Pengaturan | Lokasi | Efek setelah disimpan |
|---|---|---|
| Jam operasional & hari libur | Lainnya → Pengaturan → Jam Operasional | Antrian dihitung ulang; estimasi di nota tidak berubah |
| Aturan jam tutup & toleransi | Lainnya → Pengaturan → Antrian | Sama |
| Horizon antrian | Lainnya → Pengaturan → Antrian | Sama |
| Batas belum diambil | Lainnya → Pengaturan → Pengambilan | Penanda diperbarui |
| Kelas kecepatan | Lainnya → Master → Kelas | Hanya berlaku untuk order baru (RB-14); info ditampilkan sebelum menyimpan |
| Layanan & harga | Lainnya → Master → Layanan | Hanya berlaku untuk order baru (RB-12) |
| Mesin | Lainnya → Master → Mesin (atau ⋮ di Papan Mesin) | Antrian dihitung ulang |

---

## 4. Pola Umum Layar

| Pola | Aturan |
|---|---|
| Keadaan kosong | Setiap daftar kosong menampilkan penjelasan + tombol aksi (mis. *"Belum ada order hari ini"* + **Order Baru**) |
| Konfirmasi | Hanya untuk aksi yang mengubah uang atau tidak bisa dikembalikan: batal order, batal pembayaran, pulihkan backup, ubah status mesin saat berjalan |
| Undo | Aksi ringan memakai snackbar **BATALKAN** 5 detik (Siap Diambil) |
| Warna status | Kelas: warna dari master kelas. Peringatan: kuning = *Berisiko Terlambat*, merah = *Terlambat* / *Perlu Tindak Lanjut* |
| Angka | Rupiah `Rp 12.500`; berat `5,3 kg`; waktu `Sen, 11 Jan 14.30` |
| Ukuran sentuh | Minimal 48 dp; tombol utama penuh lebar di bagian bawah layar |

---

## 5. Keputusan (disetujui owner 6 Des 2026)

| ID | Pertanyaan | Keputusan |
|---|---|---|
| UF-01 | Kelas dipilih sebelum layanan? | **Ya**, kelas dipilih lebih dulu dengan Reguler sebagai bawaan (P-03) |
| UF-02 | Tombol **Lunas Tunai Pas** di layar pembayaran? | **Ya**, 1 ketukan untuk target ≤ 60 detik |
| UF-03 | Label langsung dicetak atau ditanya jumlah kantong? | **Ditanya jumlah kantong** (bawaan 1), lalu cetak |
| UF-04 | Tombol **+ Order Baru** melayang di semua tab? | **Ya**, kecuali di Laporan dan Pengaturan |

---

## 6. Riwayat Perubahan

| Versi | Tanggal | Perubahan |
|---|---|---|
| 0.1 | 6 Des 2026 | Draft awal: peta navigasi, 15 alur dengan diagram & kondisi khusus, pola umum layar, 4 pertanyaan terbuka |
| 0.2 | 6 Des 2026 | UF-01..UF-04 disetujui owner |
