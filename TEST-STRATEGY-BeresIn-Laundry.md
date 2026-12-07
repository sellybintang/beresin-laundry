# Strategi Pengujian
# BeresIn Laundry v1 & BeresIn Penerbit

| Item | Keterangan |
|---|---|
| Dokumen acuan | [PRD](PRD-BeresIn-Laundry.md) v0.4 · [SPEC-Antrian](SPEC-Antrian-BeresIn-Laundry.md) v0.2 · [LISENSI](LISENSI-BeresIn-Laundry.md) v0.2 · [ARSITEKTUR](ARSITEKTUR-BeresIn-Laundry.md) v0.2 · [WBS](WBS-Project-Plan-BeresIn-Laundry.md) v0.2 |
| Paket WBS | 2.8 Strategi pengujian · dasar untuk 8.1–8.7 |
| Versi | 0.2 (T-01..T-03 disetujui 7 Des 2026) |
| Tanggal | 7 Desember 2026 |

---

## 1. Prinsip

1. **Logika paling berisiko diuji paling ketat.** Mesin antrian, estimasi, harga, laporan, dan lisensi memakai kasus uji dengan angka pasti yang sudah disepakati di dokumen spesifikasi.
2. **Semua tes otomatis berjalan tanpa internet** dan dengan **jam yang diatur** (`Clock` tetap), sehingga hasilnya selalu sama.
3. **Selama development** (Sprint 1–6) Claude membuat dan menjalankan tes otomatis. **Script testing owner** dijalankan **setelah development selesai**, di Fase 2 QA (keputusan A-01).
4. **Hal yang tidak bisa disimulasikan** (Bluetooth, notifikasi setelah HP restart, penghemat baterai merek HP) diuji owner di **HP & printer fisik** dengan checklist (bagian 7).

---

## 2. Piramida Tes

```mermaid
flowchart TB
    M["Uji manual perangkat fisik + UAT owner<br/>(checklist, tiap sprint terkait & sebelum pilot/rilis)"]
    S["Script testing owner<br/>(Fase 2 QA)"]
    I["Integration test<br/>(alur ujung-ke-ujung di emulator, mode pesawat)"]
    W["Widget test<br/>(layar & interaksi)"]
    U["Unit test domain & data<br/>(antrian, estimasi, harga, laporan, lisensi, migrasi)"]
    M --- S --- I --- W --- U
```

| Level | Pemilik | Kapan dijalankan | Alat |
|---|---|---|---|
| Unit — domain | Claude | Setiap perubahan kode | `flutter_test` / `dart test`, `Clock` palsu |
| Unit — data & migrasi | Claude | Setiap perubahan skema/DAO | Drift + database di memori |
| Widget | Claude | Setiap perubahan UI | `flutter_test` (widget), layanan platform palsu |
| Integration | Claude | Akhir setiap sprint | `integration_test` di emulator Android, mode pesawat |
| Script owner | Owner | Fase 2 QA, sebelum rilis | Alat milik owner |
| Perangkat fisik & UAT | Owner (Claude menyiapkan checklist) | Sprint 4, 5, 6, Fase 2, sebelum rilis | Checklist bagian 7 |

---

## 3. Cakupan per Area

| Area | Sumber kasus uji | Level | Target |
|---|---|---|---|
| Mesin antrian & estimasi | SPEC-Antrian **TC-01..TC-25** | Unit | **100% lulus** (syarat lulus Sprint 3) |
| Kalender operasional | SPEC 2.x (libur, jam tutup, menit operasional) | Unit | 100% lulus |
| Harga & kelas | RB-01, WF-01, contoh nota (Rp 108.150) | Unit | 100% lulus |
| Laporan | RB-15 (omzet vs uang masuk), B6 query | Unit + data | 100% lulus |
| Lisensi & aktivasi | LISENSI **LT-01..LT-17** | Unit (+ widget layar aktivasi) | 100% lulus |
| Nomor nota | P-02, A5.3 | Unit + data | Unik & berurutan, termasuk lintas hari |
| Backup & pulihkan | US-1201..1203 | Integration | Data pulih identik (jumlah & total sama) |
| Migrasi skema | ARSITEKTUR B8 | Data | Setiap versi N-1 → N lulus |
| Alur order → cuci → ambil | USERFLOW F02, F03, F06 | Widget + integration | Lulus di mode pesawat |
| Kriteria penerimaan story | PRD KP setiap US | Widget/integration/manual | Setiap KP terpetakan ke ≥ 1 tes atau item checklist |
| Kinerja | NFR-03, NFR-06, TC-22 | Integration + perangkat fisik | Lihat bagian 6 |
| Offline | NFR-01, ADR-07 | Integration + cek manifest | APK `prod` tanpa izin `INTERNET` |

**Target cakupan kode** (sebagai indikator, bukan tujuan): lapisan domain ≥ 90%, keseluruhan ≥ 70%.

---

## 4. Data & Lingkungan Uji

| Item | Rincian |
|---|---|
| **Setup S0 / S1** | Data dasar SPEC-Antrian 9.1 (3 mesin / 1 mesin, H = Senin 11 Jan 2027), tersedia sebagai *fixture* kode |
| **Data contoh build `dev`** | Profil "Laundry Contoh", 3 mesin, 30 pelanggan fiktif, 1 minggu order — untuk demo sprint & uji manual |
| **Data sintetis kinerja** | Generator: 10.000 pelanggan, 50.000 order (3 tahun), 200 siklus aktif |
| **Kunci lisensi uji** | Pasangan kunci khusus `dev`; kode uji dibuat otomatis. Build `prod` menolak kode uji (LT-09) |
| **Emulator** | Android 8.0 (API 26) dan Android 14 (API 34), mode pesawat |
| **Perangkat fisik** | Lihat T-01 |
| **Printer** | Lihat T-02 |

Semua data uji **fiktif**; tidak memakai data pelanggan laundry asli. Data pilot asli tetap di HP outlet.

---

## 5. Kriteria Masuk & Keluar

### 5.1 Per Sprint (Definition of Done, WBS 6)

| Masuk | Keluar |
|---|---|
| Story sprint punya KP yang jelas di PRD | Semua tes otomatis lulus (`flutter analyze` tanpa galat, semua tes hijau) |
| Spesifikasi terkait disetujui (mis. SPEC-Antrian sebelum Sprint 3) | KP setiap story terpetakan ke tes atau checklist |
| | Tidak ada bug **Kritis/Tinggi** terbuka |
| | Demo sprint diterima owner |

### 5.2 Per Milestone

| Milestone | Syarat pengujian |
|---|---|
| M2 MVP (29 Jan) | Semua unit/widget/integration lulus; TC-01..25 & LT-01..15 lulus; checklist perangkat Sprint 4–6 lulus |
| M3 RC1 (12 Feb) | **Script owner lulus**; checklist perangkat lengkap lulus; uji kinerja lulus; 0 bug Kritis/Tinggi; UAT owner ditandatangani |
| M4 Pilot (9 Apr) | Tidak ada kehilangan data selama pilot; ≥ 90% order selesai sesuai estimasi; semua bug Kritis dari pilot ditutup |
| M5 Go/No-Go (16 Apr) | Regresi penuh (otomatis + script owner) lulus di build rilis; LT-16, LT-17 (BeresIn Penerbit) lulus; cek manifest tanpa `INTERNET` |

---

## 6. Uji Kinerja & Keandalan

| ID | Skenario | Target | Di mana |
|---|---|---|---|
| PF-01 | Hitung ulang antrian, 200 siklus aktif | ≤ 1 dtk | HP kelas bawah |
| PF-02 | Buka layar Order Baru | ≤ 2 dtk | HP kelas bawah |
| PF-03 | Cari pelanggan di 10.000 data | ≤ 1 dtk | HP kelas bawah |
| PF-04 | Laporan bulan berjalan dengan 50.000 order di database | ≤ 3 dtk | HP kelas bawah |
| PF-05 | Ukuran APK `prod` | ≤ 30 MB | Build |
| RL-01 | Tutup paksa aplikasi tepat saat menyimpan order | Order tersimpan utuh atau tidak sama sekali | Emulator + fisik |
| RL-02 | Baterai habis / HP mati saat siklus berjalan | Setelah HP hidup, notifikasi & papan mesin benar | Fisik |
| RL-03 | Backup 50.000 order lalu pulihkan di HP lain | Jumlah order, total uang, siklus identik | Fisik |

---

## 7. Checklist Uji Perangkat Fisik (Owner)

Disiapkan Claude sebagai daftar centang per sprint; owner mengisi hasil (✓/✗ + catatan/foto).

| ID | Item | Sprint |
|---|---|---|
| DV-01 | Notifikasi *mesin selesai* muncul tepat waktu (±1 menit) saat aplikasi ditutup | 4 |
| DV-02 | Notifikasi tetap muncul setelah HP **restart** di tengah siklus | 4 |
| DV-03 | Notifikasi pengingat +10 menit bila belum ditekan Selesai | 4 |
| DV-04 | Panduan penghemat baterai membuka pengaturan yang benar di merek HP uji | 4 |
| DV-05 | Sambung printer, tes cetak 58 mm (dan 80 mm bila ada) | 5 |
| DV-06 | Nota terima, label, nota pengambilan terbaca jelas; huruf kapital tebal | 5 |
| DV-07 | Printer mati/di luar jangkauan → order tetap tersimpan, cetak ulang berhasil | 5 |
| DV-08 | Aktivasi dengan **tempel dari email** di aplikasi email HP | 6 |
| DV-09 | Backup → bagikan ke Google Drive/WhatsApp → pulihkan di HP lain | 6 |
| DV-10 | Seluruh alur order → cuci → ambil dalam **mode pesawat** | 6 |
| DV-11 | Waktu input 1 order (pelanggan lama, lunas tunai pas) ≤ 60 dtk | 6 |
| DV-12 | Terbaca di bawah cahaya terang (meja kasir) | 6 |

---

## 8. Penanganan Bug

| Tingkat | Definisi | Contoh | Target perbaikan |
|---|---|---|---|
| **Kritis** | Data hilang/rusak, aplikasi tidak bisa dipakai, uang salah hitung | Total nota salah; order hilang setelah tutup paksa | Sebelum sprint/rilis berikutnya; saat pilot ≤ 1 hari |
| **Tinggi** | Fitur utama gagal, ada cara memutar | Estimasi salah di kasus libur; printer gagal di 1 merek | Sprint berjalan; saat pilot ≤ 1 minggu |
| **Sedang** | Fitur pendukung salah atau mengganggu | Filter laporan tidak tersimpan | Sprint berikutnya |
| **Rendah** | Tampilan/teks | Salah ketik, rata teks | Bila sempat |

- Bug dicatat di satu daftar (`BUGS.md` di repositori): ID, tingkat, langkah ulang, foto/tangkapan layar, status.
- **Setiap bug Kritis/Tinggi yang diperbaiki wajib mendapat tes otomatis baru** agar tidak terulang (tes regresi).

---

## 9. Persiapan untuk Script Testing Owner (Fase 2)

- Setiap tombol, kolom isian, dan kartu penting diberi **ID elemen stabil** dengan pola `layar.elemen`, mis. `order_baru.berat`, `pembayaran.lunas_tunai_pas`, `papan_mesin.mesin_a.mulai`. Daftar lengkap disertakan sebagai lampiran sebelum 1 Feb 2027.
- Build `dev` menyediakan **data contoh** dan **jam yang bisa diatur** (menu tersembunyi) agar script owner bisa menguji skenario waktu (mis. lewat jam tutup) tanpa menunggu.
- Owner membagikan script & cara menjalankannya paling lambat **1 Feb 2027** (WBS 7 dependensi).

---

## 10. Keputusan (disetujui owner 7 Des 2026)

| ID | Pertanyaan | Keputusan |
|---|---|---|
| T-01 | HP Android untuk uji fisik? | **Minimal 1 HP kelas bawah (RAM 2–3 GB) + HP outlet pilot**; idealnya 1 merek yang agresif menghemat baterai. Merek & tipe dicatat owner sebelum Sprint 4 (11 Jan 2027) |
| T-02 | Printer Bluetooth untuk uji? | **Minimal 1 printer 58 mm sebelum Sprint 5 (18 Jan 2027)**; 3–5 merek untuk Fase 2 (WBS 8.4) |
| T-03 | Git + pemeriksaan otomatis (CI)? | **Ya**: repositori Git privat; CI menjalankan analyze & semua tes otomatis di setiap perubahan |

---

## 11. Riwayat Perubahan

| Versi | Tanggal | Perubahan |
|---|---|---|
| 0.1 | 7 Des 2026 | Draft awal: prinsip, piramida tes, cakupan per area, data & lingkungan, kriteria masuk/keluar, kinerja & keandalan, checklist perangkat fisik, penanganan bug, persiapan script owner, 3 pertanyaan terbuka |
| 0.2 | 7 Des 2026 | T-01..T-03 disetujui: perangkat & printer uji minimal, Git privat + CI |
