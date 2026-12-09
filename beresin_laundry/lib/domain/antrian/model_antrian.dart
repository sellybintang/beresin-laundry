/// Model data mesin antrian (SPEC-Antrian bagian 1, 3, 10).
///
/// Semua kelas di sini Dart murni dan tidak bisa diubah (immutable), agar
/// hasil penjadwalan selalu sama untuk data yang sama (TC-23).
library;

/// Status siklus (SPEC 1): `Rencana` → `Berjalan` → `Selesai`, atau
/// `Dibatalkan`.
enum StatusSiklus {
  rencana('rencana'),
  berjalan('berjalan'),
  selesai('selesai'),
  dibatalkan('dibatalkan');

  const StatusSiklus(this.kode);

  /// Nilai kolom `siklus.status`.
  final String kode;

  static StatusSiklus dariKode(String kode) => StatusSiklus.values.firstWhere(
    (s) => s.kode == kode,
    orElse: () => throw ArgumentError.value(kode, 'kode', 'status siklus'),
  );
}

/// Mesin cuci yang ikut dijadwalkan.
class MesinCuci {
  const MesinCuci({
    required this.id,
    required this.nama,
    required this.urutan,
    required this.kapasitasG,
    required this.durasiMenit,
    this.aktif = true,
  });

  final String id;
  final String nama;

  /// Penentu seri: urutan kecil menang (SPEC 5.2, Q-02).
  final int urutan;
  final int kapasitasG;
  final int durasiMenit;

  /// `false` untuk mesin Rusak / Perawatan / nonaktif.
  final bool aktif;

  MesinCuci denganAktif(bool aktifBaru) => MesinCuci(
    id: id,
    nama: nama,
    urutan: urutan,
    kapasitasG: kapasitasG,
    durasiMenit: durasiMenit,
    aktif: aktifBaru,
  );
}

/// Satu layanan order yang masuk mesin (SPEC 3).
///
/// [kunci] mengenali layanan di dalam order (id layanan), dipakai untuk
/// menghitung unit yang sudah dicuci meskipun baris order diubah.
class ItemMesin {
  /// Kiloan pakai mesin, atau satuan desimal (mis. m²): bisa dibagi bebas.
  const ItemMesin.dapatDibagi({required this.kunci, required int beratG})
    : beratUnitG = beratG,
      jumlahUnit = 1,
      utuh = false;

  /// Satuan tak terbagi: [jumlahUnit] potongan masing-masing [bobotG].
  const ItemMesin.utuh({
    required this.kunci,
    required int bobotG,
    required this.jumlahUnit,
  }) : beratUnitG = bobotG,
       utuh = true;

  final String kunci;

  /// Berat total (dapat dibagi) atau bobot per unit (utuh).
  final int beratUnitG;
  final int jumlahUnit;
  final bool utuh;

  int get totalG => beratUnitG * jumlahUnit;
}

/// Satu potongan di dalam siklus (kolom `siklus.isi`).
class IsiSiklus {
  const IsiSiklus({
    required this.kunci,
    required this.beratG,
    required this.utuh,
  });

  factory IsiSiklus.dariJson(Map<String, Object?> j) => IsiSiklus(
    kunci: j['layanan_id']! as String,
    beratG: j['berat_g']! as int,
    utuh: j['utuh']! as bool,
  );

  final String kunci;
  final int beratG;
  final bool utuh;

  Map<String, Object?> keJson() => {
    'layanan_id': kunci,
    'berat_g': beratG,
    'utuh': utuh,
  };

  @override
  bool operator ==(Object other) =>
      other is IsiSiklus &&
      other.kunci == kunci &&
      other.beratG == beratG &&
      other.utuh == utuh;

  @override
  int get hashCode => Object.hash(kunci, beratG, utuh);

  @override
  String toString() => '$kunci:$beratG${utuh ? 'u' : ''}';
}

/// Order yang masih aktif (belum Siap Diambil, Selesai, atau Dibatalkan).
class OrderAntrian {
  const OrderAntrian({
    required this.id,
    required this.noNota,
    required this.dibuat,
    required this.prioritas,
    required this.bolehMenyalip,
    required this.janjiJam,
    required this.pascaCuciMenit,
    required this.item,
    this.estimasiNota,
    this.urutManual,
    this.kunciMesinId,
    this.bolehDijadwalkan = true,
  });

  final String id;
  final String noNota;
  final DateTime dibuat;

  /// Salinan kelas saat order dibuat (RB-14).
  final int prioritas;
  final bool bolehMenyalip;
  final int janjiJam;

  /// Pasca-cuci terlama di order untuk kelasnya (SPEC 6).
  final int pascaCuciMenit;

  /// Hanya layanan yang memakai mesin.
  final List<ItemMesin> item;

  /// `null` saat pratinjau order baru.
  final DateTime? estimasiNota;

  /// Atur antrian manual (SPEC 7.2); bawaan = waktu dibuat.
  final int? urutManual;

  /// Siklus berikutnya hanya boleh di mesin ini (SPEC 7.2).
  final String? kunciMesinId;

  /// `false` bila order sudah diambil sebelum siap (SPEC 7.3): tidak ada
  /// siklus baru.
  final bool bolehDijadwalkan;

  int get beratMesinG => item.fold(0, (a, i) => a + i.totalG);
}

/// Siklus yang sudah tersimpan atau hasil penjadwalan.
class SiklusAntrian {
  const SiklusAntrian({
    required this.id,
    required this.orderId,
    required this.mesinId,
    required this.status,
    required this.isi,
    this.mulai,
    this.selesai,
    this.posisiDarurat = false,
    this.dibatalkanPada,
  });

  final String id;
  final String orderId;
  final String mesinId;
  final StatusSiklus status;
  final List<IsiSiklus> isi;

  /// Rencana: mulai rencana. Berjalan/Selesai: mulai aktual.
  final DateTime? mulai;

  /// Rencana: selesai rencana. Selesai: selesai aktual. Berjalan: `null`
  /// (dihitung dari durasi mesin).
  final DateTime? selesai;

  /// Siklus yang dibatalkan karena mesin rusak (SPEC 7.1, US-610).
  final bool posisiDarurat;
  final DateTime? dibatalkanPada;

  int get beratG => isi.fold(0, (a, p) => a + p.beratG);

  bool get dihitungDicuci =>
      status == StatusSiklus.berjalan || status == StatusSiklus.selesai;

  SiklusAntrian salin({
    StatusSiklus? status,
    String? mesinId,
    DateTime? mulai,
    DateTime? selesai,
    bool hapusSelesai = false,
    bool? posisiDarurat,
    DateTime? dibatalkanPada,
  }) => SiklusAntrian(
    id: id,
    orderId: orderId,
    mesinId: mesinId ?? this.mesinId,
    status: status ?? this.status,
    isi: isi,
    mulai: mulai ?? this.mulai,
    selesai: hapusSelesai ? null : (selesai ?? this.selesai),
    posisiDarurat: posisiDarurat ?? this.posisiDarurat,
    dibatalkanPada: dibatalkanPada ?? this.dibatalkanPada,
  );

  @override
  bool operator ==(Object other) =>
      other is SiklusAntrian &&
      other.id == id &&
      other.orderId == orderId &&
      other.mesinId == mesinId &&
      other.status == status &&
      _samaList(other.isi, isi) &&
      other.mulai == mulai &&
      other.selesai == selesai &&
      other.posisiDarurat == posisiDarurat &&
      other.dibatalkanPada == dibatalkanPada;

  @override
  int get hashCode => Object.hash(
    id,
    orderId,
    mesinId,
    status,
    Object.hashAll(isi),
    mulai,
    selesai,
  );

  @override
  String toString() =>
      'Siklus($orderId@$mesinId ${status.kode} $beratG g $mulai–$selesai)';
}

bool _samaList<T>(List<T> a, List<T> b) {
  if (a.length != b.length) return false;
  for (var i = 0; i < a.length; i++) {
    if (a[i] != b[i]) return false;
  }
  return true;
}

/// Hasil estimasi satu order (SPEC 4.3, 6).
class EstimasiOrder {
  const EstimasiOrder({
    required this.orderId,
    required this.noAntrian,
    required this.jumlahSiklusRencana,
    required this.mulaiCuci,
    required this.selesaiCuci,
    required this.estimasiAntrian,
    required this.estimasiJanji,
    required this.estimasiTerkini,
    required this.berisikoTerlambat,
    required this.melebihiHorizon,
    required this.tidakAdaMesin,
    required this.sedangDicuci,
    required this.sisaBeratG,
  });

  final String orderId;

  /// Posisi di antara order yang masih punya siklus Rencana (mulai 1);
  /// `null` bila tidak ada siklus Rencana.
  final int? noAntrian;
  final int jumlahSiklusRencana;

  /// Mulai siklus Rencana paling awal (pratinjau "estimasi mulai cuci").
  final DateTime? mulaiCuci;
  final DateTime? selesaiCuci;
  final DateTime? estimasiAntrian;
  final DateTime estimasiJanji;
  final DateTime estimasiTerkini;
  final bool berisikoTerlambat;

  /// Sebagian/semua siklus melewati horizon antrian (SPEC 5.2, TC-24).
  final bool melebihiHorizon;

  /// Tidak ada mesin aktif yang bisa memuat sisa cucian (SPEC 7.4, TC-20).
  final bool tidakAdaMesin;

  /// Semua sisa cucian sedang di mesin (SPEC 4.3 "Sedang dicuci").
  final bool sedangDicuci;

  /// Berat mesin yang belum dicuci / belum berjalan (sebelum direncanakan).
  final int sisaBeratG;

  /// Peringatan antrian penuh di pratinjau (SPEC 6, US-607 KP2).
  bool get antrianPenuh =>
      estimasiAntrian != null && estimasiAntrian!.isAfter(estimasiJanji);

  /// Seluruh sisa cucian sudah punya jadwal.
  bool get terjadwal => !melebihiHorizon && !tidakAdaMesin;
}

/// Hasil satu kali penjadwalan.
class HasilJadwal {
  const HasilJadwal({
    required this.sekarang,
    required this.rencana,
    required this.estimasi,
  });

  final DateTime sekarang;

  /// Siklus Rencana baru (menggantikan semua siklus Rencana lama).
  final List<SiklusAntrian> rencana;

  /// Per id order aktif.
  final Map<String, EstimasiOrder> estimasi;

  List<SiklusAntrian> rencanaOrder(String orderId) => [
    for (final s in rencana)
      if (s.orderId == orderId) s,
  ];
}
