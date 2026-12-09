# Spesifikasi Mesin Antrian & Estimasi
# BeresIn Laundry v1

| Item | Keterangan |
|---|---|
| Dokumen acuan | [BRD](BRD-BeresIn-Laundry.md) v0.7 (7.4, 7.7, 7.8, Bab 8) · [PRD](PRD-BeresIn-Laundry.md) v0.2 (E6) |
| Paket WBS | 2.6 Spesifikasi mesin antrian |
| Versi | 0.4 (Disetujui owner 6 Des 2026; Q-01..Q-05 diputuskan; diimplementasikan Sprint 3–4, 9 Des 2026) |
| Tanggal | 6 Desember 2026 |
| Dipakai oleh | WBS 5.2–5.5 (kode), 8.1 (unit test) |

Dokumen ini menjelaskan **bagaimana tepatnya** aplikasi menyusun antrian mesin cuci dan menghitung estimasi selesai. Bagian 9 berisi kasus uji dengan angka pasti; semua kasus itu menjadi unit test yang **wajib lulus** di Sprint 3.

---

## 1. Istilah

| Istilah | Arti |
|---|---|
| **Berat mesin** | Total berat order yang masuk mesin cuci: kiloan yang *pakai mesin* + (jumlah × bobot setara) layanan satuan yang *pakai mesin* |
| **Potongan** | Bagian berat yang dimasukkan ke siklus. Kiloan bisa dibagi bebas; item satuan **tidak bisa dibagi** (1 bed cover tidak bisa dipotong ke dua siklus) |
| **Siklus** | Satu putaran satu mesin berisi potongan dari **satu order** |
| **Status siklus** | `Rencana` (belum dimulai) → `Berjalan` → `Selesai`; atau `Dibatalkan` |
| **Waktu buka** | Rentang jam buka per hari, di luar hari libur |
| **Menit operasional** | Menit yang berada di dalam waktu buka |
| **Sekarang** | Jam HP saat perhitungan dijalankan, dibulatkan ke menit |
| **Estimasi nota** | Estimasi selesai yang tercetak di nota; tidak pernah berubah otomatis |
| **Estimasi terkini** | Hasil hitung ulang terbaru |

---

## 2. Model Waktu (Kalender Operasional)

Semua perhitungan memakai resolusi **menit** dan zona waktu HP.

### 2.1 Data

- Jam buka–tutup per hari (Senin–Minggu); hari bisa ditandai *tutup*.
- Daftar tanggal libur khusus.
- **Hari libur** = hari yang ditandai tutup **atau** tanggal libur khusus.

### 2.2 Fungsi Dasar

| Fungsi | Perilaku |
|---|---|
| `bukaBerikutnya(t)` | Bila `t` di dalam waktu buka → `t`. Bila tidak → jam buka paling awal setelah `t` |
| `tambahMenitOperasional(t, m)` | Mulai dari `bukaBerikutnya(t)`, menghabiskan `m` menit **hanya di dalam waktu buka**; sisa menit saat jam tutup dilanjutkan pada jam buka berikutnya |
| `tambahJamKalenderTanpaLibur(t, h)` | Menambah `h` jam waktu kalender, tetapi **seluruh 24 jam hari libur dilewati** (tidak dihitung) |
| `waktuMulaiSah(t, durasi)` | Waktu mulai paling awal ≥ `t` yang memenuhi aturan 2.3 |

### 2.3 Aturan Siklus di Jam Tutup

Siklus **selalu dimulai di dalam waktu buka**. Batas selesainya mengikuti pengaturan owner:

| Aturan | Siklus boleh dimulai pada `t` bila |
|---|---|
| Harus selesai sebelum tutup | `t + durasi ≤ jamTutup(hari t)` |
| Boleh lewat maksimal X menit (bawaan X = 30) | `t + durasi ≤ jamTutup(hari t) + X` |
| Bebas | `t < jamTutup(hari t)` |

Bila tidak boleh, waktu mulai digeser ke `bukaBerikutnya(jamTutup(hari t))` dan diperiksa ulang.

---

## 3. Pembentukan Potongan (dari Order)

Untuk setiap order yang masih punya berat mesin yang **belum dimulai**:

1. Hitung **sisa berat mesin** = berat mesin order − total berat siklus `Berjalan`/`Selesai` milik order itu.
2. Uraikan sisa menjadi potongan:
   - Setiap **unit item satuan** yang pakai mesin = 1 potongan tak terbagi dengan berat = bobot setara. Pengecualian: layanan satuan yang *izinkan desimal* (mis. m²) diperlakukan **dapat dibagi** seperti kiloan.
   - Semua kiloan pakai mesin digabung menjadi 1 potongan **dapat dibagi**.
3. Validasi saat input order: bila ada potongan tak terbagi yang lebih berat dari **kapasitas mesin aktif terbesar**, order ditolak dengan pesan *"{item} ({bobot} kg) melebihi kapasitas mesin terbesar ({kapasitas} kg)."*

---

## 4. Urutan Antrian

### 4.1 Prioritas Efektif

```
prioritasEfektif(kelas) =
    kelas.prioritas           jika kelas.bolehMenyalip = Ya
    prioritasTerendah         jika kelas.bolehMenyalip = Tidak
```

`prioritasTerendah` = angka prioritas terbesar di antara kelas aktif. Artinya, kelas yang tidak boleh menyalip ikut antri **FIFO bersama kelas terbawah** (BRD RB-04).

### 4.2 Kunci Urut Order

Order diurutkan naik berdasarkan:

1. `posisiDarurat` — siklus yang dikembalikan karena mesin rusak (US-610) selalu paling depan.
2. `prioritasEfektif` kelas order (angka kecil dulu).
3. `urutManual` (bila owner memindahkan order di dalam kelasnya, lihat 7.2); bawaan = waktu order dibuat.
4. Waktu order dibuat.
5. No. nota (penentu terakhir agar hasil selalu sama).

Prioritas kelas **disalin ke order saat order dibuat** (RB-14: perubahan konfigurasi hanya berlaku untuk order baru).

### 4.3 Nomor Antrian

`No. antrian` order = posisi order tersebut (mulai 1) di daftar order yang masih punya siklus `Rencana`, sesuai kunci urut 4.2. Order yang seluruh siklusnya sudah berjalan menampilkan *"Sedang dicuci"*.

---

## 5. Algoritma Penjadwalan

### 5.1 Kapan Dijalankan

Penjadwalan dihitung ulang penuh setiap kali:

- order dibuat, diubah, dibatalkan, atau diambil sebelum selesai;
- siklus dimulai, diselesaikan, atau dibatalkan;
- status mesin berubah atau data mesin diubah;
- jam operasional, libur, atau aturan jam tutup diubah;
- aplikasi dibuka, dan setiap **5 menit** selama aplikasi terbuka (menangani siklus yang terlambat dimulai/diselesaikan).

Pratinjau order baru (US-607) menjalankan algoritma yang sama pada salinan data **tanpa menyimpan**.

### 5.2 Langkah

```
fungsi jadwalkan(sekarang):
  # 1. Waktu kosong setiap mesin aktif
  untuk setiap mesin aktif M:
      jika M punya siklus Berjalan S:
          M.kosong = max(S.mulaiAktual + M.durasi, sekarang)   # siklus lewat waktu dianggap selesai "sekarang"
      selain itu:
          M.kosong = sekarang

  # 2. Hapus semua siklus Rencana lama (akan dibentuk ulang)

  # 3. Proses order sesuai kunci urut 4.2
  untuk setiap order O (sisa berat mesin > 0), urut 4.2:
      potongan = uraikan(O)                                  # bagian 3
      selama potongan tidak kosong:
          kandidat = mesin aktif yang bisa memuat minimal satu potongan tersisa
                     (potongan dapat-dibagi selalu muat; hormati kunci mesin 7.2)
          untuk setiap M di kandidat:
              M.mulaiCalon = waktuMulaiSah(max(M.kosong, sekarang), M.durasi)   # 2.3
          M* = kandidat dengan mulaiCalon paling awal;
               bila seri → nomor urut mesin terkecil
          isi = isiSiklus(potongan, M*.kapasitas)            # 5.3
          buat Siklus(Rencana, order O, mesin M*, berat isi,
                      mulai = M*.mulaiCalon,
                      selesai = M*.mulaiCalon + M*.durasi)
          M*.kosong = selesai siklus tersebut
          kurangi potongan dengan isi

  # 4. Hitung estimasi semua order aktif (bagian 6)
```

Catatan:
- **Siklus Berjalan tidak pernah dipindah atau dihentikan** oleh algoritma (RB-05).
- Siklus dari satu order boleh berjalan paralel di beberapa mesin (BR-QUE-05).
- Batas horizon perhitungan **dapat diatur owner** (pengaturan `horizonAntrianHari`, bawaan **60 hari**, rentang 7–180). Bila terlampaui, pratinjau menampilkan *"Antrian melebihi {N} hari"* dan order tetap bisa disimpan dengan estimasi = estimasi janji.

### 5.3 Mengisi Satu Siklus (`isiSiklus`)

Untuk kapasitas `K`:

1. Masukkan potongan **tak terbagi** dari yang terberat (*first-fit decreasing*) selama total ≤ `K`.
2. Isi sisa ruang dengan potongan **dapat dibagi** sebanyak mungkin.
3. Hasil = daftar isi dan total beratnya.

Bila hanya tersisa potongan tak terbagi yang **tidak muat** di sebuah mesin, mesin itu tidak menjadi kandidat (langkah 3 di 5.2) dan dipilih mesin lain yang muat.

---

## 6. Perhitungan Estimasi

Untuk setiap order aktif (belum *Siap Diambil*, *Selesai*, atau *Dibatalkan*):

```
selesaiCuci =
    jika order punya berat mesin > 0:
        waktu selesai siklus terakhir (Rencana atau Berjalan),
        atau waktu selesai aktual terakhir bila semua siklus Selesai
    selain itu:
        waktu order dibuat

pascaCuci = durasi pasca-cuci terlama di antara layanan order, untuk kelas order

estimasiAntrian = tambahMenitOperasional(selesaiCuci, pascaCuci)
estimasiJanji   = bukaBerikutnya(tambahJamKalenderTanpaLibur(waktuOrderDibuat, kelas.janjiMinimum))
estimasiTerkini = max(estimasiAntrian, estimasiJanji)
```

- Saat order **pertama kali disimpan**: `estimasiNota = estimasiTerkini` (atau nilai manual owner yang lebih lambat, P-06).
- **Berisiko Terlambat** = `estimasiTerkini > estimasiNota`.
- **Terlambat** = `sekarang > estimasiNota` dan status belum *Siap Diambil*.
- Peringatan **antrian penuh** saat pratinjau (US-607) muncul bila `estimasiAntrian > estimasiJanji`.

---

## 7. Kejadian Khusus

### 7.1 Tombol di Papan Mesin

| Aksi | Efek |
|---|---|
| **Mulai** siklus | Siklus → `Berjalan`, `mulaiAktual = sekarang`, jadwalkan notifikasi pada `sekarang + durasi`. Owner boleh memulai siklus lain dari antrian; siklus yang dipilih dipindah ke mesin ini bila muat |
| **Selesai** siklus | Siklus → `Selesai`, `selesaiAktual = sekarang`. Bila tidak ada lagi siklus `Rencana`/`Berjalan` di order → status order *Diproses* |
| Siklus melewati waktu selesai dan belum ditekan **Selesai** | Notifikasi pengingat **10 menit** setelah waktu selesai: *"Mesin {nama} sudah selesai. Tekan Selesai agar antrian akurat."* (Q-05) |
| Mesin ditandai **Rusak/Perawatan** saat ada siklus berjalan | Siklus → `Dibatalkan`; beratnya kembali menjadi sisa berat order dan diberi `posisiDarurat` (paling depan antrian). Hitung ulang |
| Mesin kembali **Aktif** | Hitung ulang |

### 7.2 Atur Antrian Manual (US-612, prioritas S)

- **Naik/turun** hanya di antara order **dengan prioritas efektif yang sama** (lihat Q-01). Mengubah `urutManual`.
- **Kunci ke mesin**: siklus berikutnya dari order tersebut hanya boleh ditempatkan di mesin pilihan owner. Bila mesin itu tidak aktif, kunci dilepas otomatis dan owner diberi tahu.

### 7.3 Perubahan Order

| Kejadian | Efek |
|---|---|
| Berat/layanan diubah | Sisa berat dihitung ulang; bila berat baru ≤ berat yang sudah dicuci, siklus `Rencana` dihapus dan tidak ada siklus baru |
| Order dibatalkan | Siklus `Rencana` dihapus. Siklus `Berjalan` harus diselesaikan/dibatalkan dulu di papan mesin |
| Diambil sebelum siap (US-804) | Siklus `Rencana` dihapus; siklus `Berjalan` tetap sampai owner menekan Selesai |

### 7.4 Tidak Ada Mesin Aktif

Pratinjau menampilkan *"Tidak ada mesin aktif"*. Order tetap bisa disimpan; `estimasiNota = estimasiJanji` dan order langsung ditandai *Berisiko Terlambat* sampai ada mesin aktif.

---

## 8. Kapasitas Harian

```
siklusPerMesin(hari, M) =
    Harus selesai : floor(menitBuka / M.durasi)
    Toleransi X   : floor((menitBuka + X) / M.durasi)
    Bebas         : ceil(menitBuka / M.durasi)

kuotaHarian(hari) = Σ siklusPerMesin untuk mesin aktif
terpakai(hari)    = jumlah siklus (Rencana, Berjalan, Selesai) yang dimulai pada hari itu
```

> **Koreksi untuk BRD RB-08:** contoh *42 siklus/hari* di BRD (3 mesin × 50 menit, buka 720 menit) hanya benar untuk aturan *Harus selesai sebelum tutup*. Dengan aturan bawaan (toleransi 30 menit) hasilnya 3 × floor(750/50) = **45 siklus/hari**. BRD akan diperbarui setelah spesifikasi ini disetujui (Q-03).

---

## 9. Kasus Uji (Wajib Lulus)

### 9.1 Data Dasar

**Setup S0**
- Buka setiap hari 08.00–20.00, tanpa libur kecuali disebut.
- Mesin A 8 kg / 50 mnt, B 8 kg / 50 mnt, C 10 kg / 60 mnt (urutan A, B, C).
- Kelas bawaan: Kilat (1, 6 jam, menyalip), Express (2, 24 jam, menyalip), Reguler (3, 48 jam).
- Durasi pasca-cuci: Cuci Setrika — Reguler 8 jam, Express 3 jam, Kilat 2 jam; Setrika Saja — Reguler 6 jam.
- Aturan jam tutup: toleransi 30 menit.
- **H = Senin, 11 Januari 2027.** Kecuali disebut, owner menekan *Mulai* tepat pada waktu rencana.

**Setup S1** = S0 tetapi **hanya Mesin A**.

### 9.2 Daftar Kasus

| ID | Skenario | Langkah | Hasil yang diharapkan |
|---|---|---|---|
| TC-01 | Contoh 1 BRD (antrian lancar) | S0. H 08.10 #1 Reg 12 kg; 08.20 #2 Reg 9 kg; 08.30 #3 Reg 5 kg; 08.40 #4 Exp 6 kg | #1: A 08.10–09.00 (8 kg), B 08.10–09.00 (4 kg); antrian H 17.00; **nota Rab 13 Jan 08.10**. #2: C 08.20–09.20; nota Rab 08.20. #4: A 09.00–09.50; antrian H 12.50; **nota Sel 12 Jan 08.40**. #3 setelah hitung ulang: B 09.00–09.50; antrian H 17.50; nota Rab 08.30 (tidak berubah) |
| TC-02 | Contoh 2 BRD (antrian penuh) | S0. Antrian disiapkan sehingga mesin pertama kosong pada H+2 13.00. H 15.00 #50 Reg 7 kg | #50: siklus H+2 13.00–13.50; antrian = 13.50 + 8 jam operasional → **H+3 09.50**; janji H+2 15.00; **nota H+3 09.50**; peringatan antrian penuh tampil |
| TC-03 | Pemecahan mesin berbeda kapasitas | S0 semua kosong. H 08.00 #1 Reg 20 kg | A 08.00–08.50 (8), B 08.00–08.50 (8), C 08.00–09.00 (4); antrian H 17.00 |
| TC-04 | Express menyalip | S1. 08.00 #1 Reg 8 kg (berjalan 08.00–08.50); 08.05 #2 Reg 8 kg; 08.10 #3 Exp 8 kg | #3: 08.50–09.40; #2: 09.40–10.30 |
| TC-05 | Kelas tidak boleh menyalip | Sama dengan TC-04, tetapi Express *boleh menyalip = Tidak* | #2: 08.50–09.40; #3: 09.40–10.30 |
| TC-06 | Siklus berjalan tidak disela | S1. 08.00 #1 Reg 8 kg berjalan; 08.10 #2 **Kilat** 8 kg | #1 tetap 08.00–08.50; #2 08.50–09.40 |
| TC-07 | Jam tutup: harus selesai | S1, aturan *harus selesai*. 19.15 #1 Reg 8 kg | Siklus H+1 08.00–08.50 |
| TC-08 | Jam tutup: toleransi 30 | S1 (bawaan). 19.15 #1 Reg 8 kg | Siklus H 19.15–20.05. Antrian: 8 jam mulai H+1 08.00 → H+1 16.00. Janji H+2 19.15 → **nota H+2 19.15** |
| TC-09 | Jam tutup: toleransi terlampaui | S1 (bawaan). 19.45 #1 Reg 8 kg | 19.45 + 50 = 20.35 > 20.30 → siklus H+1 08.00–08.50 |
| TC-10 | Jam tutup: bebas | S1, aturan *bebas*. 19.45 #1 Reg 8 kg | Siklus H 19.45–20.35 |
| TC-11 | Janji melewati hari libur | S0, Minggu libur. **Sab 16 Jan 2027 10.00** #1 Reg 3 kg | Siklus Sab 10.00–10.50, antrian Sab 18.50. Janji = Sel 19 Jan 10.00 (Sab 14 jam + Minggu dilewati + Sen 24 jam + Sel 10 jam). **Nota Sel 19 Jan 10.00** |
| TC-12 | Janji jatuh saat tutup | S0. H 16.00 #1 **Kilat** 3 kg | Antrian: 16.00–16.50 + 2 jam = H 18.50. Janji 22.00 → digeser ke H+1 08.00. **Nota H+1 08.00** |
| TC-13 | Item satuan tidak terbagi | S0 kosong. H 08.00 #1 Reg: 2 × bed cover queen (5 kg) + 4 kg kiloan (total 14 kg) | A 08.00–08.50: 1 bed cover + 3 kg; B 08.00–08.50: 1 bed cover + 1 kg |
| TC-14 | Item melebihi kapasitas | S1 (A 8 kg). Order berisi 1 item bobot 9 kg | Order ditolak dengan pesan kapasitas (bagian 3) |
| TC-15 | Order tanpa mesin | S0. H 10.00 #1 *Setrika Saja* Reg 5 kg | Tidak masuk antrian, status *Diproses*; antrian H 16.00; janji H+2 10.00 → **nota H+2 10.00** |
| TC-16 | Owner terlambat menekan Mulai | S1. Rencana #1 08.00–08.50, #2 08.50–09.40. Pada 08.20 #1 belum dimulai | Hitung ulang: #1 08.20–09.10; #2 09.10–10.00 |
| TC-17 | Siklus lewat waktu belum ditekan Selesai | S1. #1 berjalan sejak 08.00, sekarang 09.05, belum ditekan Selesai; #2 menunggu | A dianggap kosong 09.05; #2 09.05–09.55 |
| TC-18 | Mesin rusak di tengah siklus | S0. 08.00 #1 Reg 8 kg berjalan di A; #2 Reg 8 kg berjalan di B 08.00–08.50; 08.30 A ditandai Rusak | Siklus #1 dibatalkan, kembali paling depan; ditempatkan di C 08.30–09.30 |
| TC-19 | Berisiko Terlambat | S1. #1 Reg 8 kg tersimpan; lalu order Kilat masuk sampai antrian #1 terdorong melewati estimasi nota | #1 bertanda *Berisiko Terlambat*; nota tidak berubah. Setelah order Kilat dibatalkan dan estimasi kembali ≤ nota, tanda hilang |
| TC-20 | Tidak ada mesin aktif | S0, semua mesin Rusak. H 10.00 #1 Reg 5 kg | Pratinjau "Tidak ada mesin aktif"; nota = janji H+2 10.00; order bertanda *Berisiko Terlambat* |
| TC-21 | Kuota harian | S0 dengan ketiga aturan jam tutup | Lihat tabel di bawah |
| TC-22 | Kinerja | 200 siklus Rencana, 3 mesin | Hitung ulang ≤ 1 detik di HP uji kelas bawah |
| TC-23 | Hasil selalu sama | Data sama dijadwalkan 2× | Output identik (urutan, mesin, jam) |

**TC-21 — kuota harian S0** (buka 720 menit; A, B 50 menit; C 60 menit):

| Aturan | A | B | C | Total |
|---|---|---|---|---|
| Harus selesai | floor(720/50) = 14 | 14 | floor(720/60) = 12 | **40** |
| Toleransi 30 | floor(750/50) = 15 | 15 | floor(750/60) = 12 | **42** |
| Bebas | ceil(720/50) = 15 | 15 | ceil(720/60) = 12 | **42** |

---

## 10. Kebutuhan Data (tambahan untuk model data WBS 2.5)

| Entitas | Field tambahan untuk antrian |
|---|---|
| Order | prioritasKelasSaatDibuat, bolehMenyalipSaatDibuat, janjiMinimumSaatDibuat, pascaCuciSaatDibuat, urutManual, kunciMesin, estimasiNota, estimasiTerkini, berisikoTerlambat |
| Siklus | status, mesin, berat, isi (daftar potongan), mulaiRencana, selesaiRencana, mulaiAktual, selesaiAktual, posisiDarurat |
| Mesin | urutan, kapasitas, durasi, status |
| Pengaturan | jamBuka per hari, libur, aturanJamTutup, toleransiMenit, horizonAntrianHari |

Siklus `Rencana` disimpan sebagai hasil terakhir agar layar cepat dibuka, tetapi **selalu dibentuk ulang** pada setiap penjadwalan.

---

## 11. Keputusan (disetujui owner 6 Des 2026)

| ID | Pertanyaan | Keputusan |
|---|---|---|
| Q-01 | Bolehkah owner memindahkan order melewati kelas lain secara manual? | **Tidak.** Hanya di dalam kelas yang sama; untuk mempercepat, ganti kelas order |
| Q-02 | Sisa berat kecil masuk ke mesin paling cepat kosong atau terkecil yang muat? | **Paling cepat kosong**; seri → nomor urut terkecil |
| Q-03 | Contoh kuota di BRD RB-08 dikoreksi mengikuti aturan jam tutup? | **Ya** (BRD diperbarui) |
| Q-04 | Batas horizon antrian? | **Dapat diatur owner**, bawaan 60 hari, rentang 7–180 hari (5.2) |
| Q-05 | Pengingat siklus lewat waktu yang belum ditekan Selesai? | **Ya**, 10 menit setelah waktu selesai (7.1) |

Tambahan kasus uji:

| ID | Skenario | Langkah | Hasil yang diharapkan |
|---|---|---|---|
| TC-24 | Horizon dapat diatur | S1, horizon diatur 7 hari; antrian sudah penuh sampai H+8 | Pratinjau order baru menampilkan *"Antrian melebihi 7 hari"*; nota = estimasi janji |
| TC-25 | Pengingat siklus lewat waktu | S1. #1 berjalan 08.00–08.50, belum ditekan Selesai | Notifikasi pengingat muncul 09.00 (±1 menit), tanpa internet |

---

## 11a. Catatan Implementasi (Sprint 3–4)

Kode: `beresin_laundry/lib/domain/antrian/` (`PenjadwalAntrian`), tes `test/domain/antrian/penjadwal_antrian_test.dart`. **TC-01..TC-25 lulus dengan angka yang sama persis** (TC-24 Sprint 3; TC-25 pengingat notifikasi Sprint 4 di `lib/domain/notifikasi/rencana_notifikasi.dart`).

Perilaku tepi yang tidak tertulis eksplisit di atas, diterapkan sebagai berikut:

| Kasus | Perilaku |
|---|---|
| Siklus berikutnya akan mulai melewati horizon (5.2) | Siklus itu dan sisanya tidak direncanakan; estimasi = estimasi janji; order ditandai *Berisiko Terlambat* (sama seperti 7.4) |
| Sisa item tak terbagi lebih berat dari semua mesin **aktif** (mis. mesin besar sedang rusak) | Diperlakukan seperti 7.4 *Tidak ada mesin aktif* untuk order itu; order lain tetap dijadwalkan |
| Status order otomatis | Ada siklus Berjalan → *Dicuci*; masih ada sisa berat → *Antri*; semua siklus Selesai → *Diproses* (US-609 KP4) |
| Posisi darurat (7.1) | Berlaku sampai salah satu siklus order itu dimulai lagi sesudah pembatalan |
| Durasi mesin tidak pernah muat dalam jam buka (mis. 13 jam, aturan *harus selesai*) | Mesin itu dilewati saat penempatan |
| Pengingat mesin kosong (BR-BRD-07, US-614) | Dihitung dari waktu mesin kosong **dan** sudah ada cucian menunggu (yang paling akhir dari: siklus terakhir selesai, order antrian tertua dibuat, mesin diaktifkan). Pengingat pertama 10 menit jam buka sesudahnya, lalu tiap 30 menit jam buka; tidak sebelum siklus antrian pertama boleh mulai (aturan jam tutup). Disiapkan 4 pengingat ke depan dan diperbarui setiap papan berubah / 5 menit |
| Notifikasi (US-611, TC-25) | Selesai = mulai aktual + durasi mesin; pengingat = 10 menit sesudahnya. Disusun ulang setiap kejadian dengan id stabil sehingga tidak muncul dua kali; tekan Selesai membatalkan pengingat |
| Naik/turun antrian (7.2) | Hanya di antara order yang masih menunggu dengan prioritas efektif dan status darurat yang sama; order paling depan di kelasnya tidak bisa dinaikkan (pesan: ganti kelas order, Q-01) |

---

## 12. Riwayat Perubahan

| Versi | Tanggal | Perubahan |
|---|---|---|
| 0.1 | 6 Des 2026 | Draft awal: model waktu, potongan tak terbagi, urutan & penempatan, estimasi, kejadian khusus, kapasitas, 23 kasus uji, 5 pertanyaan terbuka |
| 0.2 | 6 Des 2026 | Q-01..Q-05 disetujui; horizon antrian dapat diatur owner (bawaan 60 hari); pengingat siklus lewat waktu; tambah TC-24, TC-25 |
| 0.3 | 9 Des 2026 | Sprint 3: diimplementasikan; TC-01..TC-24 lulus sebagai unit test, TC-25 di Sprint 4. Tambah 11a Catatan Implementasi (perilaku tepi horizon, mesin tidak muat, status order otomatis) |
| 0.4 | 9 Des 2026 | Sprint 4: TC-25 lulus sebagai unit test (seluruh TC-01..TC-25 lulus); 11a ditambah aturan pengingat mesin kosong, penyusunan notifikasi, dan naik/turun antrian |
