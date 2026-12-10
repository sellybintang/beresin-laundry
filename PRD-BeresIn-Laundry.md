# Product Requirements Document (PRD)
# BeresIn Laundry v1

| Item | Keterangan |
|---|---|
| Dokumen acuan | [BRD-BeresIn-Laundry.md](BRD-BeresIn-Laundry.md) v0.7 · [WBS-Project-Plan-BeresIn-Laundry.md](WBS-Project-Plan-BeresIn-Laundry.md) v0.1 |
| Versi | 0.14 (10 Des 2026) |
| Tanggal | 6 Desember 2026 |
| Paket WBS | 2.1 PRD & user story |
| Platform | Android 8.0+, Flutter, full offline, 1 pengguna (owner) |

---

## 1. Ringkasan Produk

BeresIn Laundry adalah aplikasi Android untuk **pemilik laundry** yang mencatat perjalanan cucian dari **diterima → antri mesin cuci → dicuci → diproses → siap diambil → diambil & nota keluar**, lengkap dengan pembayaran, pengeluaran, dan laporan. Pembeda utamanya adalah **antrian mesin cuci berbasis kapasitas per siklus** yang menghasilkan estimasi selesai yang realistis. Aplikasi berjalan **100% tanpa internet** dan dijual sebagai **lisensi beli putus** di Shopee.

### 1.1 Tujuan Produk v1

| Tujuan | Ukuran keberhasilan (dari BRD 3.2) |
|---|---|
| Owner mencatat semua order di aplikasi | 100% order pilot tercatat |
| Input order cepat | ≤ 60 detik per order |
| Estimasi selesai bisa dipercaya | ≥ 90% order selesai sesuai estimasi di nota |
| Owner tahu kondisi keuangan | Laporan omzet, uang masuk, pengeluaran, laba tersedia setiap hari |

### 1.2 Di Luar Cakupan v1

Akun karyawan, sinkronisasi/cloud, multi-outlet, antrian pengering & setrika, penggabungan cucian antar pelanggan, jemput-antar, aplikasi pelanggan, WhatsApp/SMS, payment gateway, mode demo, iOS. (BRD 4.2)

---

## 2. Persona

### Bu Rina — pemilik laundry kiloan (pengguna utama)

| Aspek | Keterangan |
|---|---|
| Usaha | 1 outlet, 3 mesin cuci (8–10 kg), 1–2 pengering, setrika manual |
| Volume | 20–40 order/hari, naik 2× menjelang Lebaran |
| Perangkat | HP Android kelas menengah-bawah, printer thermal Bluetooth 58 mm |
| Kebiasaan | Sibuk, sering menerima cucian sambil mengangkat cucian lain; sinyal di outlet tidak stabil |
| Masalah | Estimasi selesai ditebak, cucian Express terlambat karena antrian penuh, tidak tahu laba bersih |
| Kebutuhan dari aplikasi | Tombol besar, sedikit ketikan, langsung tahu "kapan cucian ini selesai", nota rapi |

### Pak Dedi — calon pembeli di Shopee (pengguna sekunder saat aktivasi)

Pemilik laundry kecil yang membeli lisensi. Butuh proses install dan aktivasi yang jelas langkah demi langkah, karena belum pernah memasang APK di luar Play Store.

---

## 3. Arsitektur Informasi

### 3.1 Navigasi Utama (bottom navigation)

| Tab | Isi |
|---|---|
| **Beranda** | Dashboard hari ini + tombol besar **+ Order Baru** |
| **Mesin** | Papan mesin & antrian |
| **Order** | Daftar order per status, pencarian, pengambilan |
| **Laporan** | Laporan keuangan & operasional |
| **Lainnya** | Pelanggan, pengeluaran, pengaturan, master data, backup, info lisensi |

### 3.2 Daftar Layar

| Kode | Layar | Epic |
|---|---|---|
| SCR-01 | Aktivasi lisensi | E1 |
| SCR-02 | Buat PIN / Masuk PIN | E2 |
| SCR-03 | Setup awal (wizard): profil usaha → jam operasional → mesin → layanan | E2 |
| SCR-04 | Beranda / Dashboard | E10 |
| SCR-05 | Order Baru: pilih pelanggan | E5 |
| SCR-06 | Order Baru: tambah layanan & berat/jumlah | E5 |
| SCR-07 | Order Baru: kondisi cucian & foto | E5 |
| SCR-08 | Order Baru: **pratinjau antrian & estimasi** | E6 |
| SCR-09 | Order Baru: pembayaran & simpan | E8 |
| SCR-10 | Detail order (status, siklus, pembayaran, riwayat) | E5/E7 |
| SCR-11 | Daftar order (tab per status + pencarian) | E7 |
| SCR-12 | Papan mesin | E6 |
| SCR-13 | Daftar antrian (urutan, atur manual) | E6 |
| SCR-14 | Kapasitas hari ini & beberapa hari ke depan | E6 |
| SCR-15 | Pengambilan & pelunasan | E8 |
| SCR-16 | Cucian belum diambil & tindak lanjut | E7 |
| SCR-17 | Daftar & form pelanggan | E4 |
| SCR-18 | Daftar & form pengeluaran | E9 |
| SCR-19 | Laporan (pemasukan, pengeluaran, laba rugi, piutang, utilisasi, ketepatan waktu, terlaris) | E10 |
| SCR-20 | Pengaturan: profil usaha, nota, jam operasional & libur, aturan jam tutup, penanda tidak diambil | E2 |
| SCR-21 | Master layanan & harga | E3 |
| SCR-22 | Master kelas kecepatan | E3 |
| SCR-23 | Master mesin cuci | E3 |
| SCR-24 | Printer: cari & sambungkan, tes cetak | E11 |
| SCR-25 | Backup & pulihkan | E12 |
| SCR-26 | Info lisensi & catatan perubahan | E1 |

---

## 4. Epic & User Story

Format: setiap story punya ID, acuan BRD, prioritas (**M**/S/C), sprint target, dan kriteria penerimaan (KP) dalam bentuk *Diberikan / Ketika / Maka*.

### Ringkasan Epic

| Epic | Nama | Jumlah story | Sprint |
|---|---|---|---|
| E1 | Lisensi & Aktivasi | 5 | 6 |
| E2 | Setup, PIN & Pengaturan | 6 | 1 |
| E3 | Master Data (layanan, kelas, mesin, kategori) | 5 | 2–3 |
| E4 | Pelanggan | 3 | 2 |
| E5 | Penerimaan Order | 6 | 2 |
| E6 | Antrian & Papan Mesin | 14 | 3–4 |
| E7 | Status & Tindak Lanjut Order | 4 | 4–5 |
| E8 | Pembayaran & Pengambilan | 5 | 5 |
| E9 | Pengeluaran | 1 | 6 |
| E10 | Dashboard & Laporan | 6 | 6 / Fase 4 |
| E11 | Printer & Nota | 5 | 5 |
| E12 | Backup & Pulihkan | 3 | 6 |
| | **Total** | **63** | |

---

### E1 — Lisensi & Aktivasi

**US-101 Melihat ID Perangkat** · BR-LIC-01, 02 · M · Sprint 6
> Sebagai pembeli, saya ingin melihat ID Perangkat saat pertama membuka aplikasi, agar bisa mengirimkannya ke BeresIn.

- KP1: Diberikan aplikasi belum aktif, ketika dibuka, maka layar aktivasi (SCR-01) tampil dan semua fitur lain tidak bisa diakses.
- KP2: ID Perangkat tampil dalam format mudah dibaca (mis. `BRS-7K2Q-9XM4-PL3D`), sama setiap kali aplikasi dibuka di HP yang sama.
- KP3: Tombol **Salin** menyalin ID ke clipboard dan menampilkan konfirmasi.
- KP4: Tombol **Kirim via Email** membuka aplikasi email dengan subjek & isi template berisi ID Perangkat (alamat tujuan diisi BeresIn).

**US-102 Mengaktifkan aplikasi tanpa internet** · BR-LIC-03, 04 · M · Sprint 6
> Sebagai pembeli, saya ingin memasukkan No. Lisensi dan Kode Aktivasi agar aplikasi aktif tanpa perlu internet.

- KP1: Diberikan No. Lisensi & Kode Aktivasi yang benar untuk ID Perangkat ini, ketika ditekan **Aktifkan** dalam mode pesawat, maka aplikasi aktif dan lanjut ke Buat PIN.
- KP2: Diberikan kode milik HP lain, maka muncul pesan: *"Kode aktivasi ini bukan untuk HP ini. Pastikan ID Perangkat yang dikirim sudah benar."*
- KP3: Diberikan kode salah ketik, maka muncul pesan *"Kode tidak valid"* tanpa menyebut detail teknis.
- KP4: Setelah 5 kali gagal berturut-turut, tombol Aktifkan dinonaktifkan 1 menit.

**US-103 Aktivasi tetap berlaku setelah update/install ulang** · BR-LIC-05 · M · Sprint 6
- KP1: Diberikan aplikasi aktif, ketika APK versi minor baru dipasang di atasnya, maka aplikasi tetap aktif dan data tetap ada.
- KP2: Diberikan aplikasi di-uninstall lalu dipasang ulang di HP yang sama, ketika kode yang sama dimasukkan, maka aplikasi aktif kembali (data dipulihkan lewat backup, E12).

**US-104 Kode per versi mayor** · BR-LIC-08 · M · Sprint 6
- KP1: Diberikan kode aktivasi v1, ketika APK v2.x dipasang, maka aplikasi meminta **kode upgrade** dan menampilkan petunjuk pembelian upgrade.
- KP2: Kode v1 tetap berlaku untuk semua versi 1.x.

**US-105 Info lisensi** · BR-LIC-06, 09 · M/S · Sprint 6
- KP1: Menu Info Lisensi menampilkan No. Lisensi, email pemilik, ID Perangkat, tanggal aktivasi, dan versi aplikasi.
- KP2 (S): Setelah update, catatan perubahan versi tersebut ditampilkan sekali saat aplikasi dibuka, dan bisa dibuka lagi dari menu.

---

### E2 — Setup, PIN & Pengaturan

**US-201 Membuat & memakai PIN** · BR-SET-04 · M · Sprint 1
- KP1: Setelah aktivasi, owner wajib membuat PIN 6 digit (dimasukkan 2×).
- KP2: Setiap aplikasi dibuka atau kembali dari latar belakang lebih dari 5 menit, PIN diminta.
- KP3: Ganti PIN dari Pengaturan dengan memasukkan PIN lama.
- KP4: Lupa PIN → lihat Usulan Keputusan P-07.

**US-202 Setup awal (wizard)** · BR-SET-01, 03 · M · Sprint 1
> Sebagai owner baru, saya ingin dipandu mengisi data penting sekali saja agar langsung bisa menerima order.

- KP1: Wizard 4 langkah: Profil usaha → Jam operasional → Mesin cuci → Layanan & harga (dengan nilai bawaan BRD 8.2 yang bisa langsung dipakai).
- KP2: Setiap langkah bisa dilewati kecuali Profil usaha (nama laundry wajib) dan minimal 1 mesin cuci.
- KP3: Wizard bisa diselesaikan ≤ 5 menit dengan nilai bawaan.

**US-203 Profil usaha & nota** · BR-SET-01, 02, 05 · M · Sprint 1
- KP1: Owner mengisi nama, alamat, no. HP, logo (opsional), catatan kaki/S&K nota. No. HP bila diisi **10–13 digit** dalam bentuk `08…` (boleh diketik dengan awalan 62 / +62) — P-14.
- KP2 (S): Format nomor nota dapat diatur dengan prefix; bawaan `BRS-YYYYMMDD-NNNN`.
- KP3: Perubahan langsung berlaku di nota berikutnya.

**US-204 Jam operasional & hari libur** · BR-SET-03 · M · Sprint 1
- KP1: Jam buka–tutup bisa diatur per hari (Senin–Minggu); hari bisa ditandai tutup.
- KP2: Owner bisa menambah tanggal libur khusus (mis. Idul Fitri).
- KP3: Perubahan memicu hitung ulang antrian (US-606).

**US-205 Aturan siklus di jam tutup** · BR-SET-06, 8.2.2 · M · Sprint 1
- KP1: Pilihan: *Harus selesai sebelum tutup* / *Boleh lewat maksimal X menit* (bawaan, X = 30) / *Bebas*.
- KP2: Memilih *Bebas* menampilkan peringatan risiko cucian tertinggal basah.
- KP3: **Horizon antrian** dapat diatur (bawaan 60 hari, rentang 7–180 hari); antrian di luar horizon memunculkan peringatan di pratinjau order (SPEC-Antrian 5.2, Q-04).

**US-206 Penanda cucian tidak diambil** · BR-PCK-04 · M · Sprint 1
- KP1: Dua batas hari dapat diatur: *Belum Diambil* (bawaan 7) dan *Perlu Tindak Lanjut* (bawaan 30), dengan validasi batas kedua > batas pertama.

---

### E3 — Master Data

**US-301 Layanan kiloan** · BR-SVC-01, 03, 05, 06, 08 · M · Sprint 2
- KP1: Field: nama, kategori, harga per kg, berat minimal, aturan pembulatan (0,1 / 0,5 / 1 kg ke atas), pakai mesin cuci (Ya/Tidak), durasi pasca-cuci per kelas.
- KP2: Harga tidak boleh 0 atau negatif; berat minimal ≥ 0.
- KP3: Layanan bisa dinonaktifkan; layanan nonaktif tidak muncul di Order Baru tetapi tetap tampil di order lama.

**US-302 Layanan satuan** · BR-SVC-02, 07, 8.2.3 · M · Sprint 2
- KP1: Field: nama item, **satuan hitung yang dikonfigurasi owner** (mis. pcs, pasang, m², m, set), harga per satuan, izinkan jumlah desimal (Ya/Tidak), pakai mesin cuci, bobot setara (kg per satuan) bila pakai mesin. Lihat P-04.
- KP2: Data bawaan BRD 8.2.3 tersedia saat setup, termasuk contoh *Karpet* dengan satuan m², desimal diizinkan, tanpa mesin.
- KP3: Daftar satuan hitung bisa ditambah owner; satuan tercetak di nota (mis. `Karpet 3,5 m² × Rp 15.000`).

**US-303 Kelas kecepatan** · BR-SVC-04, 8.2.1 · M · Sprint 2
- KP1: Field: nama, urutan prioritas (unik), tambahan biaya bawaan (persen / nominal per satuan — P-16), janji minimum (jam), boleh menyalip (Ya/Tidak), aktif/nonaktif.
- KP2: Bawaan: Kilat (1, +100%, 6 jam, Ya), Express (2, +50%, 24 jam, Ya), Reguler (3, 0, 48 jam, —).
- KP3: Minimal 1 kelas aktif. Urutan prioritas bisa diubah dengan seret (drag).
- KP4: Perubahan hanya berlaku untuk order baru (RB-14).
- KP5: Tambahan biaya bisa diatur berbeda **per layanan per kelas** (persen atau nominal Rp per kg/pcs/pasang/m²); bila tidak diatur, memakai biaya bawaan kelas (P-16).

**US-304 Mesin cuci** · BR-MCH-01..04 · M · Sprint 3
- KP1: Field: nama/nomor, kapasitas per siklus (kg, > 0), durasi siklus (menit, > 0), status (Aktif / Rusak / Perawatan).
- KP2: Mengubah status ke Rusak/Perawatan memicu hitung ulang antrian; siklus yang sedang berjalan di mesin itu mengikuti US-610.
- KP3: Mesin tidak bisa dihapus bila punya riwayat; hanya dinonaktifkan.

**US-305 Kategori pengeluaran** · BR-EXP-02 · M · Sprint 2
- KP1: Kategori bawaan: Deterjen, Pewangi, Plastik, Listrik, Air, Gas, Gaji, Sewa, Servis Mesin, Lain-lain. Bisa ditambah, diubah, dinonaktifkan.

---

### E4 — Pelanggan

**US-401 Cari & pilih pelanggan** · BR-CUS-02 · M · Sprint 2
- KP1: Pencarian berdasarkan nama atau no. HP, hasil muncul saat mengetik ≤ 1 detik untuk 10.000 pelanggan.
- KP2: Hasil menampilkan nama, no. HP, jumlah order, dan **tanda piutang** bila ada.

**US-402 Tambah pelanggan dari layar order** · BR-CUS-01, 04 · M · Sprint 2
- KP1: Form singkat: nama (wajib), no. HP (opsional tetapi disarankan; bila diisi 10–13 digit — P-15), alamat, catatan.
- KP2: No. HP duplikat memunculkan peringatan dan pilihan memakai pelanggan yang sudah ada.

**US-403 Riwayat pelanggan** · BR-CUS-03 · M · Sprint 2
- KP1: Detail pelanggan menampilkan daftar order, total belanja, total piutang.

---

### E5 — Penerimaan Order

**US-501 Membuat order multi-layanan** · BR-ORD-01, 02, 06, RB-01 · M · Sprint 2
> Sebagai owner, saya ingin mencatat cucian pelanggan dalam ≤ 60 detik.

- KP1: Alur: Pelanggan → Layanan (bisa lebih dari satu baris) → Kondisi → Pratinjau → Pembayaran → Simpan & Cetak. Maksimal 4 layar sampai pratinjau.
- KP2: Satu order hanya punya **satu kelas kecepatan** (lihat P-03).
- KP3: Total kiloan = max(berat dibulatkan, berat minimal) × harga/kg + tambahan biaya kelas; satuan = jumlah × harga + tambahan biaya kelas. Biaya kelas mengikuti P-16.
- KP4: Diskon nominal atau persen, dihitung **sesudah** tambahan biaya kelas (P-17); total tidak boleh negatif.
- KP5: Berat diinput manual dengan keyboard angka, 1 desimal (lihat P-01).

**US-502 Mencatat kondisi & jumlah potong** · BR-ORD-03 · M · Sprint 2
- KP1: Jumlah potong (opsional), pilihan cepat kondisi (Noda, Luntur, Robek, Barang di saku, Lainnya) + catatan bebas.
- KP2: Kondisi tercetak di nota terima.

**US-503 Foto cucian** · BR-ORD-07 · S · Fase 4
- KP1: Maksimal 3 foto per order, dikompres (lihat P-05), tersimpan lokal dan ikut backup.

**US-504 Nomor nota unik** · RB-11 · M · Sprint 2
- KP1: Nomor dibuat saat order disimpan, berurutan, tidak pernah dipakai ulang walau order dibatalkan.

**US-505 Ubah order dengan alasan** · BR-ORD-08 · M · Sprint 2
- KP1: Order yang sudah disimpan bisa diubah (layanan, berat, diskon) selama belum *Selesai*; alasan wajib diisi dan tercatat di riwayat order.
- KP2: Perubahan memicu hitung ulang total, piutang, dan antrian. Estimasi di nota yang sudah tercetak tidak berubah otomatis (RB-09).

**US-506 Membatalkan order** · 6.2, RB-05 · M · Sprint 2
- KP1: Pembatalan wajib alasan. Bila sudah ada pembayaran, owner wajib mencatat pengembalian dana (nominal & metode) atau menandai *tidak dikembalikan* dengan alasan.
- KP2: Siklus antrian order dibatalkan dihapus dari antrian; siklus yang sedang berjalan harus diselesaikan/dibatalkan dulu di papan mesin.

---

### E6 — Antrian & Papan Mesin

**US-601 Pemecahan siklus otomatis** · BR-QUE-01, 02, RB-02, RB-03 · M · Sprint 3
- KP1: Berat yang memakai mesin = jumlah berat kiloan + (jumlah item × bobot setara) untuk satuan yang pakai mesin, dalam satu order.
- KP2: Siklus dibentuk dengan isi min(sisa berat, kapasitas mesin yang ditempati). Contoh: 12 kg di mesin 8 kg → 8 kg + 4 kg.
- KP3: Satu siklus hanya berisi satu order.
- KP4: Order yang semua layanannya tidak memakai mesin tidak masuk antrian dan langsung berstatus *Diproses*.

**US-602 Prioritas & menyalip** · BR-QUE-03, 04, RB-04, RB-05 · M · Sprint 3
- KP1: Urutan antrian: prioritas kelas (angka kecil dulu), lalu waktu order dibuat.
- KP2: Kelas yang *boleh menyalip* mendahului siklus kelas lebih rendah yang **belum dimulai**.
- KP3: Siklus yang sedang berjalan tidak pernah dihentikan karena prioritas.
- KP4: Kelas yang *tidak boleh menyalip* diurutkan FIFO bersama kelas di bawahnya.

**US-603 Penempatan ke mesin** · BR-QUE-05 · M · Sprint 3
- KP1: Setiap siklus ditempatkan ke mesin aktif yang **paling cepat kosong**; bila seri, mesin dengan nomor urut terkecil.
- KP2: Siklus dari order yang sama boleh berjalan paralel di beberapa mesin.

**US-604 Jadwal sesuai jam operasional** · BR-QUE-06, RB-06 · M · Sprint 3
- KP1: Siklus tidak dijadwalkan di luar jam buka atau di hari libur.
- KP2: Siklus yang selesainya melewati jam tutup mengikuti aturan US-205.
- KP3: Sisa antrian berpindah ke hari buka berikutnya.

**US-605 Estimasi selesai** · RB-07, 07a, 07b · M · Sprint 3
- KP1: Estimasi antrian = selesai siklus cuci terakhir + durasi pasca-cuci (layanan terlama di order) dihitung **hanya di jam operasional**.
- KP2: Estimasi janji = waktu order + janji minimum kelas dalam **jam kalender, hari libur tidak dihitung**; hasil di luar jam buka digeser ke jam buka berikutnya.
- KP3: Estimasi di nota = yang paling lama dari keduanya.
- KP4: **Contoh 1 & 2 di BRD 8.1 wajib menghasilkan angka yang sama** (unit test).

**US-606 Hitung ulang otomatis** · BR-QUE-07, RB-14 · M · Sprint 3
- KP1: Antrian dihitung ulang saat: order baru/diubah/dibatalkan, kelas menyalip, mesin berubah status, siklus terlambat dimulai, jam operasional/libur berubah.
- KP2: Hitung ulang ≤ 1 detik untuk 200 siklus aktif.

**US-607 Pratinjau & peringatan di order baru** · BR-ORD-04, 05, 08 · M · Sprint 3
- KP1: Sebelum disimpan, tampil: jumlah siklus, no. antrian, estimasi mulai cuci, estimasi selesai.
- KP2: Bila estimasi antrian lebih lama dari janji minimum, tampil peringatan *"Antrian penuh, estimasi mundur ke {tanggal}"* dengan pilihan **Lanjut**, **Ganti kelas**, **Batal**.
- KP3 (S): Owner dapat mengubah estimasi selesai secara manual sebelum menyimpan (aturan di P-06).

**US-608 Penanda Berisiko Terlambat** · BR-QUE-08, RB-09 · M · Sprint 3
- KP1: Bila estimasi baru hasil hitung ulang melewati estimasi di nota, order ditandai *Berisiko Terlambat* di daftar order, papan mesin, dan dashboard.
- KP2: Tanda hilang otomatis bila estimasi kembali sebelum estimasi di nota.

**US-609 Papan mesin: menjalankan siklus** · BR-BRD-01..03, 05 · M · Sprint 4
- KP1: Setiap mesin tampil sebagai kartu: *Kosong*, *Berjalan (sisa mm:ss)*, *Selesai – keluarkan cucian*, *Rusak/Perawatan*.
- KP2: Kartu menampilkan siklus berikutnya: no. nota, nama, berat siklus, kelas (dengan warna kelas).
- KP3: **Mulai** menjalankan siklus berikutnya; owner boleh memilih siklus lain dari antrian mesin tersebut.
- KP4: **Selesai** mengakhiri siklus. Saat semua siklus sebuah order selesai, status order otomatis menjadi *Diproses*.
- KP5: Siklus yang dimulai/diselesaikan lebih lambat dari jadwal memicu hitung ulang (US-606).

**US-610 Mesin rusak di tengah siklus** · BR-BRD-06 · M · Sprint 4
- KP1: Menandai mesin Rusak saat siklus berjalan mengembalikan siklus ke **posisi terdepan antrian** dan menghitung ulang.

**US-611 Timer & notifikasi offline** · BR-BRD-04 · M · Sprint 4
- KP1: Notifikasi *"Mesin 2 selesai — {nama pelanggan}"* muncul tepat waktu (toleransi ±1 menit) tanpa internet, saat aplikasi di latar belakang, ditutup, atau setelah HP restart.
- KP2: Membuka notifikasi langsung ke papan mesin.
- KP3: Bila siklus belum ditekan **Selesai** 10 menit setelah waktunya, muncul notifikasi pengingat (SPEC-Antrian 7.1, Q-05).

**US-612 Atur antrian manual** · BR-QUE-09, 10 · S · Sprint 4
- KP1: Owner bisa menaikkan/menurunkan siklus dalam antrian dan memindahkan siklus ke mesin tertentu (kapasitas mesin tujuan harus cukup; bila tidak, siklus dipecah ulang).

**US-613 Kapasitas** · BR-QUE-11, 12 · M/S · Sprint 3
- KP1 (M): Kartu *Kapasitas hari ini*: "X dari Y siklus terpakai" (Y = RB-08).
- KP2 (S): Kapasitas 7 hari ke depan dalam bentuk bar per hari.

**US-614 Pengingat mesin kosong** · BR-BRD-07 · S · Sprint 4
- KP1: Bila mesin aktif kosong > 10 menit di jam buka padahal antrian untuk mesin itu ada, muncul notifikasi pengingat (maks. 1× per 30 menit per mesin).

---

### E7 — Status & Tindak Lanjut Order

**US-701 Daftar order per status** · 6.2, BR-PRC-01..03 · M · Sprint 4
- KP1: Tab: Antri, Dicuci, Diproses, Siap Diambil, Selesai, Dibatalkan; setiap baris menampilkan no. nota, nama, kelas, estimasi, status bayar, tanda Berisiko Terlambat/Terlambat.
- KP2: Pencarian berdasarkan no. nota, nama, no. HP.

**US-702 Tandai Siap Diambil** · BR-PRC-02 · M · Sprint 4
- KP1: Dari tab Diproses, satu ketukan **Siap Diambil** (dengan opsi batalkan selama 5 detik).

**US-703 Riwayat order** · BR-ORD-08 · M · Sprint 4
- KP1: Detail order menampilkan kronologi: dibuat, setiap siklus mulai/selesai, perubahan status, perubahan data + alasan, pembayaran, cetak ulang.

**US-704 Cucian belum diambil** · BR-PCK-04..06 · M/S · Sprint 5
- KP1 (M): Order *Siap Diambil* melewati batas US-206 ditandai *Belum Diambil* / *Perlu Tindak Lanjut*, dihitung dari estimasi selesai.
- KP2 (M): Layar SCR-16 mengurutkan dari yang paling lama, menampilkan no. HP (bisa diketuk untuk telepon) dan sisa tagihan.
- KP3 (S): Owner mencatat tindak lanjut (tanggal, catatan, janji ambil).

---

### E8 — Pembayaran & Pengambilan

**US-801 Pembayaran saat order** · BR-PAY-01..03 · M · Sprint 5
- KP1: Pilihan: Lunas, DP (nominal), Bayar saat ambil.
- KP2: Metode: Tunai, Transfer, QRIS, E-wallet.
- KP3: Tunai menampilkan kembalian; nominal kurang dari tagihan pada opsi Lunas ditolak.
- KP4: Tombol **Lunas Tunai Pas** mencatat pembayaran lunas tunai tanpa kembalian dengan 1 ketukan (UF-02).

**US-802 Pembayaran bertahap & piutang** · BR-PAY-04, 05 · M · Sprint 5
- KP1: Pembayaran tambahan bisa dicatat kapan saja dari detail order.
- KP2: Daftar piutang menampilkan order belum lunas, sisa tagihan, umur piutang (hari).

**US-803 Pengambilan cucian** · BR-PCK-01..03, RB-10 · M · Sprint 5
- KP1: Cari order → bila ada sisa tagihan, layar pelunasan wajib diselesaikan → tandai **Diambil** → status *Selesai*.
- KP2 (S): Nama pengambil bila diwakilkan.
- KP3: Nota pengambilan dicetak otomatis (bisa dimatikan di pengaturan).

**US-804 Pengambilan order yang belum Siap Diambil** · — · M · Sprint 5
- KP1: Bila pelanggan mengambil saat order belum *Siap Diambil*, owner bisa tetap menyelesaikan dengan konfirmasi; siklus yang belum berjalan dihapus dari antrian.

**US-805 Koreksi pembayaran** · RB-13 · M · Sprint 5
- KP1: Pembayaran yang salah tidak dihapus, melainkan **dibatalkan** dengan alasan; tercatat di riwayat dan laporan menyesuaikan.

---

### E9 — Pengeluaran

**US-901 Catat pengeluaran** · BR-EXP-01 · M · Sprint 6
- KP1: Field: tanggal (bawaan hari ini), kategori, nominal, catatan. Bisa diubah dan dibatalkan (soft delete).

---

### E10 — Dashboard & Laporan

**US-1001 Dashboard hari ini** · BR-RPT-01 · M · Sprint 6
- KP1: Kartu: order masuk, total kg, **Omzet**, **Uang Masuk**, pengeluaran, kapasitas terpakai, siap diambil, berisiko terlambat, belum diambil.
- KP2: Mengetuk kartu membuka daftar terkait.

**US-1002 Laporan pemasukan** · BR-RPT-02, RB-15 · M · Sprint 6
- KP1: Pilih periode (hari ini, 7 hari, bulan ini, rentang bebas). Tampil Omzet dan Uang Masuk, Uang Masuk dirinci per metode bayar.
- KP2: Contoh RB-15 menghasilkan angka yang sama (unit test).

**US-1003 Laporan pengeluaran & laba rugi** · BR-RPT-03, 04 · M · Sprint 6
- KP1: Pengeluaran per kategori; Laba = Uang Masuk − Pengeluaran per periode.

**US-1004 Laporan piutang** · BR-RPT-05 · M · Sprint 6
- KP1: Total piutang, daftar per order & per pelanggan, umur piutang.

**US-1005 Laporan tambahan** · BR-RPT-06..08 · S · Fase 4
- KP1: Utilisasi mesin (jumlah siklus, jam pakai per mesin), ketepatan waktu (% order selesai ≤ estimasi nota), layanan terlaris, pelanggan teratas.

**US-1006 Ekspor laporan** · BR-RPT-09 · S · Fase 4
- KP1: Ekspor ke Excel (.xlsx) dan PDF, dibagikan lewat menu bagikan Android.

---

### E11 — Printer & Nota

**US-1101 Sambungkan printer** · BR-PRT-01 · M · Sprint 5
- KP1: Cari printer Bluetooth yang sudah dipasangkan (paired), pilih, pilih lebar kertas 58/80 mm, **Tes Cetak**.
- KP2: Printer terakhir tersimpan dan tersambung otomatis.
- KP3: Bila printer tidak tersedia saat cetak, order tetap tersimpan dan muncul tombol **Cetak Ulang**.

**US-1102 Nota terima** · BR-PRT-02 · M · Sprint 5
- KP1: Isi: logo/nama, alamat, no. HP laundry; no. nota, tanggal & jam; nama & no. HP pelanggan (disamarkan sebagian, mis. `0812****789`, lihat P-08); rincian layanan, berat/jumlah, harga; diskon; total; status bayar & sisa; kelas; **no. antrian**; **estimasi selesai**; kondisi cucian; S&K.

**US-1103 Label cucian** · BR-PRT-03 · M · Sprint 5
- KP1: Label berisi no. nota, nama pelanggan, kelas, estimasi selesai, "Kantong X dari N". Jumlah kantong diinput saat cetak.

**US-1104 Nota pengambilan** · BR-PRT-04 · M · Sprint 5
- KP1: Isi: no. nota, tanggal ambil, pengambil, total, pembayaran yang diterima saat ambil, status *LUNAS*.

**US-1105 Cetak ulang** · BR-PRT-05 · M · Sprint 5
- KP1: Nota bisa dicetak ulang dari detail order, dengan tanda "CETAK ULANG"; tercatat di riwayat order.

---

### E12 — Backup & Pulihkan

**US-1201 Backup otomatis** · BR-BAK-01 · M · Sprint 6
- KP1: Backup harian otomatis ke penyimpanan HP saat aplikasi pertama dibuka setiap hari; simpan 7 backup terakhir.
- KP2: File backup terenkripsi dan hanya bisa dipulihkan dengan PIN aplikasi.

**US-1202 Bagikan backup** · BR-BAK-02, 04 · M/S · Sprint 6
- KP1 (M): Tombol **Bagikan Backup** membuka menu bagikan Android (Google Drive, WhatsApp, dll.).
- KP2 (S): Bila > 7 hari belum dibagikan, dashboard menampilkan pengingat.

**US-1203 Pulihkan data** · BR-BAK-03 · M · Sprint 6
- KP1: Pilih file backup → masukkan PIN backup → konfirmasi *"Data di HP ini akan diganti"* → data pulih lengkap (order, antrian, foto, pengaturan).
- KP2: Bisa dilakukan di HP baru setelah aktivasi (alur pindah HP).

---

## 5. Kebutuhan Non-Fungsional (turunan BRD Bab 9)

| ID | Kebutuhan | Cara uji |
|---|---|---|
| NFR-01 | Semua fitur berjalan dalam mode pesawat | Script uji owner dijalankan dengan mode pesawat |
| NFR-02 | Android 8.0+, lancar di RAM 2–3 GB | Uji di HP kelas bawah (WBS 8.4) |
| NFR-03 | Buka Order Baru ≤ 2 dtk; cari pelanggan ≤ 1 dtk (10.000 data); hitung ulang antrian ≤ 1 dtk (200 siklus) | Uji kinerja dengan data sintetis |
| NFR-04 | Tidak ada kehilangan data saat tutup paksa / baterai habis | Uji tutup paksa saat menyimpan order |
| NFR-05 | Database & backup terenkripsi; PIN wajib | Review & uji |
| NFR-06 | Kapasitas ≥ 50.000 order | Uji dengan data sintetis 3 tahun |
| NFR-07 | Bahasa Indonesia, tombol minimal 48 dp, teks minimal 14 sp, kontras cukup di bawah sinar terang | Review desain |
| NFR-08 | Format Rupiah `Rp 12.500`, tanggal `Sen, 7 Des 2026 14.30`, zona waktu mengikuti HP | Review |

---

## 6. Keputusan Produk

Hal-hal berikut belum diatur BRD dan **sudah disetujui owner pada 6 Des 2026**.

| ID | Pertanyaan | Keputusan |
|---|---|---|
| P-01 | Berat diinput manual atau dari timbangan digital? | Manual, 1 desimal. Integrasi timbangan Bluetooth → backlog v2 |
| P-02 | Nomor urut nota reset harian atau terus berlanjut? | Reset harian dalam format `BRS-YYYYMMDD-NNNN` |
| P-03 | Satu order boleh campur kelas (mis. 5 kg Reguler + 1 bed cover Express)? | Tidak. Satu order = satu kelas; bila beda kelas, buat 2 order |
| P-04 | Layanan satuan berbasis luas (karpet per m²)? | **Berdasarkan konfigurasi owner**: setiap layanan satuan punya satuan hitung (pcs, pasang, m², dll.), pengaturan jumlah desimal, dan pakai mesin atau tidak (US-302) |
| P-05 | Batas foto per order? | Maks. 3 foto, dikompres ±200 KB/foto |
| P-06 | Owner boleh mengubah estimasi selesai secara manual? | Boleh, hanya **memundurkan** dari estimasi sistem, tidak boleh memajukan |
| P-07 | Lupa PIN aplikasi? | Reset PIN dengan memasukkan ulang No. Lisensi + Kode Aktivasi (dari email) |
| P-08 | No. HP pelanggan di nota disamarkan? | Ya, sebagian (privasi, UU PDP) |
| P-09 | Pembulatan total Rupiah? | Tanpa pembulatan otomatis; owner bisa memakai diskon nominal |
| P-10 | Order tanpa pelanggan terdaftar (walk-in cepat)? | Boleh dengan nama saja, tanpa no. HP |
| P-11 | Harga bawaan layanan contoh di wizard (US-202 KP1)? *(disetujui 7 Des 2026)* | Kiloan, min. 3 kg, pembulatan 0,1 kg: Cuci Kering Lipat Rp 6.000/kg, Cuci Setrika Rp 7.000/kg, Setrika Saja Rp 5.000/kg. Satuan: Bed Cover Single Rp 25.000/pcs, Bed Cover Queen/King Rp 35.000/pcs, Selimut Rp 20.000/pcs, Boneka Besar Rp 25.000/pcs, Sepatu Rp 30.000/pasang, Tas Rp 35.000/pcs, Karpet Rp 15.000/m², Jas Rp 25.000/pcs. Semua bisa diubah owner |
| P-12 | ID aplikasi Android (permanen)? *(disetujui 7 Des 2026)* | `id.beresin.laundry` (build dev: `id.beresin.laundry.dev`); BeresIn Penerbit: `id.beresin.penerbit` |
| P-13 | Durasi pasca-cuci untuk **layanan satuan** (belum ada di BRD 8.2.4)? *(disetujui 7 Des 2026)* | Item yang pakai mesin (bed cover, selimut, boneka) sama dengan *Cuci Kering Lipat*: Reguler 4 jam, Express 2 jam, Kilat 1 jam. Item tanpa mesin (sepatu, tas, karpet, jas): Reguler 24 jam, Express 12 jam, Kilat 6 jam. Bisa diubah owner per layanan |
| P-14 | Panjang no. HP usaha (US-203)? *(feedback uji Sprint 1, 8 Des 2026)* | Minimal **10**, maksimal **13 digit**, dihitung dalam bentuk `08…` (`+62 812…` dihitung sebagai `0812…`) |
| P-15 | Aturan 10–13 digit (P-14) berlaku juga untuk **no. HP pelanggan** (US-402)? *(disetujui 8 Des 2026)* | Ya, sama dengan no. HP usaha (no. HP pelanggan tetap opsional) |
| P-16 | Tambahan biaya kelas (US-303, US-501 KP3): berlaku juga ke layanan satuan? Bentuknya apa? *(disetujui 8 Des 2026)* | Berlaku ke **semua layanan** (kiloan & satuan), diatur **per layanan per kelas**, dalam bentuk **persen** dari subtotal atau **nominal** Rp per satuan hitung (per kg untuk kiloan; per pcs/pasang/m² untuk satuan). Bila tidak diatur, memakai biaya bawaan kelas (Express +50%, Kilat +100%) |
| P-17 | Diskon dihitung sebelum atau sesudah tambahan biaya kelas? *(disetujui 8 Des 2026)* | **Sesudah**: total = subtotal + biaya kelas − diskon (tanpa pembulatan otomatis, P-09) |
| P-18 | Tombol Mulai/Selesai siklus (US-609) dijadwalkan Sprint 4; tanpa tombol itu antrian Sprint 3 tidak bisa diuji di HP. Ditarik ke Sprint 3? *(disetujui 9 Des 2026)* | **Ya, versi dasar**: tab Mesin menampilkan kartu per mesin + antrian, tombol **Mulai**/**Selesai**, dan ubah status mesin (Rusak/Perawatan → siklus berjalan kembali paling depan, US-610). Timer hitung mundur, notifikasi (US-611), pilih siklus lain & atur antrian manual (US-612) tetap Sprint 4 |
| P-19 | Estimasi manual (US-607 KP3) dan kapasitas 7 hari (US-613 KP2), keduanya prioritas S, dikerjakan di Sprint 3? *(disetujui 9 Des 2026)* | **Ya, keduanya** ikut Sprint 3 (sebelumnya KP2 US-613 di Fase 4) |
| P-20 | Bunyi notifikasi mesin selesai (US-611)? *(disetujui 9 Des 2026)* | **Notifikasi biasa**: bunyi notifikasi bawaan HP + getar, sekali bunyi (bisa diganti owner di Pengaturan HP). Pengingat muncul lagi 10 menit kemudian bila belum ditekan Selesai |
| P-21 | Kapan order dianggap "mendekati tenggat" (BR-PRC-03, US-701 KP1)? *(disetujui 9 Des 2026)* | Sisa waktu **≤ 2 jam** sebelum estimasi di nota → *Mendekati tenggat*; lewat estimasi tetapi belum Siap Diambil → *Terlambat*. *Berisiko Terlambat* (US-608) tetap ada |
| P-22 | Panduan penghemat baterai di wizard untuk merek HP apa? *(disetujui 9 Des 2026)* | **Semua merek HP Android sasaran jual**: panduan khusus Xiaomi/Redmi/POCO, Samsung, Oppo/Realme/OnePlus, Vivo/iQOO, Infinix/Tecno/itel, Huawei/Honor, dan panduan umum untuk merek lain; merek dikenali otomatis |
| P-23 | Order yang sudah dibayar dibatalkan: bagaimana uangnya dicatat (US-506, F08)? *(disetujui 9 Des 2026)* | **Owner mengisi nominal "Uang dikembalikan"**: terisi otomatis sebesar yang sudah dibayar, boleh diubah sampai Rp 0 (mis. dipotong biaya), dengan metode bayar dan alasan. Dicatat sebagai pengembalian dana; Uang Masuk berkurang sebesar yang dikembalikan |
| P-24 | Aturan DP (US-801)? *(disetujui 9 Des 2026)* | **Bebas**: lebih dari Rp 0 dan kurang dari total. Sisanya piutang yang wajib lunas saat diambil (RB-10) |
| P-25 | S&K di bagian bawah nota (US-203, US-1102)? *(disetujui 9 Des 2026)* | **Teks bawaan** dan bisa diubah owner di Profil usaha: "Cucian yang tidak diambil lebih dari {N} hari di luar tanggung jawab kami. Kerusakan/luntur akibat sifat bahan bukan tanggung jawab laundry. Komplain maks. 1x24 jam setelah diambil, dengan menunjukkan nota." {N} mengikuti batas Perlu Tindak Lanjut. Dikosongkan = nota tanpa S&K |
| P-26 | Nota bisa dibagikan sebagai gambar (BR-PRT-06)? *(disetujui 9 Des 2026)* | **Ya, ikut Sprint 5**: tombol Bagikan di layar Nota membuat gambar nota (sama dengan hasil cetak) lalu membuka menu Bagikan HP (mis. WhatsApp). Aplikasi tetap tanpa izin internet |
| P-27 | Di mana kunci rahasia lisensi produksi dibuat, sebelum BeresIn Penerbit ada (US-101..105)? *(disetujui 9 Des 2026)* | **Dibuat sekarang di laptop owner** dengan alat baris perintah `packages/lisensi/bin/penerbit.dart` (perintah `buat-kunci`, `buat-lisensi`, `buat-kode`). File kunci disimpan di `D:\beresin-kunci\` (di luar repositori), dikunci kata sandi owner; kunci publiknya ditanam di APK. Register lisensi berupa CSV di folder yang sama. Nanti BeresIn Penerbit mengimpor kunci yang sama (LISENSI 6.5) |
| P-28 | Tujuan tombol "Kirim via Email" di layar Aktivasi (US-101 KP3)? *(disetujui 9 Des 2026; diubah 10 Des 2026 dari uji Sprint 6)* | **Alamat bawaan `beresinadmin@gmail.com`**: aplikasi email terbuka dengan tujuan, subjek & isi (ID Perangkat) sudah terisi; alamat juga ditampilkan di layar Aktivasi agar bisa dikirim lewat aplikasi lain. (Semula: kosong sampai rilis Shopee) |
| P-29 | Lokasi penyimpanan backup lokal (US-1201)? *(disetujui 9 Des 2026)* | **Folder Documents/BeresIn** di penyimpanan HP: tetap ada walau aplikasi di-uninstall. 7 backup terakhir disimpan; file dikunci PIN aplikasi. Android 8–9 meminta izin penyimpanan sekali; Android 10+ tanpa izin |

### Pertanyaan Terbuka

Belum ada.

---

## 7. Pemetaan Story ke Sprint

| Sprint | Tanggal | Story |
|---|---|---|
| 1 | 21–24 Des 2026 | US-201..206 |
| 2 | 28 Des 2026 – 1 Jan 2027 | US-301..303, 305, 401..403, 501, 502, 504..506 |
| 3 | 4–8 Jan 2027 | US-304, 601..608 (termasuk 607 KP3), 613 (KP1–KP2, P-19), versi dasar 609 & 610 (P-18) |
| 4 | 11–15 Jan 2027 | US-609..612, 614, 701..703 (status bayar di daftar order US-701 KP1 ikut Sprint 5 bersama pembayaran) |
| 5 | 18–22 Jan 2027 | US-704, 801..805, 1101..1105, sisa US-701 KP1 (status bayar), US-203 KP1 (logo), BR-PRT-06 (bagikan nota, P-26) |
| 6 | 25–29 Jan 2027 | US-101..105, 901, 1001..1004, 1201..1203, reset PIN lewat lisensi (P-07) |
| Fase 4 | Mar – Apr 2027 | US-503, 1005, 1006, sisa KP prioritas S |

---

## 8. Kamus Data Ringkas (masukan untuk WBS 2.5 Model Data)

| Entitas | Field utama |
|---|---|
| Pengaturan | nama laundry, alamat, no. HP, logo, S&K, format nota, jam operasional per hari, libur, aturan jam tutup, batas tidak diambil |
| KelasKecepatan | nama, prioritas, jenis & nilai biaya, janji minimum (jam), boleh menyalip, aktif |
| Layanan | nama, kategori, tipe (kiloan/satuan), satuan hitung, izinkan desimal, harga, berat minimal, pembulatan, pakai mesin, bobot setara, durasi pasca-cuci per kelas, aktif |
| SatuanHitung | nama (pcs, pasang, m², …), aktif |
| Mesin | nama, kapasitas (kg), durasi siklus (menit), status, urutan |
| Pelanggan | nama, no. HP, alamat, catatan |
| Order | no. nota, pelanggan, kelas, waktu dibuat, estimasi di nota, estimasi terkini, status, berisiko terlambat, kondisi, jumlah potong, diskon, total, batal (alasan) |
| ItemOrder | order, layanan, berat/jumlah, harga satuan saat order, subtotal |
| Siklus | order, mesin, berat, urutan antrian, jadwal mulai/selesai, aktual mulai/selesai, status |
| Pembayaran | order, waktu, nominal, metode, jenis (DP/pelunasan/refund), batal (alasan) |
| Pengeluaran | tanggal, kategori, nominal, catatan, batal |
| TindakLanjut | order, tanggal, catatan, janji ambil |
| RiwayatOrder | order, waktu, jenis kejadian, data sebelum/sesudah, alasan |
| Lisensi | no. lisensi, email, ID perangkat, kode, versi mayor, tanggal aktivasi |

---

## 9. Riwayat Perubahan

| Versi | Tanggal | Perubahan |
|---|---|---|
| 0.1 | 6 Des 2026 | Draft awal dari BRD v0.7: 12 epic, 63 user story dengan kriteria penerimaan, 26 layar, NFR terukur, 10 usulan keputusan produk, pemetaan sprint |
| 0.2 | 6 Des 2026 | P-01 s.d. P-10 disetujui owner. P-04 diubah: satuan hitung layanan satuan (pcs, m², dll.), desimal, dan pemakaian mesin dikonfigurasi owner (US-302, entitas SatuanHitung) |
| 0.4 | 6 Des 2026 | Selaras dengan USERFLOW v0.2: tombol Lunas Tunai Pas (US-801 KP4) |
| 0.3 | 6 Des 2026 | Selaras dengan SPEC-Antrian v0.2: horizon antrian dapat diatur (US-205 KP3), pengingat siklus lewat waktu (US-611 KP3) |
| 0.5 | 7 Des 2026 | Sprint 1: P-11 harga bawaan layanan & P-12 ID aplikasi disetujui owner; tambah pertanyaan terbuka P-13 (durasi pasca-cuci layanan satuan) |
| 0.6 | 7 Des 2026 | P-13 disetujui owner sesuai usulan (durasi pasca-cuci layanan satuan) |
| 0.7 | 8 Des 2026 | Feedback uji Sprint 1: P-14 no. HP usaha 10–13 digit (US-203 KP1); tambah pertanyaan terbuka P-15 (aturan yang sama untuk no. HP pelanggan) |
| 0.8 | 8 Des 2026 | P-15 disetujui owner: no. HP pelanggan juga 10–13 digit (US-402 KP1) |
| 0.9 | 8 Des 2026 | Sprint 2: P-16 biaya kelas per layanan per kelas (persen / nominal per satuan) dan P-17 diskon sesudah biaya kelas disetujui owner; US-303 KP1/KP5 dan US-501 KP3–KP4 disesuaikan |
| 0.10 | 9 Des 2026 | Sprint 3: P-18 versi dasar tombol Mulai/Selesai & status mesin ditarik ke Sprint 3; P-19 estimasi manual (US-607 KP3) dan kapasitas 7 hari (US-613 KP2) ikut Sprint 3; pemetaan sprint disesuaikan |
| 0.11 | 9 Des 2026 | Sprint 4: P-20 bunyi notifikasi biasa, P-21 penanda Mendekati tenggat 2 jam & Terlambat, P-22 panduan penghemat baterai semua merek sasaran; status bayar di daftar order (US-701 KP1) menyusul Sprint 5 |
| 0.12 | 9 Des 2026 | Sprint 5: P-23 pengembalian dana saat batal (nominal diisi owner), P-24 DP bebas, P-25 S&K bawaan yang bisa diubah, P-26 bagikan nota sebagai gambar ikut Sprint 5; logo nota (US-203 KP1) & status bayar di daftar order (US-701 KP1) selesai di Sprint 5 |
| 0.13 | 9 Des 2026 | Sprint 6: P-27 kunci lisensi produksi dibuat di laptop owner (alat baris perintah) sebelum BeresIn Penerbit ada, P-28 tujuan "Kirim via Email" dikosongkan sampai rilis Shopee, P-29 backup di folder Documents/BeresIn; reset PIN lewat lisensi (P-07) masuk Sprint 6 |
| 0.14 | 10 Des 2026 | Feedback uji Sprint 6: P-28 diubah — tombol Kirim via Email memakai alamat bawaan beresinadmin@gmail.com (APK build 7) |
