import '../kalender/aturan_jam_tutup.dart';
import '../kalender/kalender_operasional.dart';
import 'model_antrian.dart';

export 'model_antrian.dart';

/// Mesin antrian & estimasi (SPEC-Antrian bagian 3–6 dan 8).
///
/// Dart murni dan tidak membaca jam sendiri: "sekarang" selalu diberikan
/// pemanggil, sehingga hasilnya pasti dan bisa diuji (ADR-03, TC-23).
class PenjadwalAntrian {
  PenjadwalAntrian({
    required this.kalender,
    this.aturanJamTutup = const PengaturanJamTutup(),
    this.horizonHari = 60,
    required this.prioritasTerendah,
  });

  final KalenderOperasional kalender;
  final PengaturanJamTutup aturanJamTutup;

  /// SPEC 5.2 / Q-04: bawaan 60, rentang 7–180.
  final int horizonHari;

  /// Angka prioritas terbesar di antara kelas aktif (SPEC 4.1).
  final int prioritasTerendah;

  // ------------------------------------------------------------ validasi

  /// SPEC 3 langkah 3 / TC-14: pesan bila satu item tak terbagi lebih berat
  /// dari mesin aktif terbesar. `null` = boleh.
  static String? validasiKapasitas({
    required String namaItem,
    required int bobotG,
    required int? kapasitasTerbesarG,
  }) {
    if (kapasitasTerbesarG == null || bobotG <= kapasitasTerbesarG) {
      return null;
    }
    return '$namaItem (${_kg(bobotG)} kg) melebihi kapasitas mesin terbesar '
        '(${_kg(kapasitasTerbesarG)} kg).';
  }

  static String _kg(int g) {
    if (g % 1000 == 0) return '${g ~/ 1000}';
    final s = (g / 1000).toStringAsFixed(g % 100 == 0 ? 1 : 2);
    return s.replaceAll('.', ',');
  }

  // ------------------------------------------------------- prioritas (4)

  /// SPEC 4.1.
  int prioritasEfektif(OrderAntrian o) {
    if (o.bolehMenyalip) return o.prioritas;
    return o.prioritas > prioritasTerendah ? o.prioritas : prioritasTerendah;
  }

  /// SPEC 4.2: darurat → prioritas efektif → urut manual → dibuat → nota.
  int _bandingkan(OrderAntrian a, OrderAntrian b, Set<String> darurat) {
    final da = darurat.contains(a.id) ? 0 : 1;
    final db = darurat.contains(b.id) ? 0 : 1;
    if (da != db) return da - db;
    final pa = prioritasEfektif(a);
    final pb = prioritasEfektif(b);
    if (pa != pb) return pa - pb;
    final ua = a.urutManual ?? a.dibuat.millisecondsSinceEpoch;
    final ub = b.urutManual ?? b.dibuat.millisecondsSinceEpoch;
    if (ua != ub) return ua < ub ? -1 : 1;
    final c = a.dibuat.compareTo(b.dibuat);
    if (c != 0) return c;
    return a.noNota.compareTo(b.noNota);
  }

  /// Order diurutkan sesuai kunci urut 4.2 (dipakai juga untuk naik/turun
  /// antrian manual, SPEC 7.2).
  List<OrderAntrian> urutkan(
    List<OrderAntrian> order,
    Iterable<SiklusAntrian> siklus,
  ) {
    final darurat = orderDarurat(siklus);
    return [...order]..sort((a, b) => _bandingkan(a, b, darurat));
  }

  /// Order yang siklusnya dibatalkan karena mesin rusak dan belum ada siklus
  /// yang dimulai lagi sesudahnya (SPEC 7.1, TC-18).
  static Set<String> orderDarurat(Iterable<SiklusAntrian> siklus) {
    final batal = <String, DateTime>{};
    for (final s in siklus) {
      if (s.status == StatusSiklus.dibatalkan &&
          s.posisiDarurat &&
          s.dibatalkanPada != null) {
        final t = batal[s.orderId];
        if (t == null || s.dibatalkanPada!.isAfter(t)) {
          batal[s.orderId] = s.dibatalkanPada!;
        }
      }
    }
    final hasil = <String>{...batal.keys};
    for (final s in siklus) {
      if (!s.dihitungDicuci || s.mulai == null) continue;
      final t = batal[s.orderId];
      if (t != null && !s.mulai!.isBefore(t)) hasil.remove(s.orderId);
    }
    return hasil;
  }

  // ------------------------------------------------------ potongan (3)

  /// Sisa potongan order setelah dikurangi siklus Berjalan/Selesai.
  static _Sisa _sisaPotongan(OrderAntrian o, Iterable<SiklusAntrian> dicuci) {
    final unitDicuci = <String, int>{};
    var bagiDicuci = 0;
    for (final s in dicuci) {
      for (final p in s.isi) {
        if (p.utuh) {
          unitDicuci[p.kunci] = (unitDicuci[p.kunci] ?? 0) + 1;
        } else {
          bagiDicuci += p.beratG;
        }
      }
    }
    final utuh = <_Potongan>[];
    final bagi = <_Potongan>[];
    for (final i in o.item) {
      if (i.utuh) {
        final sudah = unitDicuci[i.kunci] ?? 0;
        final dipakai = sudah < i.jumlahUnit ? sudah : i.jumlahUnit;
        unitDicuci[i.kunci] = sudah - dipakai;
        for (var n = 0; n < i.jumlahUnit - dipakai; n++) {
          utuh.add(_Potongan(i.kunci, i.beratUnitG));
        }
      } else {
        final kurang = bagiDicuci < i.totalG ? bagiDicuci : i.totalG;
        bagiDicuci -= kurang;
        if (i.totalG - kurang > 0) {
          bagi.add(_Potongan(i.kunci, i.totalG - kurang));
        }
      }
    }
    // FFD: terberat dulu; seri → kunci (agar pasti).
    utuh.sort((a, b) {
      final c = b.beratG - a.beratG;
      return c != 0 ? c : a.kunci.compareTo(b.kunci);
    });
    return _Sisa(utuh, bagi);
  }

  /// SPEC 5.3 `isiSiklus`: tak terbagi first-fit decreasing, lalu sisa ruang
  /// diisi potongan dapat dibagi. Mengurangi [sisa] sesuai isi yang diambil.
  static List<IsiSiklus> _isiSiklus(_Sisa sisa, int kapasitasG) {
    final isi = <IsiSiklus>[];
    var total = 0;
    final tersisa = <_Potongan>[];
    for (final p in sisa.utuh) {
      if (total + p.beratG <= kapasitasG) {
        isi.add(IsiSiklus(kunci: p.kunci, beratG: p.beratG, utuh: true));
        total += p.beratG;
      } else {
        tersisa.add(p);
      }
    }
    sisa.utuh
      ..clear()
      ..addAll(tersisa);
    var ruang = kapasitasG - total;
    while (ruang > 0 && sisa.bagi.isNotEmpty) {
      final p = sisa.bagi.first;
      final ambil = p.beratG <= ruang ? p.beratG : ruang;
      isi.add(IsiSiklus(kunci: p.kunci, beratG: ambil, utuh: false));
      ruang -= ambil;
      if (ambil == p.beratG) {
        sisa.bagi.removeAt(0);
      } else {
        sisa.bagi[0] = _Potongan(p.kunci, p.beratG - ambil);
      }
    }
    return isi;
  }

  // --------------------------------------------------- penjadwalan (5)

  /// SPEC 5.2 `jadwalkan(sekarang)`.
  ///
  /// [order] = order aktif. [siklus] = siklus tersimpan milik order-order itu
  /// (siklus Rencana diabaikan karena selalu dibentuk ulang).
  HasilJadwal jadwalkan({
    required List<MesinCuci> mesin,
    required List<OrderAntrian> order,
    required List<SiklusAntrian> siklus,
    required DateTime sekarang,
  }) {
    final kini = DateTime(
      sekarang.year,
      sekarang.month,
      sekarang.day,
      sekarang.hour,
      sekarang.minute,
    );
    final batasHorizon = DateTime(
      kini.year,
      kini.month,
      kini.day + horizonHari,
      kini.hour,
      kini.minute,
    );
    final mesinById = {for (final m in mesin) m.id: m};
    final aktif = [
      for (final m in mesin)
        if (m.aktif) m,
    ]..sort((a, b) => a.urutan - b.urutan);

    final tersimpan = [
      for (final s in siklus)
        if (s.status != StatusSiklus.rencana) s,
    ];
    final dicuciPerOrder = <String, List<SiklusAntrian>>{};
    for (final s in tersimpan) {
      if (s.dihitungDicuci) {
        (dicuciPerOrder[s.orderId] ??= []).add(s);
      }
    }

    // 1. Waktu kosong setiap mesin aktif.
    final kosong = <String, DateTime>{};
    for (final m in aktif) {
      var t = kini;
      for (final s in tersimpan) {
        if (s.mesinId != m.id || s.status != StatusSiklus.berjalan) continue;
        final akhir = _akhirBerjalan(s, m, kini);
        if (akhir.isAfter(t)) t = akhir;
      }
      kosong[m.id] = t;
    }

    // 3. Proses order sesuai kunci urut.
    final urut = urutkan(order, tersimpan);
    final rencana = <SiklusAntrian>[];
    final sisaAwal = <String, int>{};
    final melebihi = <String>{};
    final tanpaMesin = <String>{};

    for (final o in urut) {
      final sisa = _sisaPotongan(o, dicuciPerOrder[o.id] ?? const []);
      sisaAwal[o.id] = sisa.totalG;
      if (sisa.kosong || !o.bolehDijadwalkan) continue;
      var n = 0;
      while (!sisa.kosong) {
        MesinCuci? terpilih;
        DateTime? mulaiTerpilih;
        for (final m in aktif) {
          if (o.kunciMesinId != null &&
              mesinById[o.kunciMesinId]?.aktif == true &&
              m.id != o.kunciMesinId) {
            continue;
          }
          if (!sisa.adaYangMuat(m.kapasitasG)) continue;
          final DateTime mulai;
          try {
            mulai = kalender.waktuMulaiSah(
              kosong[m.id]!,
              m.durasiMenit,
              aturanJamTutup,
            );
          } on StateError {
            continue; // durasi mesin tidak pernah muat dalam jam buka
          }
          if (mulaiTerpilih == null || mulai.isBefore(mulaiTerpilih)) {
            terpilih = m;
            mulaiTerpilih = mulai;
          }
        }
        if (terpilih == null) {
          tanpaMesin.add(o.id);
          break;
        }
        if (mulaiTerpilih!.isAfter(batasHorizon)) {
          melebihi.add(o.id);
          break;
        }
        final isi = _isiSiklus(sisa, terpilih.kapasitasG);
        final selesai = _tambahMenit(mulaiTerpilih, terpilih.durasiMenit);
        n++;
        rencana.add(
          SiklusAntrian(
            id: 'r-${o.id}-$n',
            orderId: o.id,
            mesinId: terpilih.id,
            status: StatusSiklus.rencana,
            isi: isi,
            mulai: mulaiTerpilih,
            selesai: selesai,
          ),
        );
        kosong[terpilih.id] = selesai;
      }
    }

    // 4. Estimasi (SPEC 6) & nomor antrian (SPEC 4.3).
    final punyaRencana = <String>{for (final s in rencana) s.orderId};
    final estimasi = <String, EstimasiOrder>{};
    var no = 0;
    for (final o in urut) {
      final r = [
        for (final s in rencana)
          if (s.orderId == o.id) s,
      ];
      final berjalan = [
        for (final s in dicuciPerOrder[o.id] ?? const <SiklusAntrian>[])
          if (s.status == StatusSiklus.berjalan) s,
      ];
      final selesaiSemua = [
        for (final s in dicuciPerOrder[o.id] ?? const <SiklusAntrian>[])
          if (s.status == StatusSiklus.selesai) s,
      ];
      final adaMesin = o.beratMesinG > 0;
      final belumTerjadwal =
          adaMesin &&
          (sisaAwal[o.id] ?? 0) > 0 &&
          (melebihi.contains(o.id) ||
              tanpaMesin.contains(o.id) ||
              !o.bolehDijadwalkan);

      DateTime? selesaiCuci;
      if (!adaMesin) {
        selesaiCuci = o.dibuat;
      } else if (!belumTerjadwal) {
        for (final s in r) {
          if (selesaiCuci == null || s.selesai!.isAfter(selesaiCuci)) {
            selesaiCuci = s.selesai;
          }
        }
        for (final s in berjalan) {
          final m = mesinById[s.mesinId];
          final akhir = m == null ? kini : _akhirBerjalan(s, m, kini);
          if (selesaiCuci == null || akhir.isAfter(selesaiCuci)) {
            selesaiCuci = akhir;
          }
        }
        if (r.isEmpty && berjalan.isEmpty) {
          for (final s in selesaiSemua) {
            final akhir = s.selesai ?? s.mulai;
            if (akhir != null &&
                (selesaiCuci == null || akhir.isAfter(selesaiCuci))) {
              selesaiCuci = akhir;
            }
          }
          selesaiCuci ??= o.dibuat;
        }
      }

      final antrian = selesaiCuci == null
          ? null
          : kalender.tambahMenitOperasional(selesaiCuci, o.pascaCuciMenit);
      final janji = kalender.bukaBerikutnya(
        kalender.tambahJamKalenderTanpaLibur(o.dibuat, o.janjiJam),
      );
      final terkini = antrian != null && antrian.isAfter(janji)
          ? antrian
          : janji;
      final nota = o.estimasiNota;
      DateTime? mulaiCuci;
      for (final s in [...berjalan, ...r]) {
        if (s.mulai != null &&
            (mulaiCuci == null || s.mulai!.isBefore(mulaiCuci))) {
          mulaiCuci = s.mulai;
        }
      }
      estimasi[o.id] = EstimasiOrder(
        orderId: o.id,
        noAntrian: punyaRencana.contains(o.id) ? ++no : null,
        jumlahSiklusRencana: r.length,
        mulaiCuci: mulaiCuci,
        selesaiCuci: selesaiCuci,
        estimasiAntrian: antrian,
        estimasiJanji: janji,
        estimasiTerkini: terkini,
        berisikoTerlambat:
            belumTerjadwal || (nota != null && terkini.isAfter(nota)),
        melebihiHorizon: melebihi.contains(o.id),
        tidakAdaMesin: tanpaMesin.contains(o.id),
        sedangDicuci: berjalan.isNotEmpty && r.isEmpty && !belumTerjadwal,
        sisaBeratG: sisaAwal[o.id] ?? 0,
      );
    }
    return HasilJadwal(sekarang: kini, rencana: rencana, estimasi: estimasi);
  }

  /// SPEC 5.2 langkah 1: siklus lewat waktu dianggap selesai "sekarang".
  static DateTime _akhirBerjalan(SiklusAntrian s, MesinCuci m, DateTime kini) {
    final akhir = _tambahMenit(s.mulai ?? kini, m.durasiMenit);
    return akhir.isBefore(kini) ? kini : akhir;
  }

  // ---------------------------------------------------- kapasitas (8)

  /// SPEC 8 / US-613: kuota siklus pada tanggal [hari] untuk mesin aktif,
  /// dan jumlah siklus (Rencana, Berjalan, Selesai) yang dimulai hari itu.
  ({int kuota, int terpakai}) kapasitasHarian({
    required DateTime hari,
    required List<MesinCuci> mesin,
    required List<SiklusAntrian> siklus,
  }) {
    var kuota = 0;
    for (final m in mesin) {
      if (!m.aktif) continue;
      try {
        kuota += kalender.kuotaSiklusHarian(
          hari,
          m.durasiMenit,
          aturanJamTutup,
        );
      } on ArgumentError {
        // durasi tidak valid → tidak dihitung
      }
    }
    var terpakai = 0;
    for (final s in siklus) {
      if (s.status == StatusSiklus.dibatalkan || s.mulai == null) continue;
      final m = s.mulai!;
      if (m.year == hari.year && m.month == hari.month && m.day == hari.day) {
        terpakai++;
      }
    }
    return (kuota: kuota, terpakai: terpakai);
  }

  static DateTime _tambahMenit(DateTime t, int menit) =>
      DateTime(t.year, t.month, t.day, t.hour, t.minute + menit);
}

class _Potongan {
  const _Potongan(this.kunci, this.beratG);
  final String kunci;
  final int beratG;
}

class _Sisa {
  _Sisa(this.utuh, this.bagi);

  /// Urut dari yang terberat.
  final List<_Potongan> utuh;
  final List<_Potongan> bagi;

  bool get kosong => utuh.isEmpty && bagi.isEmpty;

  int get totalG =>
      utuh.fold(0, (a, p) => a + p.beratG) +
      bagi.fold(0, (a, p) => a + p.beratG);

  /// SPEC 5.2: potongan dapat dibagi selalu muat.
  bool adaYangMuat(int kapasitasG) =>
      bagi.isNotEmpty || utuh.any((p) => p.beratG <= kapasitasG);
}
