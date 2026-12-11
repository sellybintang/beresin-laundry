# CLAUDE.md — BeresIn Laundry

Panduan untuk sesi Claude yang bekerja di folder ini. Baca seluruhnya sebelum mulai.

## Cara kerja dengan owner

- **Bahasa:** semua dokumen dan komunikasi dalam **Bahasa Indonesia**.
- **Gaya diskusi:** sebelum menulis atau mengubah sesuatu yang besar, **konfirmasi dulu** hal yang belum jelas (pakai pertanyaan pilihan dengan usulan). Setiap dokumen punya bagian *Pertanyaan Terbuka* dengan kolom *Usulan*; setelah owner menjawab, pindahkan menjadi tabel **Keputusan** dan tambahkan baris di **Riwayat Perubahan** (naikkan versi dokumen).
- **Jangan menebak keputusan bisnis.** Harga, kebijakan, dan pilihan produk diputuskan owner.
- Owner tidak selalu teknis: jelaskan istilah teknis dengan contoh sederhana.
- **Development dikerjakan penuh oleh Claude.** Script testing milik owner baru dijalankan **setelah development selesai** (Fase 2 QA, mulai 1 Feb 2027).
- Commit/push hanya bila owner meminta.

## Ringkasan produk

- **BeresIn Laundry**: aplikasi **Android (Flutter)** untuk **pemilik laundry UMKM**; **hanya owner** yang memakai aplikasi; **100% offline** (APK rilis tanpa izin `INTERNET`).
- Mencatat cucian dari **diterima → antri mesin cuci → dicuci → diproses → siap diambil → diambil + nota**, plus pembayaran (lunas/DP/bayar saat ambil), pengeluaran, laporan (Omzet vs Uang Masuk), backup lokal.
- **Pembeda utama:** antrian **mesin cuci** berbasis **kapasitas per siklus**; order dipecah per siklus; cucian pelanggan tidak digabung; **kelas kecepatan** (Reguler/Express/Kilat) dikonfigurasi owner; kelas lebih tinggi boleh menyalip; estimasi nota = maks(estimasi antrian, janji minimum kelas).
- Nota & label dicetak lewat **printer thermal Bluetooth 58/80 mm**.
- **Model bisnis:** pilot di laundry milik owner, lalu dijual di **Shopee** sebagai **lisensi beli putus** (Rp 100–250 rb). APK dikirim lewat link Google Drive di email. Kode aktivasi **Ed25519 terikat ID Perangkat**; pindah HP & upgrade versi mayor berbayar.
- **BeresIn Penerbit**: aplikasi Android terpisah, **hanya di HP owner**, untuk membuat No. Lisensi & Kode Aktivasi (menyimpan kunci rahasia).

## Dokumen (sumber kebenaran — baca sesuai kebutuhan)

| File | Isi |
|---|---|
| `BRD-BeresIn-Laundry.md` | Kebutuhan bisnis, aturan bisnis (RB-xx), keputusan D-xx, open issues |
| `WBS-Project-Plan-BeresIn-Laundry.md` | WBS, jadwal & sprint, milestone, RACI, risiko proyek |
| `PRD-BeresIn-Laundry.md` | 12 epic, 63 user story + kriteria penerimaan, daftar layar, keputusan P-xx |
| `SPEC-Antrian-BeresIn-Laundry.md` | Algoritma antrian & estimasi + **kasus uji TC-01..TC-25 (wajib lulus)** |
| `ARSITEKTUR-BeresIn-Laundry.md` | Stack, lapisan, struktur folder, keamanan, ADR, **model data 23 tabel (skema v2)** |
| `USERFLOW-BeresIn-Laundry.md` | 15 alur layar (F01–F15) |
| `WIREFRAME-BeresIn-Laundry.html` | Wireframe low-fi 20 layar + contoh nota (buka di browser) |
| `LISENSI-BeresIn-Laundry.md` | Format kode, verifikasi offline, BeresIn Penerbit, **LT-01..LT-17** |
| `TEST-STRATEGY-BeresIn-Laundry.md` | Level tes, kriteria lulus, checklist perangkat fisik, penanganan bug |
| `riwayat-percakapan/` | Ekspor percakapan sesi desain (arsip, hanya bila perlu konteks tambahan) |

## Keputusan teknis penting (detail di ARSITEKTUR)

- Flutter + **Riverpod** + **go_router** + **Drift (SQLite)** dengan enkripsi SQLCipher; kunci DB acak di Android Keystore.
- Logika domain (antrian, kalender operasional, harga, lisensi) **Dart murni** dengan `Clock` disuntik → tes deterministik.
- Uang = **Rupiah int**, berat = **gram int**, jumlah satuan = **mili-unit int**, waktu = **epoch ms UTC**, ID = **UUID**, soft delete.
- Nilai yang memengaruhi order (harga, kelas, janji, pasca-cuci) **disalin ke order saat dibuat**.
- Minimum Android 8.0 (API 26). Build `dev` vs `prod` (prod tanpa `INTERNET`, kunci lisensi produksi).
- Struktur repo: aplikasi utama di `beresin_laundry/` (ID `id.beresin.laundry`, permanen — P-12); nanti `apps/penerbit/` (BeresIn Penerbit) dan `packages/lisensi/` (kode lisensi bersama).
- Database dienkripsi SQLite3MultipleCiphers (ADR-09); backup otomatis Android dimatikan (ADR-10). Mode build `dev`/`prod`; `prod` rilis tanpa izin INTERNET.

## Status (per 9 Des 2026, Sprint 6)

- **Fase 0 (desain) selesai; Milestone M1 tercapai 7 Des 2026.**
- **Sprint 1 selesai dikerjakan 7 Des 2026** (lebih awal dari jadwal 21–24 Des), menunggu demo & penerimaan owner. Feedback uji owner 8 Des 2026 (spreadsheet Sprint1-BeresIn-Laundry): no. HP usaha 10–13 digit → sudah diperbaiki (P-14); P-15 disetujui: no. HP pelanggan (Sprint 2) pakai aturan yang sama — gunakan ulang `AturanPengaturan.validasiNoHp`. Isi: proyek Flutter `beresin_laundry/`, database Drift terenkripsi 22 tabel + data bawaan, kalender operasional + tes TC terkait, PIN, wizard 4 langkah, layar Pengaturan. Belum: unggah logo (→ Sprint 5), reset PIN lewat lisensi (→ Sprint 6), izin notifikasi & panduan penghemat baterai di wizard (→ Sprint 4).
- **Sprint 2 selesai dikerjakan 8 Des 2026** (jadwal asli 28 Des–1 Jan), menunggu demo & penerimaan owner. Isi: master layanan/kelas (urut seret)/satuan/kategori pengeluaran, pelanggan (cari, detail, no. HP kembar), order baru 4 langkah + walk-in, kondisi, diskon, ubah order (alasan wajib) & batal, tab Order + detail. Skema DB **v2** (migrasi v1→v2 teruji). Keputusan: **P-16** biaya kelas per layanan per kelas (persen / nominal Rp per satuan hitung, bawaan dari kelas), **P-17** diskon sesudah biaya kelas (PRD v0.9). Logika harga di `lib/domain/harga/harga_order.dart`. Batasan sementara: estimasi = janji minimum kelas (antrian mesin penuh → Sprint 3); pembayaran, refund saat batal, cetak nota → Sprint 5; daftar order per status → Sprint 4–5.
- **Sprint 3 selesai dikerjakan 9 Des 2026** (jadwal asli 4–8 Jan 2027), menunggu demo & penerimaan owner. Isi: mesin antrian Dart murni `lib/domain/antrian/penjadwal_antrian.dart` (SPEC-Antrian **TC-01..TC-24 lulus** di `test/domain/antrian/`, TC-25 notifikasi → Sprint 4) + `AntrianRepository` (hitung ulang setiap kejadian pemicu & tiap 5 menit via `PenjagaAntrian`), pratinjau order (siklus, no. antrian, mulai cuci, estimasi, peringatan antrian penuh/horizon/tanpa mesin), estimasi manual (P-06), tab Mesin versi dasar (kartu mesin, Mulai/Selesai, status Rusak/Perawatan), kapasitas hari ini (Beranda) & 7 hari, siklus di detail order, penanda Berisiko Terlambat. Keputusan **P-18** (versi dasar Mulai/Selesai ditarik dari Sprint 4) & **P-19** (US-607 KP3, US-613 KP2 ikut Sprint 3) — PRD v0.10. Skema tetap v2. APK build 3 (`1.0.0+3`).
- **Sprint 4 selesai dikerjakan 9 Des 2026** (jadwal asli 11–15 Jan 2027), menunggu demo & penerimaan owner. Isi: papan mesin lengkap (timer sisa mm:ss, "Selesai – keluarkan cucian", pilih siklus lain, naik/turun antrian, kunci ke mesin), notifikasi offline (`flutter_local_notifications`, alarm tepat; ADR-11: daftar notifikasi disusun Dart murni `lib/domain/notifikasi/rencana_notifikasi.dart` lalu diselaraskan oleh `NotifikasiRepository`) — siklus selesai, pengingat 10 menit (**TC-25 lulus → TC-01..TC-25 semua lulus**), pengingat mesin kosong; ketuk notifikasi → tab Mesin; daftar order per status + cari no. HP, Siap Diambil + Batalkan 5 detik, riwayat status; Pengaturan › Notifikasi & baterai (+ di ringkasan wizard, kanal native `id.beresin.laundry/perangkat`). Keputusan **P-20** (bunyi notifikasi biasa), **P-21** (Mendekati tenggat ≤ 2 jam, Terlambat), **P-22** (panduan baterai semua merek) — PRD v0.11. Riwayat order append-only (trigger DB): jangan hapus baris riwayat. Status bayar di daftar order → Sprint 5. Skema tetap v2. APK build 4 (`1.0.0+4`).
- **Sprint 5 selesai dikerjakan 9 Des 2026** (jadwal asli 18–22 Jan 2027), menunggu demo & penerimaan owner. Isi: pembayaran saat order sebagai langkah ke-5 Order Baru (Lunas/DP/Bayar saat ambil, Lunas Tunai Pas, kembalian; logika `lib/domain/bayar/aturan_bayar.dart`, data `PembayaranRepository`), pembayaran tambahan & koreksi (batal dengan alasan, tidak dihapus), piutang + umur, status bayar di daftar order, pengambilan & pelunasan (SCR-15, ambil sebelum siap dengan konfirmasi), cucian belum diambil H+7/H+30 + telepon + tindak lanjut (SCR-16), batal order dengan pengembalian dana; printer Bluetooth (ADR-12: ESC/POS Dart murni `lib/domain/nota/`, kanal native `id.beresin.laundry/printer` di `PrinterBluetooth.kt`, hanya printer paired), nota terima/label per kantong/nota pengambilan, cetak ulang tercatat, bagikan nota sebagai gambar (share_plus), logo nota (image_picker). Keputusan **P-23** (pengembalian dana diisi owner), **P-24** (DP bebas), **P-25** (S&K bawaan bisa diubah; `catatan_kaki_nota` null = bawaan), **P-26** (bagikan gambar nota) — PRD v0.12. Bug Sprint 4 diperbaiki: detail order gagal tampil bila ada riwayat status. Build Android: `kotlin.incremental=false`, lint rilis dimatikan. Skema tetap v2. APK build 5 (`1.0.0+5`). Dashboard & laporan tetap Sprint 6 (PRD).
- **Sprint 6 selesai dikerjakan 9 Des 2026** (jadwal asli 25–29 Jan 2027), menunggu demo & penerimaan owner. Isi: paket Dart murni `packages/lisensi/` (Base32 Crockford, ID Perangkat, No. Lisensi, Kode Aktivasi Ed25519, berkas kunci terenkripsi kata sandi; LT tes di sana) + alat laptop `dart run bin/penerbit.dart buat-kunci | buat-lisensi | buat-kode --lisensi … --perangkat …` (folder `D:\beresin-kunci\`, **owner yang mengetik kata sandi; Claude tidak pernah memegang kata sandi**); layar Aktivasi (gerbang sebelum PIN), Lupa PIN lewat lisensi (P-07), Info lisensi, catatan versi, cek sertifikat APK (L-04, hanya `prod`); pengeluaran; dashboard Beranda & tab Laporan (`lib/domain/laporan/`); backup `.beresin` terenkripsi PIN (`lib/domain/backup/`, ADR-13) harian otomatis + manual, Documents/BeresIn (kanal `id.beresin.laundry/berkas`, `Berkas.kt`), bagikan, pulihkan (tukar file saat mulai ulang, lisensi HP ini dipertahankan). Keputusan **P-27** (kunci produksi di laptop), **P-28** (tujuan email; diubah 10 Des 2026 jadi `beresinadmin@gmail.com`, `emailAktivasi` di `kunci_lisensi.dart`), **P-29** (Documents/BeresIn) — PRD v0.13, LISENSI v0.3, ARSITEKTUR v0.8, WBS v0.9. Kunci publik produksi (dibuat owner 9 Des 2026, `a31336a6…70680731`) di `lib/domain/lisensi/kunci_lisensi.dart`; kunci rahasia `D:\beresin-kunci\kunci-rahasia-lisensi.json` wajib dicadangkan di 2 tempat dan jangan pernah dibuat ulang (semua kode lama jadi tidak berlaku). Widget test memakai `lisensiAktifTes` (alur_awal_test) agar gerbang lisensi terlewati. Skema tetap v2. APK build 6 (`1.0.0+6`); feedback uji 10 Des 2026 → APK build 7 (`1.0.0+7`, email bawaan) dan build 8 (`1.0.0+8`, subjek & isi email lewat URI mailto + ACTION_SEND dengan selector; terbukti di HP owner 11 Des 2026).
- **Langkah berikutnya:** owner menguji Sprint 6 di HP (No. Lisensi uji `BL-0C6GS-YHDNC`), lalu **BeresIn Penerbit** (`apps/penerbit/`, impor kunci dari `D:\beresin-kunci\`; disetujui dikerjakan lebih awal dari jadwal Fase 4 — tanyakan rinciannya dulu), lalu Fase 2 QA (script testing owner). Sebelum rilis Shopee: OI-09 harga lisensi.
- **Keystore rilis dibuat 7 Des 2026** di `D:\beresin-kunci\` (`beresin-laundry-upload.jks` + `key.properties` berisi sandi; salinan `key.properties` di `beresin_laundry/android/`, di-ignore Git). Alias `beresin`, SHA-256 sertifikat `26e43e7f…75432c53`. Owner wajib mencadangkan folder itu di 2 tempat; jangan pernah dibuat ulang (APK lama tak bisa di-update). Tanpa `key.properties`, build rilis jatuh ke kunci debug.
- Pertanyaan terbuka untuk owner: **OI-09** harga final lisensi & paket, **OI-18** model printer bundling. Owner menyiapkan HP uji (sebelum Sprint 4) & printer 58 mm (sebelum Sprint 5), serta **keystore APK** yang dicadangkan di 2 tempat.

## Lingkungan development (laptop Windows)

- Tools di `D:\dev`: Flutter (`D:\dev\flutter`), Android SDK (`D:\dev\android-sdk`, `ANDROID_HOME`); JDK 17 Microsoft di `C:\Program Files\Microsoft\jdk-17…` (`JAVA_HOME`). Tanpa emulator; uji di HP fisik lewat USB debugging.
- Perintah (dari `beresin_laundry/`): `flutter test`, `flutter analyze`, `dart run build_runner build` (setelah ubah tabel Drift), `flutter run --flavor dev`, `flutter build apk --flavor prod --release`.
- Widget test: jangan bungkus operasi database dengan `tester.runAsync` (bisa deadlock); pakai ukuran layar HP (`layarHp`).

## Aturan development

- Setiap sprint selesai bila: tes otomatis lulus (`flutter analyze` bersih), kriteria penerimaan story terpetakan ke tes/checklist, tidak ada bug Kritis/Tinggi, demo diterima owner.
- Kasus uji di SPEC-Antrian (TC) dan LISENSI (LT) **harus menjadi unit test dengan angka yang sama persis**.
- Beri setiap tombol/kolom penting **ID elemen stabil** pola `layar.elemen` (untuk script testing owner nanti).
- Jangan pernah menaruh kunci rahasia lisensi atau keystore di repositori.
