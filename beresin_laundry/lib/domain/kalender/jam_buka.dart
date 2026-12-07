/// Jam buka satu hari dalam seminggu (tabel `jam_operasional`).
///
/// Waktu dinyatakan dalam menit sejak 00.00 (08.00 = 480, 20.00 = 1200).
/// Jam buka tidak boleh melewati tengah malam: `bukaMenit < tutupMenit`.
class JamBuka {
  const JamBuka({
    required this.bukaMenit,
    required this.tutupMenit,
    this.tutup = false,
  });

  /// Hari ini ditandai tutup (libur mingguan).
  const JamBuka.libur() : this(bukaMenit: 480, tutupMenit: 1200, tutup: true);

  /// Bawaan BRD/ARSITEKTUR B7: 08.00–20.00.
  static const JamBuka bawaan = JamBuka(bukaMenit: 480, tutupMenit: 1200);

  final int bukaMenit;
  final int tutupMenit;
  final bool tutup;

  int get lamaBukaMenit => tutupMenit - bukaMenit;

  /// Pesan galat dalam Bahasa Indonesia, atau `null` bila valid.
  String? validasi() {
    if (tutup) return null;
    if (bukaMenit < 0 || bukaMenit >= 24 * 60) return 'Jam buka tidak valid';
    if (tutupMenit <= 0 || tutupMenit > 24 * 60) return 'Jam tutup tidak valid';
    if (tutupMenit <= bukaMenit) return 'Jam tutup harus setelah jam buka';
    return null;
  }

  JamBuka copyWith({int? bukaMenit, int? tutupMenit, bool? tutup}) => JamBuka(
    bukaMenit: bukaMenit ?? this.bukaMenit,
    tutupMenit: tutupMenit ?? this.tutupMenit,
    tutup: tutup ?? this.tutup,
  );

  @override
  bool operator ==(Object other) =>
      other is JamBuka &&
      other.bukaMenit == bukaMenit &&
      other.tutupMenit == tutupMenit &&
      other.tutup == tutup;

  @override
  int get hashCode => Object.hash(bukaMenit, tutupMenit, tutup);

  @override
  String toString() =>
      tutup ? 'JamBuka(tutup)' : 'JamBuka($bukaMenit–$tutupMenit)';
}
