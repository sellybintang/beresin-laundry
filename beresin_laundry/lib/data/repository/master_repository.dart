import 'package:drift/drift.dart';

import '../../domain/harga/harga_order.dart';
import '../db/app_database.dart';
import 'antrian_repository.dart';
import 'pengaturan_repository.dart';

/// Master data: mesin (US-304; perubahan memicu hitung ulang antrian), layanan
/// (US-301/302), kelas kecepatan (US-303), satuan hitung, kategori
/// pengeluaran (US-305).
class MasterRepository {
  MasterRepository(this._db, [AntrianRepository? antrian])
    : _antrian = antrian ?? AntrianRepository(_db);

  final AppDatabase _db;
  final AntrianRepository _antrian;

  static const kapasitasMaksG = 100000; // 100 kg
  static const durasiMaksMenit = 600; // 10 jam

  // ---------------------------------------------------------------- mesin

  Stream<List<MesinRow>> pantauMesin() =>
      (_db.select(_db.mesin)
            ..where((m) => m.status.equals('nonaktif').not())
            ..orderBy([(m) => OrderingTerm(expression: m.urutan)]))
          .watch();

  static String? validasiMesin({
    required String nama,
    required int? kapasitasG,
    required int? durasiMenit,
  }) {
    if (nama.trim().isEmpty) return 'Nama mesin wajib diisi';
    if (kapasitasG == null || kapasitasG <= 0) {
      return 'Kapasitas harus lebih dari 0 kg';
    }
    if (kapasitasG > kapasitasMaksG) return 'Kapasitas maksimal 100 kg';
    if (durasiMenit == null || durasiMenit <= 0) {
      return 'Durasi siklus harus lebih dari 0 menit';
    }
    if (durasiMenit > durasiMaksMenit) return 'Durasi maksimal 600 menit';
    return null;
  }

  Future<void> tambahMesin({
    required String nama,
    required int kapasitasG,
    required int durasiMenit,
  }) async {
    final g = validasiMesin(
      nama: nama,
      kapasitasG: kapasitasG,
      durasiMenit: durasiMenit,
    );
    if (g != null) throw GalatValidasi(g);
    await _db.transaction(() async {
      final maks = _db.mesin.urutan.max();
      final urutanTerakhir = await (_db.selectOnly(
        _db.mesin,
      )..addColumns([maks])).map((r) => r.read(maks)).getSingle();
      await _db
          .into(_db.mesin)
          .insert(
            MesinCompanion.insert(
              nama: nama.trim(),
              urutan: (urutanTerakhir ?? 0) + 1,
              kapasitasG: kapasitasG,
              durasiSiklusMenit: durasiMenit,
            ),
          );
    });
    await _antrian.jadwalUlang();
  }

  Future<void> ubahMesin({
    required String id,
    required String nama,
    required int kapasitasG,
    required int durasiMenit,
  }) async {
    final g = validasiMesin(
      nama: nama,
      kapasitasG: kapasitasG,
      durasiMenit: durasiMenit,
    );
    if (g != null) throw GalatValidasi(g);
    await (_db.update(_db.mesin)..where((m) => m.id.equals(id))).write(
      MesinCompanion(
        nama: Value(nama.trim()),
        kapasitasG: Value(kapasitasG),
        durasiSiklusMenit: Value(durasiMenit),
        diubahPada: Value(sekarangMs()),
      ),
    );
    await _antrian.jadwalUlang();
  }

  /// US-304 KP3: mesin yang punya riwayat siklus hanya bisa dinonaktifkan.
  Future<void> hapusMesin(String id) async {
    await _db.transaction(() async {
      final berjalan =
          await (_db.select(_db.siklus)..where(
                (s) => s.mesinId.equals(id) & s.status.equals('berjalan'),
              ))
              .get();
      if (berjalan.isNotEmpty) {
        throw const GalatValidasi(
          'Mesin sedang menjalankan siklus. Tekan Selesai dulu.',
        );
      }
      final dipakai =
          await (_db.select(_db.siklus)
                ..where((s) => s.mesinId.equals(id))
                ..limit(1))
              .getSingleOrNull();
      if (dipakai != null) {
        await (_db.update(_db.mesin)..where((m) => m.id.equals(id))).write(
          MesinCompanion(
            status: const Value('nonaktif'),
            diubahPada: Value(sekarangMs()),
          ),
        );
      } else {
        await (_db.delete(_db.mesin)..where((m) => m.id.equals(id))).go();
      }
    });
    await _antrian.jadwalUlang();
  }

  // -------------------------------------------------------------- layanan

  Stream<List<LayananDenganSatuan>> pantauLayanan() {
    final q =
        _db.select(_db.layanan).join([
          leftOuterJoin(
            _db.satuanHitung,
            _db.satuanHitung.id.equalsExp(_db.layanan.satuanHitungId),
          ),
        ])..orderBy([
          OrderingTerm(expression: _db.layanan.tipe),
          OrderingTerm(expression: _db.layanan.nama),
        ]);
    return q.watch().map(
      (rows) => [
        for (final r in rows)
          LayananDenganSatuan(
            r.readTable(_db.layanan),
            r.readTableOrNull(_db.satuanHitung)?.nama,
          ),
      ],
    );
  }

  /// US-301 KP2: harga tidak boleh 0 atau negatif.
  Future<void> ubahHargaLayanan(String id, int hargaRp) async {
    if (hargaRp <= 0) throw const GalatValidasi('Harga harus lebih dari Rp 0');
    await (_db.update(_db.layanan)..where((l) => l.id.equals(id))).write(
      LayananCompanion(
        hargaRp: Value(hargaRp),
        diubahPada: Value(sekarangMs()),
      ),
    );
  }

  Future<void> aturLayananAktif(String id, {required bool aktif}) async {
    await (_db.update(_db.layanan)..where((l) => l.id.equals(id))).write(
      LayananCompanion(
        nonaktif: Value(!aktif),
        diubahPada: Value(sekarangMs()),
      ),
    );
  }

  // ------------------------------------------- US-301/302 layanan lengkap

  /// Memantau beberapa tabel sekaligus lalu memuat ulang lewat [muat].
  Stream<T> _pantau<T>(
    Set<ResultSetImplementation<dynamic, dynamic>> tabel,
    Future<T> Function() muat,
  ) async* {
    yield await muat();
    await for (final _ in _db.tableUpdates(
      TableUpdateQuery.onAllTables(tabel),
    )) {
      yield await muat();
    }
  }

  /// Semua layanan (aktif & nonaktif) beserta pasca-cuci & biaya kelas.
  Stream<List<LayananDetail>> pantauLayananDetail() => _pantau({
    _db.layanan,
    _db.satuanHitung,
    _db.layananPascaCuci,
    _db.layananBiayaKelas,
  }, ambilSemuaLayanan);

  Future<List<LayananDetail>> ambilSemuaLayanan() async {
    final satuan = {
      for (final s in await _db.select(_db.satuanHitung).get()) s.id: s.nama,
    };
    final pasca = <String, Map<String, int>>{};
    for (final p in await _db.select(_db.layananPascaCuci).get()) {
      (pasca[p.layananId] ??= {})[p.kelasId] = p.durasiMenit;
    }
    final biaya = <String, Map<String, BiayaKelas>>{};
    for (final b in await _db.select(_db.layananBiayaKelas).get()) {
      (biaya[b.layananId] ??= {})[b.kelasId] = BiayaKelas(
        JenisBiaya.dariKode(b.jenis),
        b.nilai,
      );
    }
    final layanan =
        await (_db.select(_db.layanan)..orderBy([
              (l) => OrderingTerm(expression: l.nonaktif),
              (l) => OrderingTerm(expression: l.tipe),
              (l) => OrderingTerm(expression: l.nama),
            ]))
            .get();
    return [
      for (final l in layanan)
        LayananDetail(
          layanan: l,
          satuan: l.satuanHitungId == null ? null : satuan[l.satuanHitungId],
          pascaCuciMenit: pasca[l.id] ?? const {},
          biayaKhusus: biaya[l.id] ?? const {},
        ),
    ];
  }

  static const int panjangNamaMaks = 60;
  static const int pascaCuciMaksMenit = 7 * 24 * 60;

  static String? validasiLayanan(DataLayanan d) {
    if (d.nama.trim().isEmpty) return 'Nama layanan wajib diisi';
    if (d.nama.trim().length > panjangNamaMaks) {
      return 'Nama maksimal $panjangNamaMaks karakter';
    }
    if (d.hargaRp <= 0) return 'Harga harus lebih dari Rp 0';
    if (d.tipe == TipeLayanan.kiloan) {
      if (d.beratMinimalG < 0) return 'Berat minimal tidak boleh negatif';
      if (!HargaOrder.pilihanPembulatanG.contains(d.pembulatanG)) {
        return 'Pilih aturan pembulatan';
      }
    } else {
      if (d.satuanHitungId == null) return 'Pilih satuan hitung';
      if (d.pakaiMesin && (d.bobotSetaraG == null || d.bobotSetaraG! <= 0)) {
        return 'Isi bobot setara (kg per satuan) untuk layanan yang pakai mesin';
      }
    }
    for (final m in d.pascaCuciMenit.values) {
      if (m < 0 || m > pascaCuciMaksMenit) {
        return 'Durasi pasca-cuci 0 sampai 168 jam';
      }
    }
    for (final b in d.biaya.values) {
      final g = BiayaKelas.validasi(b.jenis, b.nilai);
      if (g != null) return 'Biaya kelas: $g';
    }
    return null;
  }

  /// Menambah (id `null`) atau mengubah layanan. Mengembalikan id.
  ///
  /// Biaya kelas yang sama dengan nilai bawaan kelas tidak disimpan
  /// tersendiri, supaya tetap mengikuti kelas bila bawaan kelas diubah.
  /// RB-12: perubahan hanya berlaku untuk order baru (order menyalin harga).
  Future<String> simpanLayanan(DataLayanan d) async {
    final g = validasiLayanan(d);
    if (g != null) throw GalatValidasi(g);
    final kiloan = d.tipe == TipeLayanan.kiloan;
    return _db.transaction(() async {
      final id = d.id ?? uuidBaru();
      final isi = LayananCompanion(
        nama: Value(d.nama.trim()),
        kategori: Value(d.kategori.trim()),
        tipe: Value(kiloan ? 'kiloan' : 'satuan'),
        hargaRp: Value(d.hargaRp),
        beratMinimalG: Value(kiloan ? d.beratMinimalG : 0),
        pembulatanG: Value(kiloan ? d.pembulatanG : 100),
        satuanHitungId: Value(kiloan ? null : d.satuanHitungId),
        izinkanDesimal: Value(!kiloan && d.izinkanDesimal),
        pakaiMesin: Value(d.pakaiMesin),
        bobotSetaraG: Value(!kiloan && d.pakaiMesin ? d.bobotSetaraG : null),
        diubahPada: Value(sekarangMs()),
      );
      if (d.id == null) {
        await _db.into(_db.layanan).insert(isi.copyWith(id: Value(id)));
      } else {
        await (_db.update(
          _db.layanan,
        )..where((l) => l.id.equals(id))).write(isi);
      }

      for (final e in d.pascaCuciMenit.entries) {
        await _db
            .into(_db.layananPascaCuci)
            .insertOnConflictUpdate(
              LayananPascaCuciCompanion.insert(
                layananId: id,
                kelasId: e.key,
                durasiMenit: e.value,
                diubahPada: Value(sekarangMs()),
              ),
            );
      }

      final bawaan = await _biayaBawaanKelas();
      for (final e in d.biaya.entries) {
        final hapus = _db.delete(_db.layananBiayaKelas)
          ..where((b) => b.layananId.equals(id) & b.kelasId.equals(e.key));
        if (bawaan[e.key] == e.value) {
          await hapus.go();
        } else {
          await _db
              .into(_db.layananBiayaKelas)
              .insertOnConflictUpdate(
                LayananBiayaKelasCompanion.insert(
                  layananId: id,
                  kelasId: e.key,
                  jenis: e.value.jenis.kode,
                  nilai: e.value.nilai,
                  diubahPada: Value(sekarangMs()),
                ),
              );
        }
      }
      return id;
    });
  }

  Future<Map<String, BiayaKelas>> _biayaBawaanKelas() async => {
    for (final k in await _db.select(_db.kelasKecepatan).get())
      k.id: biayaBawaan(k),
  };

  static BiayaKelas biayaBawaan(KelasKecepatanRow k) =>
      BiayaKelas(JenisBiaya.dariKode(k.jenisBiaya), k.nilaiBiaya);

  // ------------------------------------------------- US-303 kelas kecepatan

  Stream<List<KelasKecepatanRow>> pantauKelas() => (_db.select(
    _db.kelasKecepatan,
  )..orderBy([(k) => OrderingTerm(expression: k.prioritas)])).watch();

  static const int janjiMaksJam = 30 * 24;

  static String? validasiKelas({
    required String nama,
    required int? janjiJam,
    required BiayaKelas biaya,
  }) {
    if (nama.trim().isEmpty) return 'Nama kelas wajib diisi';
    if (nama.trim().length > 30) return 'Nama maksimal 30 karakter';
    if (janjiJam == null || janjiJam < 1 || janjiJam > janjiMaksJam) {
      return 'Janji minimum 1 sampai $janjiMaksJam jam';
    }
    final g = BiayaKelas.validasi(biaya.jenis, biaya.nilai);
    if (g != null) return 'Biaya: $g';
    return null;
  }

  /// Menambah (id `null`) atau mengubah kelas. Kelas baru mendapat prioritas
  /// terendah, dan pasca-cuci setiap layanan disalin dari kelas yang paling
  /// lambat agar estimasi tetap aman. RB-14: hanya berlaku untuk order baru.
  Future<String> simpanKelas({
    String? id,
    required String nama,
    required BiayaKelas biaya,
    required int janjiJam,
    required bool bolehMenyalip,
    String? warna,
  }) async {
    final g = validasiKelas(nama: nama, janjiJam: janjiJam, biaya: biaya);
    if (g != null) throw GalatValidasi(g);
    final hasil = await _db.transaction(() async {
      final sama = await (_db.select(
        _db.kelasKecepatan,
      )..where((k) => k.nama.lower().equals(nama.trim().toLowerCase()))).get();
      if (sama.any((k) => k.id != id)) {
        throw const GalatValidasi('Nama kelas sudah dipakai');
      }
      final isi = KelasKecepatanCompanion(
        nama: Value(nama.trim()),
        jenisBiaya: Value(biaya.jenis.kode),
        nilaiBiaya: Value(biaya.nilai),
        janjiMinimumJam: Value(janjiJam),
        bolehMenyalip: Value(bolehMenyalip),
        warna: Value(warna),
        diubahPada: Value(sekarangMs()),
      );
      if (id != null) {
        await (_db.update(
          _db.kelasKecepatan,
        )..where((k) => k.id.equals(id))).write(isi);
        return id;
      }
      final semua = await (_db.select(
        _db.kelasKecepatan,
      )..orderBy([(k) => OrderingTerm(expression: k.prioritas)])).get();
      final idBaru = uuidBaru();
      await _db
          .into(_db.kelasKecepatan)
          .insert(
            isi.copyWith(
              id: Value(idBaru),
              prioritas: Value(semua.isEmpty ? 1 : semua.last.prioritas + 1),
            ),
          );
      if (semua.isNotEmpty) {
        final acuan = semua.last.id;
        final pasca = await (_db.select(
          _db.layananPascaCuci,
        )..where((p) => p.kelasId.equals(acuan))).get();
        for (final p in pasca) {
          await _db
              .into(_db.layananPascaCuci)
              .insert(
                LayananPascaCuciCompanion.insert(
                  layananId: p.layananId,
                  kelasId: idBaru,
                  durasiMenit: p.durasiMenit,
                ),
              );
        }
      }
      return idBaru;
    });
    // Prioritas terendah bisa berubah (SPEC 4.1).
    await _antrian.jadwalUlang();
    return hasil;
  }

  /// US-303 KP3: minimal 1 kelas aktif.
  Future<void> aturKelasAktif(String id, {required bool aktif}) async {
    await _db.transaction(() async {
      if (!aktif) {
        final lainAktif =
            await (_db.select(_db.kelasKecepatan)..where(
                  (k) => k.nonaktif.equals(false) & k.id.equals(id).not(),
                ))
                .get();
        if (lainAktif.isEmpty) {
          throw const GalatValidasi('Minimal harus ada 1 kelas aktif');
        }
      }
      await (_db.update(
        _db.kelasKecepatan,
      )..where((k) => k.id.equals(id))).write(
        KelasKecepatanCompanion(
          nonaktif: Value(!aktif),
          diubahPada: Value(sekarangMs()),
        ),
      );
    });
    await _antrian.jadwalUlang();
  }

  /// US-303 KP3: urutan prioritas diatur ulang (seret). [idUrut] dari
  /// prioritas tertinggi (1) ke terendah.
  Future<void> urutkanKelas(List<String> idUrut) async {
    await _db.transaction(() async {
      // Prioritas UNIQUE: pindahkan dulu ke angka negatif sementara.
      for (var i = 0; i < idUrut.length; i++) {
        await (_db.update(_db.kelasKecepatan)
              ..where((k) => k.id.equals(idUrut[i])))
            .write(KelasKecepatanCompanion(prioritas: Value(-(i + 1))));
      }
      for (var i = 0; i < idUrut.length; i++) {
        await (_db.update(
          _db.kelasKecepatan,
        )..where((k) => k.id.equals(idUrut[i]))).write(
          KelasKecepatanCompanion(
            prioritas: Value(i + 1),
            diubahPada: Value(sekarangMs()),
          ),
        );
      }
    });
    await _antrian.jadwalUlang();
  }

  // --------------------------------------------------- US-302 satuan hitung

  Stream<List<SatuanHitungRow>> pantauSatuan() => (_db.select(
    _db.satuanHitung,
  )..orderBy([(s) => OrderingTerm(expression: s.nama)])).watch();

  Future<void> simpanSatuan({String? id, required String nama}) =>
      _simpanNamaUnik(
        tabel: _db.satuanHitung,
        id: id,
        nama: nama,
        label: 'Satuan',
        maks: 15,
        baru: (n) => SatuanHitungCompanion.insert(nama: n),
        ubah: (n) => SatuanHitungCompanion(
          nama: Value(n),
          diubahPada: Value(sekarangMs()),
        ),
      );

  Future<void> aturSatuanAktif(String id, {required bool aktif}) async {
    await (_db.update(_db.satuanHitung)..where((s) => s.id.equals(id))).write(
      SatuanHitungCompanion(
        nonaktif: Value(!aktif),
        diubahPada: Value(sekarangMs()),
      ),
    );
  }

  // --------------------------------------------- US-305 kategori pengeluaran

  Stream<List<KategoriPengeluaranRow>> pantauKategoriPengeluaran() =>
      (_db.select(_db.kategoriPengeluaran)..orderBy([
            (k) => OrderingTerm(expression: k.nonaktif),
            (k) => OrderingTerm(expression: k.nama),
          ]))
          .watch();

  Future<void> simpanKategoriPengeluaran({String? id, required String nama}) =>
      _simpanNamaUnik(
        tabel: _db.kategoriPengeluaran,
        id: id,
        nama: nama,
        label: 'Kategori',
        maks: 40,
        baru: (n) => KategoriPengeluaranCompanion.insert(nama: n),
        ubah: (n) => KategoriPengeluaranCompanion(
          nama: Value(n),
          diubahPada: Value(sekarangMs()),
        ),
      );

  Future<void> aturKategoriAktif(String id, {required bool aktif}) async {
    await (_db.update(
      _db.kategoriPengeluaran,
    )..where((k) => k.id.equals(id))).write(
      KategoriPengeluaranCompanion(
        nonaktif: Value(!aktif),
        diubahPada: Value(sekarangMs()),
      ),
    );
  }

  /// Tabel master sederhana dengan kolom `id` & `nama` unik.
  Future<void> _simpanNamaUnik<T extends Table, R>({
    required TableInfo<T, R> tabel,
    required String? id,
    required String nama,
    required String label,
    required int maks,
    required Insertable<R> Function(String) baru,
    required Insertable<R> Function(String) ubah,
  }) async {
    final n = nama.trim();
    if (n.isEmpty) throw GalatValidasi('$label wajib diisi');
    if (n.length > maks) throw GalatValidasi('$label maksimal $maks karakter');
    final kolomId = tabel.columnsByName['id']! as GeneratedColumn<String>;
    final kolomNama = tabel.columnsByName['nama']! as GeneratedColumn<String>;
    await _db.transaction(() async {
      final sama =
          await (_db.selectOnly(tabel)
                ..addColumns([kolomId])
                ..where(kolomNama.lower().equals(n.toLowerCase())))
              .map((r) => r.read(kolomId))
              .get();
      if (sama.any((s) => s != id)) {
        throw GalatValidasi('$label "$n" sudah ada');
      }
      if (id == null) {
        await _db.into(tabel).insert(baru(n));
      } else {
        await (_db.update(
          tabel,
        )..where((_) => kolomId.equals(id))).write(ubah(n));
      }
    });
  }
}

class LayananDenganSatuan {
  const LayananDenganSatuan(this.layanan, this.satuan);
  final LayananRow layanan;
  final String? satuan;
}

/// Layanan lengkap untuk form master & order baru.
class LayananDetail {
  const LayananDetail({
    required this.layanan,
    required this.satuan,
    required this.pascaCuciMenit,
    required this.biayaKhusus,
  });

  final LayananRow layanan;
  final String? satuan;

  /// id kelas → menit.
  final Map<String, int> pascaCuciMenit;

  /// Biaya kelas yang diatur khusus untuk layanan ini (P-16).
  final Map<String, BiayaKelas> biayaKhusus;

  bool get kiloan => layanan.tipe == 'kiloan';

  /// Label satuan harga: `kg`, `pcs`, `m²`.
  String get per => kiloan ? 'kg' : (satuan ?? 'satuan');

  /// Biaya untuk [kelas]: khusus layanan bila ada, bila tidak bawaan kelas.
  BiayaKelas biayaUntuk(KelasKecepatanRow kelas) =>
      biayaKhusus[kelas.id] ?? MasterRepository.biayaBawaan(kelas);
}

/// Isian form layanan (US-301/302).
class DataLayanan {
  const DataLayanan({
    this.id,
    required this.nama,
    this.kategori = '',
    required this.tipe,
    required this.hargaRp,
    this.beratMinimalG = 0,
    this.pembulatanG = 100,
    this.satuanHitungId,
    this.izinkanDesimal = false,
    this.pakaiMesin = true,
    this.bobotSetaraG,
    this.pascaCuciMenit = const {},
    this.biaya = const {},
  });

  final String? id;
  final String nama;
  final String kategori;
  final TipeLayanan tipe;
  final int hargaRp;
  final int beratMinimalG;
  final int pembulatanG;
  final String? satuanHitungId;
  final bool izinkanDesimal;
  final bool pakaiMesin;
  final int? bobotSetaraG;
  final Map<String, int> pascaCuciMenit;
  final Map<String, BiayaKelas> biaya;
}
