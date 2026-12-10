# Desain Lisensi & Aktivasi Offline
# BeresIn Laundry v1

| Item | Keterangan |
|---|---|
| Dokumen acuan | [BRD](BRD-BeresIn-Laundry.md) v0.8 (7.1, 7.16, 7.17) · [PRD](PRD-BeresIn-Laundry.md) v0.4 (E1) · [ARSITEKTUR](ARSITEKTUR-BeresIn-Laundry.md) v0.2 (A6) |
| Paket WBS | 2.7 Desain lisensi & aktivasi offline · dasar untuk 7.1–7.5 |
| Versi | 0.3 (9 Des 2026, Sprint 6) |
| Tanggal | 6 Desember 2026 |

---

## 1. Tujuan & Batasan

| Tujuan | Cara |
|---|---|
| Aplikasi aktif **tanpa internet** | Kode diverifikasi di HP dengan kunci publik yang tertanam di aplikasi |
| Kode **hanya berlaku di 1 HP** | Kode ditandatangani untuk pasangan No. Lisensi + ID Perangkat |
| Kode **tidak bisa dibuat orang lain** | Hanya BeresIn Penerbit yang memegang kunci rahasia |
| **Pindah HP berbayar** dapat ditegakkan | HP baru = ID Perangkat baru = butuh kode baru dari BeresIn |
| **Versi mayor berbayar** | Kode menyebut versi mayor; APK v2 menolak kode v1 |

**Batasan yang diterima (jujur):**
1. Karena offline, kode di **HP lama tidak bisa dicabut** setelah pindah HP. HP lama tetap jalan selama tidak di-reset. Dikendalikan lewat syarat lisensi, bukan teknis.
2. APK bisa dimodifikasi oleh orang yang sangat paham teknis untuk melewati pengecekan. Tidak ada perlindungan offline yang 100%; mitigasi di bagian 8 cukup untuk produk harga Rp 100–250 rb.

---

## 2. Tiga Kode yang Terlibat

| Kode | Contoh | Dibuat oleh | Isi |
|---|---|---|---|
| **ID Perangkat** | `BRS-7K2Q-9XM4-PL3D` | Aplikasi | Sidik jari HP (bagian 3) |
| **No. Lisensi** | `BL-4QZ7M-8KD2Z` | BeresIn Penerbit, saat pembelian | Nomor acak + huruf cek |
| **Kode Aktivasi** | `7K2QA 9TXMD …` (107 karakter) | BeresIn Penerbit, setelah pembeli mengirim ID Perangkat | Tanda tangan digital |

Semua kode memakai alfabet **Crockford Base32** (`0–9`, `A–Z` tanpa `I L O U`). Saat diketik, huruf `O`→`0`, `I`/`L`→`1`, huruf kecil→kapital, spasi & tanda hubung diabaikan. Ini mencegah salah baca angka 0 dan huruf O.

---

## 3. ID Perangkat

```
sumber    = Android ID aplikasi (Settings.Secure.ANDROID_ID)
hash      = SHA-256("beresin-perangkat|" + sumber)
data      = 55 bit pertama hash        → 11 karakter Base32
cek       = (jumlah nilai 11 karakter) mod 32 → 1 karakter
ID        = "BRS-" + 12 karakter, dikelompokkan 4-4-4
```

| Sifat Android ID (Android 8+) | Dampak |
|---|---|
| Tetap saat aplikasi di-update atau di-install ulang **dengan kunci tanda tangan APK yang sama** | Aktivasi tidak hilang saat update / install ulang (BR-LIC-05) |
| Berubah saat **reset pabrik** | Butuh kode baru → kebijakan reset gratis 1× (BR-SAL-11) |
| Berubah bila **kunci tanda tangan APK berganti** | **Semua pembeli** butuh kode baru → kunci APK tidak boleh pernah diganti/hilang (PR-07) |

Huruf cek membuat BeresIn Penerbit langsung menolak ID yang salah ketik sebelum kode dibuat.

---

## 4. No. Lisensi

```
acak  = 9 karakter Base32 acak kriptografis (45 bit)
cek   = 1 karakter (algoritma sama dengan ID Perangkat)
No.   = "BL-" + 5 karakter + "-" + 5 karakter      → BL-4QZ7M-8KD2Z
```

Dibuat satu kali per pembelian lisensi dan dicatat di register (bagian 6).

---

## 5. Kode Aktivasi

### 5.1 Isi yang Ditandatangani

```
pesan = "BERESIN|v{versiMayor}|{NoLisensi}|{IDPerangkat}"
contoh: "BERESIN|v1|BL-4QZ7M-8KD2Z|BRS-7K2Q-9XM4-PL3D"
```

- Algoritma tanda tangan: **Ed25519** (tanda tangan 64 byte).
- Kunci rahasia hanya ada di BeresIn Penerbit; aplikasi hanya membawa **kunci publik**.
- Build `dev` memakai pasangan kunci uji terpisah; kunci uji **tidak pernah** diterima build `prod`.

### 5.2 Format

```
tag   = 4 karakter pertama ID Perangkat (tanpa "BRS-")
kode  = tag + Base32(tanda tangan 64 byte)      → 4 + 103 = 107 karakter
tampil dikelompokkan per 5 karakter
```

`tag` dipakai aplikasi untuk membedakan pesan galat:

| Kondisi | Pesan di aplikasi |
|---|---|
| Format/huruf cek No. Lisensi salah | *"No. Lisensi tidak valid. Periksa kembali dari email."* |
| `tag` ≠ 4 karakter ID HP ini | *"Kode aktivasi ini bukan untuk HP ini. Pastikan ID Perangkat yang dikirim sudah benar."* |
| `tag` cocok tetapi tanda tangan gagal | *"Kode aktivasi tidak valid."* |
| Versi mayor di APK ≠ versi kode (tanda tangan gagal untuk v-APK tetapi lolos untuk v sebelumnya) | *"Kode ini untuk BeresIn v1. Versi ini membutuhkan kode upgrade v2."* |

### 5.3 Cara Memasukkan

Kode 107 karakter **tidak untuk diketik manual**. Dua cara yang didukung:

| Cara | Rincian | Prioritas |
|---|---|---|
| **Tempel dari email** | Email #2 berisi satu blok teks. Owner menyalin seluruh blok, aplikasi menekan **Tempel** dan otomatis mengisi No. Lisensi & Kode | M |
| **Pindai QR** | Email #2 juga berisi gambar QR. Berguna bila email dibuka di laptop/HP lain | S (lihat L-02) |

Blok teks di email:

```
=== AKTIVASI BERESIN ===
Lisensi : BL-4QZ7M-8KD2Z
Perangkat: BRS-7K2Q-9XM4-PL3D
Kode    : 7K2QA 9TXMD … (dipotong; 4 karakter awal = tag ID Perangkat)
========================
```

Pengurai di aplikasi mencari baris `Lisensi` dan `Kode`, sehingga teks pembuka/penutup email yang ikut tersalin tidak mengganggu.

### 5.4 Verifikasi di Aplikasi

```
fungsi verifikasi(noLisensi, kode):
  normalisasi keduanya (2)
  cek huruf cek noLisensi                         → gagal: "No. Lisensi tidak valid"
  tag, ttd = kode[0..4], decodeBase32(kode[4..])
  jika panjang ttd ≠ 64 byte                      → "Kode tidak valid"
  jika tag ≠ idPerangkatSaya[0..4]                → "bukan untuk HP ini"
  pesan = "BERESIN|v{MAYOR_APK}|{noLisensi}|{idPerangkatSaya}"
  jika Ed25519.verify(kunciPublik, pesan, ttd)    → AKTIF
  jika MAYOR_APK > 1 dan lolos untuk v{MAYOR_APK-1} → "butuh kode upgrade"
  selain itu                                      → "Kode tidak valid"
```

- Setelah aktif, No. Lisensi & Kode disimpan di tabel `lisensi` dan **diverifikasi ulang setiap aplikasi dibuka** (cepat, < 10 ms).
- Batas percobaan: 5× gagal → jeda 1 menit (US-102).
- Fungsi yang sama dipakai untuk **Lupa PIN** (P-07): owner memasukkan No. Lisensi + Kode, aplikasi memverifikasi dengan ID HP ini.

---

## 6. BeresIn Penerbit — Aplikasi Pembuat Lisensi (internal)

### 6.1 Bentuk (keputusan L-01: Opsi C)

**Aplikasi Android terpisah** bernama *BeresIn Penerbit*, dibuat dengan Flutter dan memakai ulang modul lisensi aplikasi utama. Aplikasi ini:

- **hanya dipasang di HP owner**, tidak pernah dijual atau dibagikan;
- satu-satunya tempat **kunci rahasia** berada (aplikasi BeresIn Laundry hanya membawa kunci publik);
- bekerja **offline**; email dikirim lewat menu bagikan Android ke aplikasi email owner;
- cocok dengan alur jualan owner yang dikerjakan dari HP (Shopee Seller → BeresIn Penerbit → aplikasi email).

Kode sumber: `apps/penerbit/` di repositori yang sama dengan aplikasi utama; paket lisensi bersama di `packages/lisensi/`.

### 6.2 Layar & Menu

| Layar | Masukan | Hasil |
|---|---|---|
| **Masuk** | PIN aplikasi, lalu kata sandi kunci (sekali per sesi) | Akses ke menu |
| **1. Lisensi baru** | No. pesanan Shopee, email, produk (*Lisensi* / *Paket + Printer*) | No. Lisensi baru + tombol **Bagikan Email #1** |
| **2. Aktivasi** | No. Lisensi, ID Perangkat (tempel dari email pembeli), jenis (*baru* / *pindah HP* / *reset pabrik* / *upgrade*), no. pesanan pembayaran bila berbayar | Kode Aktivasi + tombol **Bagikan Email #2** (teks + gambar QR) |
| **3. Cari** | No. Lisensi / email / no. pesanan / ID Perangkat | Riwayat lengkap lisensi; aksi *kirim ulang kode* |
| **4. Update versi** | Versi & catatan perubahan | Teks email update + daftar email pembeli (salin) |
| **5. Backup & ekspor** | — | Backup terenkripsi (register + kunci terenkripsi) via menu bagikan; ekspor register ke CSV/Excel |

Tempel ID Perangkat dari email pembeli memakai pengurai yang sama dengan aplikasi utama, sehingga teks email lain yang ikut tersalin diabaikan.

### 6.3 Aturan yang Ditegakkan Alat

| Jenis aktivasi | Syarat sebelum kode dibuat |
|---|---|
| Baru | Lisensi belum pernah diaktivasi |
| Pindah HP | Wajib no. pesanan Shopee *Jasa Pindah Lisensi* yang belum pernah dipakai |
| Reset pabrik | Gratis bila belum pernah dipakai untuk lisensi ini; bila sudah → minta no. pesanan pindah HP |
| Upgrade versi mayor | Wajib no. pesanan *Upgrade BeresIn v2* |
| Semua | Huruf cek ID Perangkat & No. Lisensi valid; ID Perangkat sama dengan aktivasi terakhir → **kode yang sama dikirim ulang** (tanpa biaya) |

### 6.4 Register

Disimpan di database terenkripsi di dalam BeresIn Penerbit, dengan dua tabel berikut. Bisa **diekspor ke CSV/Excel** kapan saja (menu 5).

`register_lisensi`

| Kolom | Contoh (fiktif) |
|---|---|
| no_lisensi | BL-4QZ7M-8KD2Z |
| no_pesanan_shopee | 2701110ABCDEF |
| email | pembeli@contoh.id |
| produk | lisensi / paket_printer |
| tanggal_beli | 2027-04-20 |
| catatan | |

`register_aktivasi`

| Kolom | Contoh (fiktif) |
|---|---|
| no_lisensi | BL-4QZ7M-8KD2Z |
| id_perangkat | BRS-7K2Q-9XM4-PL3D |
| versi_mayor | 1 |
| jenis | baru / pindah / reset / upgrade |
| no_pesanan_bayar | (kosong untuk baru/reset gratis) |
| tanggal | 2027-04-20 |
| kode_ringkas | 10 karakter pertama kode (untuk pencocokan) |

File backup BeresIn Penerbit (register + kunci terenkripsi) **disimpan owner di 2 tempat** (mis. Google Drive pribadi + flashdisk/laptop).

### 6.5 Kunci Rahasia

| Hal | Aturan |
|---|---|
| Pembuatan | Sekali. **Keputusan P-27 (PRD):** dibuat di laptop owner sebelum BeresIn Penerbit ada, dengan alat baris perintah `packages/lisensi/bin/penerbit.dart buat-kunci` (menolak bila kunci sudah ada). Hasil: `kunci-rahasia-lisensi.json` dan `kunci-publik-lisensi.txt` di `D:\beresin-kunci\` |
| Penyimpanan | Terenkripsi dengan **kata sandi owner** (bukan PIN; min. 10 karakter): PBKDF2-SHA256 310.000 iterasi + AES-256-GCM. Di laptop: folder `D:\beresin-kunci\` (di luar repositori, juga berisi keystore APK). Nanti di HP owner: BeresIn Penerbit **mengimpor file kunci yang sama**, jadi kode lama & baru tetap satu kunci |
| Kunci publik | Ditanam di APK `prod` (`lib/domain/lisensi/kunci_lisensi.dart`). Build `dev` & tes memakai kunci uji (LT-09) |
| Alat laptop (sementara) | `buat-lisensi` membuat No. Lisensi baru dan mencatatnya di `register-lisensi.csv`; `buat-kode --lisensi … --perangkat …` membuat Kode Aktivasi, memeriksanya ulang dengan kunci publik, lalu mencetak blok siap tempel untuk email. Aturan pindah HP (LT-13..LT-15) baru ditegakkan BeresIn Penerbit |
| Cadangan | Lewat menu Backup ke 2 lokasi terpisah; kata sandi dicatat terpisah dari file |
| HP owner hilang | Kunci tetap aman selama kata sandi tidak diketahui. Pasang BeresIn Penerbit di HP baru → pulihkan backup → masukkan kata sandi |
| Jika hilang | Kode baru tidak bisa dibuat untuk APK lama → harus rilis APK dengan kunci publik baru dan semua aktivasi baru diterbitkan ulang. **Wajib dihindari** |
| Jika bocor | Siapa pun bisa membuat kode. Tindakan: rilis APK dengan kunci publik baru, terbitkan ulang kode untuk pembeli terdaftar |

---

## 7. Alur Kasus

```mermaid
sequenceDiagram
    participant P as Pembeli
    participant S as Shopee
    participant O as Owner + BeresIn Penerbit
    participant A as Aplikasi di HP
    P->>S: Beli lisensi, tulis email di catatan
    O->>O: Menu 1 → No. Lisensi
    O->>P: Email #1: No. Lisensi + link APK + panduan
    P->>A: Install & buka
    A-->>P: ID Perangkat
    P->>O: Balas email + ID Perangkat
    O->>O: Menu 2 (baru) → Kode + QR
    O->>P: Email #2: blok aktivasi + QR
    P->>A: Tempel / pindai → AKTIF (offline)
```

| Kasus | Langkah |
|---|---|
| Update APK versi minor | Tidak ada tindakan; aktivasi tetap berlaku |
| Install ulang di HP sama | Tempel ulang blok dari email #2 |
| Ganti HP | Beli *Jasa Pindah Lisensi* → kirim ID HP baru + no. pesanan → menu 2 (pindah) → email kode baru → di HP baru: aktivasi lalu **Pulihkan backup** |
| Reset pabrik | Kirim ID baru → menu 2 (reset): gratis 1×, selanjutnya seperti ganti HP |
| Upgrade ke v2 | Beli *Upgrade v2* → menu 2 (upgrade) dengan ID yang sama → kode v2 |
| Lupa PIN | Di aplikasi: Lupa PIN → tempel blok email #2 → buat PIN baru |
| Email #2 hilang | Menu 3 cari → menu 2 dengan ID sama → kode yang sama dikirim ulang |

---

## 8. Ancaman & Mitigasi

| Ancaman | Kemungkinan | Mitigasi |
|---|---|---|
| Kode dibagikan ke laundry lain | Tinggi | Kode terikat ID Perangkat → tidak berlaku di HP lain |
| APK dibagikan | Tinggi | Tidak berguna tanpa kode |
| Memalsukan kode | Sangat rendah | Ed25519; kunci rahasia tidak pernah ada di APK |
| HP lama tetap dipakai setelah pindah HP | Sedang | Syarat lisensi; register mencatat riwayat; tidak bisa dicegah secara offline |
| APK dimodifikasi untuk melewati cek | Rendah | Kode Dart di-*obfuscate*; cek tanda tangan APK saat runtime (APK hasil modifikasi punya sertifikat berbeda → aplikasi menolak jalan); verifikasi di beberapa titik |
| Kunci tanda tangan APK hilang | Rendah, dampak tinggi | Cadangan 2 lokasi (PR-07) |
| Kunci rahasia lisensi bocor/hilang | Rendah, dampak tinggi | Enkripsi kata sandi + cadangan 2 lokasi (6.5) |
| HP owner (BeresIn Penerbit) hilang/dicuri | Sedang | PIN aplikasi + kunci terenkripsi kata sandi; pulihkan dari backup di HP baru |

---

## 9. Kasus Uji Lisensi

| ID | Skenario | Hasil yang diharapkan |
|---|---|---|
| LT-01 | Kode benar untuk HP ini, mode pesawat | Aktif |
| LT-02 | Kode milik HP lain | "bukan untuk HP ini" |
| LT-03 | Satu karakter kode diubah | "Kode tidak valid" |
| LT-04 | No. Lisensi salah ketik (huruf cek gagal) | "No. Lisensi tidak valid" |
| LT-05 | Tempel seluruh isi email (dengan teks pembuka & penutup) | Kolom terisi benar, aktif |
| LT-06 | Ketik kode dengan huruf kecil, spasi, `O` sebagai `0` | Dinormalisasi, aktif |
| LT-07 | Install ulang APK yang sama | ID Perangkat sama; kode lama berlaku |
| LT-08 | APK v2 dengan kode v1 | "butuh kode upgrade" |
| LT-09 | Build `prod` dengan kode dari kunci uji | "Kode tidak valid" |
| LT-10 | 5× gagal berturut-turut | Tombol Aktifkan terkunci 1 menit |
| LT-11 | Lupa PIN dengan kode benar | PIN baru dibuat, data utuh |
| LT-12 | BeresIn Penerbit: ID Perangkat salah ketik | Ditolak sebelum kode dibuat |
| LT-13 | BeresIn Penerbit: pindah HP tanpa no. pesanan | Ditolak |
| LT-14 | BeresIn Penerbit: reset pabrik kedua kali | Diminta no. pesanan pindah HP |
| LT-15 | BeresIn Penerbit: no. pesanan pindah HP dipakai 2× | Ditolak |
| LT-16 | BeresIn Penerbit: kata sandi kunci salah | Kunci tidak terbuka, kode tidak bisa dibuat |
| LT-17 | BeresIn Penerbit: pulihkan backup di HP lain + kata sandi benar | Register & kunci pulih; kode yang dibuat lolos verifikasi di BeresIn Laundry |

**Pemetaan ke tes otomatis (Sprint 6):**

| File tes | Kasus |
|---|---|
| `packages/lisensi/test/lisensi_test.dart` | LT-01..LT-06, LT-08, LT-09, LT-12, LT-16, LT-17 (format & verifikasi, berkas kunci) |
| `beresin_laundry/test/data/sprint6_repository_test.dart` | LT-01, LT-02, LT-07 (aktivasi tersimpan; lisensi HP lama tidak ikut pulih ke HP baru) |
| `beresin_laundry/test/features/sprint6_test.dart` | LT-01, LT-05, LT-10 (layar Aktivasi), LT-11 (Lupa PIN) |
| Belum (BeresIn Penerbit, Fase 2) | LT-13..LT-15 |

Catatan: contoh No. Lisensi di dokumen ini diperbaiki menjadi `BL-4QZ7M-8KD2Z` (huruf cek contoh lama salah).

---

## 10. Keputusan (disetujui owner 7 Des 2026)

| ID | Pertanyaan | Keputusan |
|---|---|---|
| L-01 | Bentuk alat pembuat lisensi? | **Opsi C: aplikasi Android terpisah "BeresIn Penerbit"** yang hanya dipasang di HP owner (bagian 6) |
| L-02 | Pindai QR di layar aktivasi? | **Ya**, prioritas S (Fase 4); tempel dari email tetap cara utama |
| L-03 | HP lama tetap aktif setelah pindah HP? | **Diterima**; diatur di syarat lisensi (listing & email): *1 lisensi untuk 1 HP aktif* |
| L-04 | Menolak berjalan bila APK dimodifikasi? | **Ya**, cek sertifikat tanda tangan APK saat runtime |

---

## 11. Riwayat Perubahan

| Versi | Tanggal | Perubahan |
|---|---|---|
| 0.1 | 6 Des 2026 | Draft awal: format ID Perangkat, No. Lisensi, Kode Aktivasi (Ed25519 + tag perangkat), cara memasukkan, verifikasi, BeresIn Penerbit & register CSV, alur kasus, ancaman, 15 kasus uji, 4 pertanyaan terbuka |
| 0.2 | 7 Des 2026 | L-01..L-04 disetujui. Alat penerbit menjadi aplikasi Android **BeresIn Penerbit** di HP owner: layar & menu, register di database terenkripsi + ekspor CSV, penyimpanan kunci di HP, backup; tambah ancaman HP owner hilang, LT-16, LT-17 |
| 0.3 | 9 Des 2026 | Sprint 6: kunci rahasia produksi dibuat di laptop dengan alat baris perintah (P-27) lalu diimpor BeresIn Penerbit nanti (6.5); kunci publik ditanam di APK prod; pemetaan LT ke tes otomatis; contoh No. Lisensi diperbaiki ke `BL-4QZ7M-8KD2Z` |
