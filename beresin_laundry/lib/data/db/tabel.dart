// Skema database BeresIn Laundry, versi 1 (ARSITEKTUR bagian B).
//
// Konvensi (B1):
// - nama tabel & kolom snake_case Bahasa Indonesia (Drift mengubah camelCase
//   getter menjadi snake_case);
// - kunci utama `id TEXT` (UUID), kecuali tabel kunci-alami;
// - waktu = epoch ms UTC (`..._pada`), uang = Rupiah int (`..._rp`),
//   berat = gram int (`..._g`), jumlah satuan = mili-unit (`..._milli`);
// - soft delete: `nonaktif` / `dibatalkan_pada`; tidak ada DELETE untuk data
//   transaksi (RB-13);
// - setiap tabel punya `dibuat_pada` & `diubah_pada`.
import 'package:clock/clock.dart';
import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

const _uuid = Uuid();

String uuidBaru() => _uuid.v4();

int sekarangMs() => clock.now().millisecondsSinceEpoch;

mixin Jejak on Table {
  IntColumn get dibuatPada => integer().clientDefault(sekarangMs)();
  IntColumn get diubahPada => integer().clientDefault(sekarangMs)();
}

mixin IdUuid on Table {
  TextColumn get id => text().clientDefault(uuidBaru)();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

// ---------------------------------------------------------------------------
// B3. Master & pengaturan
// ---------------------------------------------------------------------------

/// Satu baris saja, `id = 'utama'`.
@DataClassName('PengaturanRow')
class Pengaturan extends Table with Jejak {
  TextColumn get id => text().withDefault(const Constant('utama'))();
  TextColumn get namaLaundry => text().withDefault(const Constant(''))();
  TextColumn get alamat => text().nullable()();
  TextColumn get noHp => text().nullable()();
  TextColumn get logoPath => text().nullable()();
  TextColumn get catatanKakiNota => text().nullable()();
  TextColumn get prefixNota => text().withDefault(const Constant('BRS'))();
  TextColumn get aturanJamTutup =>
      text().withDefault(const Constant('toleransi'))();
  IntColumn get toleransiMenit => integer().withDefault(const Constant(30))();
  IntColumn get horizonAntrianHari =>
      integer().withDefault(const Constant(60))();
  IntColumn get batasBelumDiambilHari =>
      integer().withDefault(const Constant(7))();
  IntColumn get batasTindakLanjutHari =>
      integer().withDefault(const Constant(30))();
  BoolColumn get cetakOtomatisPengambilan =>
      boolean().withDefault(const Constant(true))();
  TextColumn get pinHash => text().nullable()();
  TextColumn get pinSalt => text().nullable()();

  /// Jumlah PIN salah berturut-turut (jeda bertahap, ARSITEKTUR A6).
  IntColumn get pinGagal => integer().withDefault(const Constant(0))();

  /// Epoch ms; PIN tidak bisa dicoba sebelum waktu ini.
  IntColumn get pinTerkunciSampai => integer().nullable()();
  BoolColumn get setupSelesai => boolean().withDefault(const Constant(false))();

  /// Langkah wizard terakhir (0–4), agar wizard lanjut setelah aplikasi
  /// ditutup (USERFLOW F01).
  IntColumn get langkahSetup => integer().withDefault(const Constant(0))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

@DataClassName('JamOperasionalRow')
class JamOperasional extends Table with Jejak {
  /// 1 = Senin … 7 = Minggu.
  // Pola resmi Drift untuk CHECK yang merujuk kolomnya sendiri.
  // ignore: recursive_getters
  IntColumn get hari => integer().check(hari.isBetweenValues(1, 7))();
  BoolColumn get tutup => boolean().withDefault(const Constant(false))();
  IntColumn get bukaMenit => integer()();
  IntColumn get tutupMenit => integer()();

  @override
  Set<Column<Object>> get primaryKey => {hari};
}

@DataClassName('HariLiburRow')
class HariLibur extends Table with Jejak {
  /// `YYYY-MM-DD`.
  TextColumn get tanggal => text()();
  TextColumn get keterangan => text().withDefault(const Constant(''))();

  @override
  Set<Column<Object>> get primaryKey => {tanggal};
}

@DataClassName('KelasKecepatanRow')
class KelasKecepatan extends Table with IdUuid, Jejak {
  TextColumn get nama => text()();

  /// 1 = tertinggi.
  IntColumn get prioritas => integer().unique()();

  /// Nilai **bawaan** biaya kelas untuk layanan yang belum punya pengaturan
  /// sendiri (P-16): `persen` / `nominal` (Rp per kg atau per satuan).
  /// `per_kg` dari skema v1 dibaca sebagai `nominal`.
  TextColumn get jenisBiaya => text().withDefault(const Constant('nominal'))();

  /// Rupiah, atau persen ×100 (50% = 5000).
  IntColumn get nilaiBiaya => integer().withDefault(const Constant(0))();
  IntColumn get janjiMinimumJam => integer()();
  BoolColumn get bolehMenyalip =>
      boolean().withDefault(const Constant(false))();
  TextColumn get warna => text().nullable()();
  BoolColumn get nonaktif => boolean().withDefault(const Constant(false))();
}

@DataClassName('SatuanHitungRow')
class SatuanHitung extends Table with IdUuid, Jejak {
  TextColumn get nama => text().unique()();
  BoolColumn get nonaktif => boolean().withDefault(const Constant(false))();
}

@DataClassName('LayananRow')
class Layanan extends Table with IdUuid, Jejak {
  TextColumn get nama => text()();
  TextColumn get kategori => text().withDefault(const Constant(''))();

  /// `kiloan` / `satuan`.
  TextColumn get tipe => text()();

  /// Per kg (kiloan) atau per satuan.
  IntColumn get hargaRp => integer()();
  IntColumn get beratMinimalG => integer().withDefault(const Constant(0))();

  /// 100 / 500 / 1000 gram (kiloan).
  IntColumn get pembulatanG => integer().withDefault(const Constant(100))();
  TextColumn get satuanHitungId =>
      text().nullable().references(SatuanHitung, #id)();
  BoolColumn get izinkanDesimal =>
      boolean().withDefault(const Constant(false))();
  BoolColumn get pakaiMesin => boolean().withDefault(const Constant(true))();
  IntColumn get bobotSetaraG => integer().nullable()();
  BoolColumn get nonaktif => boolean().withDefault(const Constant(false))();
}

@DataClassName('LayananPascaCuciRow')
class LayananPascaCuci extends Table with Jejak {
  TextColumn get layananId => text().references(Layanan, #id)();
  TextColumn get kelasId => text().references(KelasKecepatan, #id)();
  IntColumn get durasiMenit => integer()();

  @override
  Set<Column<Object>> get primaryKey => {layananId, kelasId};
}

/// Skema v2 (P-16): biaya kelas per layanan. Tidak ada baris = memakai
/// nilai bawaan kelas.
@DataClassName('LayananBiayaKelasRow')
class LayananBiayaKelas extends Table with Jejak {
  TextColumn get layananId => text().references(Layanan, #id)();
  TextColumn get kelasId => text().references(KelasKecepatan, #id)();

  /// `persen` / `nominal`.
  TextColumn get jenis => text()();

  /// Persen ×100, atau Rupiah per satuan hitung.
  IntColumn get nilai => integer()();

  @override
  Set<Column<Object>> get primaryKey => {layananId, kelasId};
}

@DataClassName('MesinRow')
class Mesin extends Table with IdUuid, Jejak {
  TextColumn get nama => text()();

  /// Penentu seri (SPEC 5.2).
  IntColumn get urutan => integer().unique()();
  IntColumn get kapasitasG => integer()();
  IntColumn get durasiSiklusMenit => integer()();

  /// `aktif` / `rusak` / `perawatan` / `nonaktif`.
  TextColumn get status => text().withDefault(const Constant('aktif'))();
}

@DataClassName('KategoriPengeluaranRow')
class KategoriPengeluaran extends Table with IdUuid, Jejak {
  TextColumn get nama => text().unique()();
  BoolColumn get nonaktif => boolean().withDefault(const Constant(false))();
}

// ---------------------------------------------------------------------------
// B4. Transaksi (dipakai mulai Sprint 2; skema dibuat sekarang)
// ---------------------------------------------------------------------------

@DataClassName('PelangganRow')
@TableIndex(name: 'idx_pelanggan_no_hp', columns: {#noHp})
@TableIndex(name: 'idx_pelanggan_nama', columns: {#nama})
class Pelanggan extends Table with IdUuid, Jejak {
  TextColumn get nama => text()();
  TextColumn get noHp => text().nullable()();
  TextColumn get alamat => text().nullable()();
  TextColumn get catatan => text().nullable()();
  BoolColumn get nonaktif => boolean().withDefault(const Constant(false))();
}

@DataClassName('PesananRow')
@TableIndex(name: 'idx_pesanan_status', columns: {#status})
@TableIndex(name: 'idx_pesanan_pelanggan', columns: {#pelangganId})
@TableIndex(name: 'idx_pesanan_dibuat', columns: {#dibuatPada})
@TableIndex(name: 'idx_pesanan_estimasi_nota', columns: {#estimasiNotaPada})
class Pesanan extends Table with IdUuid, Jejak {
  TextColumn get noNota => text().unique()();
  TextColumn get pelangganId => text().nullable().references(Pelanggan, #id)();
  TextColumn get namaPelangganSnapshot => text()();
  TextColumn get noHpSnapshot => text().nullable()();
  TextColumn get kelasId => text().references(KelasKecepatan, #id)();
  TextColumn get kelasNamaSnapshot => text()();
  IntColumn get prioritasSnapshot => integer()();
  BoolColumn get bolehMenyalipSnapshot => boolean()();
  IntColumn get janjiMinimumJamSnapshot => integer()();
  IntColumn get pascaCuciMenitSnapshot => integer()();

  /// `diterima` / `antri` / `dicuci` / `diproses` / `siap_diambil` /
  /// `selesai` / `dibatalkan`.
  TextColumn get status => text()();
  IntColumn get beratMesinG => integer().withDefault(const Constant(0))();
  IntColumn get jumlahPotong => integer().nullable()();

  /// JSON daftar pilihan cepat kondisi cucian.
  TextColumn get kondisi => text().nullable()();
  TextColumn get catatanKondisi => text().nullable()();
  IntColumn get subtotalRp => integer()();
  IntColumn get biayaKelasRp => integer().withDefault(const Constant(0))();
  IntColumn get diskonRp => integer().withDefault(const Constant(0))();

  /// Skema v2: isian diskon owner (`nominal` / `persen`) agar bisa diubah.
  TextColumn get diskonJenis => text().nullable()();
  IntColumn get diskonNilai => integer().nullable()();
  IntColumn get totalRp => integer()();
  IntColumn get estimasiNotaPada => integer()();
  BoolColumn get estimasiManual =>
      boolean().withDefault(const Constant(false))();
  IntColumn get estimasiTerkiniPada => integer().nullable()();
  BoolColumn get berisikoTerlambat =>
      boolean().withDefault(const Constant(false))();
  IntColumn get urutManual => integer().nullable()();
  TextColumn get kunciMesinId => text().nullable().references(Mesin, #id)();
  IntColumn get siapDiambilPada => integer().nullable()();
  IntColumn get diambilPada => integer().nullable()();
  TextColumn get namaPengambil => text().nullable()();
  IntColumn get dibatalkanPada => integer().nullable()();
  TextColumn get alasanBatal => text().nullable()();
}

@DataClassName('ItemPesananRow')
@TableIndex(name: 'idx_item_pesanan', columns: {#pesananId})
class ItemPesanan extends Table with IdUuid, Jejak {
  TextColumn get pesananId => text().references(Pesanan, #id)();
  TextColumn get layananId => text().references(Layanan, #id)();
  TextColumn get namaSnapshot => text()();
  TextColumn get tipeSnapshot => text()();
  TextColumn get satuanSnapshot => text().nullable()();
  IntColumn get beratG => integer().nullable()();
  IntColumn get beratInputG => integer().nullable()();
  IntColumn get jumlahMilli => integer().nullable()();
  IntColumn get hargaRpSnapshot => integer()();
  BoolColumn get pakaiMesinSnapshot => boolean()();
  IntColumn get bobotSetaraGSnapshot => integer().nullable()();
  BoolColumn get izinkanDesimalSnapshot =>
      boolean().withDefault(const Constant(false))();

  /// Harga normal (jumlah tertagih × harga), tanpa biaya kelas.
  IntColumn get subtotalRp => integer()();

  // Skema v2 (P-16): biaya kelas per baris, disalin saat order dibuat.
  IntColumn get biayaKelasRp => integer().withDefault(const Constant(0))();
  TextColumn get biayaJenisSnapshot =>
      text().withDefault(const Constant('nominal'))();
  IntColumn get biayaNilaiSnapshot =>
      integer().withDefault(const Constant(0))();
  IntColumn get beratMinimalGSnapshot =>
      integer().withDefault(const Constant(0))();
  IntColumn get pembulatanGSnapshot =>
      integer().withDefault(const Constant(100))();
  IntColumn get urutan => integer().withDefault(const Constant(0))();
}

@DataClassName('SiklusRow')
@TableIndex(name: 'idx_siklus_status_mesin', columns: {#status, #mesinId})
@TableIndex(name: 'idx_siklus_pesanan', columns: {#pesananId})
class Siklus extends Table with IdUuid, Jejak {
  TextColumn get pesananId => text().references(Pesanan, #id)();
  TextColumn get mesinId => text().references(Mesin, #id)();

  /// `rencana` / `berjalan` / `selesai` / `dibatalkan`.
  TextColumn get status => text()();
  IntColumn get beratG => integer()();

  /// JSON potongan: `[{"item_id":"…","berat_g":5000,"utuh":true}]`.
  TextColumn get isi => text()();
  IntColumn get urutanAntrian => integer()();
  IntColumn get mulaiRencanaPada => integer().nullable()();
  IntColumn get selesaiRencanaPada => integer().nullable()();
  IntColumn get mulaiAktualPada => integer().nullable()();
  IntColumn get selesaiAktualPada => integer().nullable()();
  BoolColumn get posisiDarurat =>
      boolean().withDefault(const Constant(false))();
  IntColumn get idNotifSelesai => integer().nullable()();
  IntColumn get idNotifPengingat => integer().nullable()();
}

@DataClassName('PembayaranRow')
@TableIndex(name: 'idx_pembayaran_dibayar', columns: {#dibayarPada})
@TableIndex(name: 'idx_pembayaran_pesanan', columns: {#pesananId})
class Pembayaran extends Table with IdUuid, Jejak {
  TextColumn get pesananId => text().references(Pesanan, #id)();

  /// `dp` / `lunas` / `pelunasan` / `tambahan` / `pengembalian`.
  TextColumn get jenis => text()();

  /// `tunai` / `transfer` / `qris` / `ewallet`.
  TextColumn get metode => text()();
  IntColumn get nominalRp => integer()();
  IntColumn get diterimaRp => integer().nullable()();
  IntColumn get kembalianRp => integer().nullable()();
  IntColumn get dibayarPada => integer()();
  IntColumn get dibatalkanPada => integer().nullable()();
  TextColumn get alasanBatal => text().nullable()();
}

@DataClassName('PengeluaranRow')
class Pengeluaran extends Table with IdUuid, Jejak {
  /// `YYYY-MM-DD`.
  TextColumn get tanggal => text()();
  TextColumn get kategoriId => text().references(KategoriPengeluaran, #id)();
  IntColumn get nominalRp => integer()();
  TextColumn get catatan => text().nullable()();
  IntColumn get dibatalkanPada => integer().nullable()();
  TextColumn get alasanBatal => text().nullable()();
}

@DataClassName('TindakLanjutRow')
class TindakLanjut extends Table with IdUuid, Jejak {
  TextColumn get pesananId => text().references(Pesanan, #id)();
  IntColumn get tanggalPada => integer()();
  TextColumn get catatan => text().nullable()();
  TextColumn get janjiAmbilTanggal => text().nullable()();
}

/// Hanya bisa ditambah (trigger menolak UPDATE/DELETE).
@DataClassName('RiwayatPesananRow')
class RiwayatPesanan extends Table with IdUuid, Jejak {
  TextColumn get pesananId => text().references(Pesanan, #id)();
  IntColumn get terjadiPada => integer()();
  TextColumn get jenis => text()();
  TextColumn get sebelum => text().nullable()();
  TextColumn get sesudah => text().nullable()();
  TextColumn get alasan => text().nullable()();
}

@DataClassName('FotoPesananRow')
class FotoPesanan extends Table with IdUuid, Jejak {
  TextColumn get pesananId => text().references(Pesanan, #id)();
  TextColumn get path => text()();
}

// ---------------------------------------------------------------------------
// B5. Tabel sistem
// ---------------------------------------------------------------------------

@DataClassName('PenghitungNotaRow')
class PenghitungNota extends Table with Jejak {
  /// `YYYY-MM-DD`.
  TextColumn get tanggal => text()();
  IntColumn get terakhir => integer()();

  @override
  Set<Column<Object>> get primaryKey => {tanggal};
}

@DataClassName('LisensiRow')
class Lisensi extends Table with Jejak {
  TextColumn get id => text().withDefault(const Constant('utama'))();
  TextColumn get noLisensi => text()();
  TextColumn get email => text().nullable()();
  TextColumn get idPerangkat => text()();
  TextColumn get kodeAktivasi => text()();
  IntColumn get versiMayor => integer()();
  IntColumn get diaktifkanPada => integer()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

@DataClassName('PrinterRow')
class Printer extends Table with Jejak {
  TextColumn get id => text().withDefault(const Constant('utama'))();
  TextColumn get nama => text()();
  TextColumn get alamatMac => text()();
  IntColumn get lebarMm => integer().withDefault(const Constant(58))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

@DataClassName('LogBackupRow')
class LogBackup extends Table with IdUuid, Jejak {
  TextColumn get path => text()();
  IntColumn get ukuran => integer()();
  IntColumn get dibagikanPada => integer().nullable()();
}
