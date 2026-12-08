// Data bawaan (seed) — ARSITEKTUR B7, BRD 8.2, PRD US-303/305.
//
// Harga layanan contoh disetujui owner 7 Des 2026 (PRD P-11). Semua nilai
// dapat diubah owner dari wizard atau menu Master.
import 'package:drift/drift.dart';

import 'app_database.dart';

class KelasBawaan {
  const KelasBawaan(
    this.id,
    this.nama,
    this.prioritas,
    this.persen,
    this.janjiJam,
    this.bolehMenyalip,
    this.warna,
  );
  final String id;
  final String nama;
  final int prioritas;
  final int persen;
  final int janjiJam;
  final bool bolehMenyalip;
  final String warna;
}

class LayananBawaan {
  const LayananBawaan({
    required this.id,
    required this.nama,
    required this.kategori,
    required this.tipe,
    required this.hargaRp,
    this.beratMinimalG = 0,
    this.pembulatanG = 100,
    this.satuan,
    this.izinkanDesimal = false,
    this.pakaiMesin = true,
    this.bobotSetaraG,
    this.pascaCuciJam = const {},
  });

  final String id;
  final String nama;
  final String kategori;
  final String tipe;
  final int hargaRp;
  final int beratMinimalG;
  final int pembulatanG;
  final String? satuan;
  final bool izinkanDesimal;
  final bool pakaiMesin;
  final int? bobotSetaraG;

  /// id kelas → jam (BRD 8.2.4).
  final Map<String, int> pascaCuciJam;
}

class DataBawaan {
  const DataBawaan._();

  static const kilat = 'kelas-kilat';
  static const express = 'kelas-express';
  static const reguler = 'kelas-reguler';

  /// BRD 8.2.1 / US-303 KP2.
  static const kelas = [
    KelasBawaan(kilat, 'Kilat', 1, 100, 6, true, '#C62828'),
    KelasBawaan(express, 'Express', 2, 50, 24, true, '#EF6C00'),
    KelasBawaan(reguler, 'Reguler', 3, 0, 48, false, '#1565C0'),
  ];

  /// US-302 KP3.
  static const satuan = ['pcs', 'pasang', 'm²', 'm', 'set'];

  /// US-305 KP1.
  static const kategoriPengeluaran = [
    'Deterjen',
    'Pewangi',
    'Plastik',
    'Listrik',
    'Air',
    'Gas',
    'Gaji',
    'Sewa',
    'Servis Mesin',
    'Lain-lain',
  ];

  /// PRD P-13 (disetujui 7 Des 2026): pasca-cuci layanan satuan.
  /// Pakai mesin = sama dengan Cuci Kering Lipat.
  static const pascaSatuanMesin = {reguler: 4, express: 2, kilat: 1};
  static const pascaSatuanTanpaMesin = {reguler: 24, express: 12, kilat: 6};

  /// BRD 8.2.3 & 8.2.4; harga PRD P-11.
  static const layanan = [
    LayananBawaan(
      id: 'layanan-ckl',
      nama: 'Cuci Kering Lipat',
      kategori: 'Cuci Kering Lipat',
      tipe: 'kiloan',
      hargaRp: 6000,
      beratMinimalG: 3000,
      pascaCuciJam: {reguler: 4, express: 2, kilat: 1},
    ),
    LayananBawaan(
      id: 'layanan-cs',
      nama: 'Cuci Setrika',
      kategori: 'Cuci Setrika',
      tipe: 'kiloan',
      hargaRp: 7000,
      beratMinimalG: 3000,
      pascaCuciJam: {reguler: 8, express: 3, kilat: 2},
    ),
    LayananBawaan(
      id: 'layanan-ss',
      nama: 'Setrika Saja',
      kategori: 'Setrika Saja',
      tipe: 'kiloan',
      hargaRp: 5000,
      beratMinimalG: 3000,
      pakaiMesin: false,
      pascaCuciJam: {reguler: 6, express: 3, kilat: 2},
    ),
    LayananBawaan(
      id: 'layanan-bc-single',
      nama: 'Bed Cover Single',
      kategori: 'Cuci Satuan',
      tipe: 'satuan',
      hargaRp: 25000,
      satuan: 'pcs',
      bobotSetaraG: 3000,
      pascaCuciJam: pascaSatuanMesin,
    ),
    LayananBawaan(
      id: 'layanan-bc-queen',
      nama: 'Bed Cover Queen/King',
      kategori: 'Cuci Satuan',
      tipe: 'satuan',
      hargaRp: 35000,
      satuan: 'pcs',
      bobotSetaraG: 5000,
      pascaCuciJam: pascaSatuanMesin,
    ),
    LayananBawaan(
      id: 'layanan-selimut',
      nama: 'Selimut',
      kategori: 'Cuci Satuan',
      tipe: 'satuan',
      hargaRp: 20000,
      satuan: 'pcs',
      bobotSetaraG: 3000,
      pascaCuciJam: pascaSatuanMesin,
    ),
    LayananBawaan(
      id: 'layanan-boneka',
      nama: 'Boneka Besar',
      kategori: 'Cuci Satuan',
      tipe: 'satuan',
      hargaRp: 25000,
      satuan: 'pcs',
      bobotSetaraG: 2000,
      pascaCuciJam: pascaSatuanMesin,
    ),
    LayananBawaan(
      id: 'layanan-sepatu',
      nama: 'Sepatu',
      kategori: 'Cuci Satuan',
      tipe: 'satuan',
      hargaRp: 30000,
      satuan: 'pasang',
      pakaiMesin: false,
      pascaCuciJam: pascaSatuanTanpaMesin,
    ),
    LayananBawaan(
      id: 'layanan-tas',
      nama: 'Tas',
      kategori: 'Cuci Satuan',
      tipe: 'satuan',
      hargaRp: 35000,
      satuan: 'pcs',
      pakaiMesin: false,
      pascaCuciJam: pascaSatuanTanpaMesin,
    ),
    LayananBawaan(
      id: 'layanan-karpet',
      nama: 'Karpet',
      kategori: 'Cuci Satuan',
      tipe: 'satuan',
      hargaRp: 15000,
      satuan: 'm²',
      izinkanDesimal: true,
      pakaiMesin: false,
      pascaCuciJam: pascaSatuanTanpaMesin,
    ),
    LayananBawaan(
      id: 'layanan-jas',
      nama: 'Jas',
      kategori: 'Dry Clean',
      tipe: 'satuan',
      hargaRp: 25000,
      satuan: 'pcs',
      pakaiMesin: false,
      pascaCuciJam: pascaSatuanTanpaMesin,
    ),
  ];

  /// Mengisi semua data bawaan. Dipanggil sekali saat database dibuat.
  static Future<void> isi(AppDatabase db) async {
    await db.batch((b) {
      b.insert(db.pengaturan, PengaturanCompanion.insert());

      for (var hari = 1; hari <= 7; hari++) {
        b.insert(
          db.jamOperasional,
          JamOperasionalCompanion.insert(
            hari: Value(hari),
            bukaMenit: 480,
            tutupMenit: 1200,
          ),
        );
      }

      for (final k in kelas) {
        b.insert(
          db.kelasKecepatan,
          KelasKecepatanCompanion.insert(
            id: Value(k.id),
            nama: k.nama,
            prioritas: k.prioritas,
            jenisBiaya: const Value('persen'),
            nilaiBiaya: Value(k.persen * 100),
            janjiMinimumJam: k.janjiJam,
            bolehMenyalip: Value(k.bolehMenyalip),
            warna: Value(k.warna),
          ),
        );
      }

      for (final s in satuan) {
        b.insert(
          db.satuanHitung,
          SatuanHitungCompanion.insert(id: Value(idSatuan(s)), nama: s),
        );
      }

      for (final nama in kategoriPengeluaran) {
        b.insert(
          db.kategoriPengeluaran,
          KategoriPengeluaranCompanion.insert(nama: nama),
        );
      }

      for (final l in layanan) {
        b.insert(
          db.layanan,
          LayananCompanion.insert(
            id: Value(l.id),
            nama: l.nama,
            kategori: Value(l.kategori),
            tipe: l.tipe,
            hargaRp: l.hargaRp,
            beratMinimalG: Value(l.beratMinimalG),
            pembulatanG: Value(l.pembulatanG),
            satuanHitungId: Value(
              l.satuan == null ? null : idSatuan(l.satuan!),
            ),
            izinkanDesimal: Value(l.izinkanDesimal),
            pakaiMesin: Value(l.pakaiMesin),
            bobotSetaraG: Value(l.bobotSetaraG),
          ),
        );
        for (final e in l.pascaCuciJam.entries) {
          b.insert(
            db.layananPascaCuci,
            LayananPascaCuciCompanion.insert(
              layananId: l.id,
              kelasId: e.key,
              durasiMenit: e.value * 60,
            ),
          );
        }
      }
    });
  }

  /// Migrasi v1 → v2: isi pasca-cuci P-13 untuk layanan satuan bawaan yang
  /// masih ada (baris yang sudah ada tidak ditimpa).
  static Future<void> isiPascaCuciSatuanP13(AppDatabase db) async {
    final adaLayanan = {
      for (final l in await db.select(db.layanan).get()) l.id,
    };
    final adaKelas = {
      for (final k in await db.select(db.kelasKecepatan).get()) k.id,
    };
    await db.batch((b) {
      for (final l in layanan.where((l) => l.tipe == 'satuan')) {
        if (!adaLayanan.contains(l.id)) continue;
        for (final e in l.pascaCuciJam.entries) {
          if (!adaKelas.contains(e.key)) continue;
          b.insert(
            db.layananPascaCuci,
            LayananPascaCuciCompanion.insert(
              layananId: l.id,
              kelasId: e.key,
              durasiMenit: e.value * 60,
            ),
            mode: InsertMode.insertOrIgnore,
          );
        }
      }
    });
  }

  static String idSatuan(String nama) => switch (nama) {
    'm²' => 'satuan-m2',
    _ => 'satuan-$nama',
  };
}
