/// Batas & validasi pengaturan (US-203, US-205, US-206).
///
/// Semua pesan galat dalam Bahasa Indonesia sederhana, langsung ditampilkan
/// di bawah kolom isian.
class AturanPengaturan {
  const AturanPengaturan._();

  // US-205 KP3 / Q-04
  static const int horizonBawaan = 60;
  static const int horizonMin = 7;
  static const int horizonMaks = 180;

  // US-205 KP1
  static const int toleransiMin = 1;
  static const int toleransiMaks = 180;

  // US-206 KP1
  static const int batasBelumDiambilBawaan = 7;
  static const int batasTindakLanjutBawaan = 30;
  static const int batasHariMaks = 365;

  static const int panjangNamaMaks = 60;

  static String? validasiNamaLaundry(String? nama) {
    final n = nama?.trim() ?? '';
    if (n.isEmpty) return 'Nama laundry wajib diisi';
    if (n.length > panjangNamaMaks) {
      return 'Nama maksimal $panjangNamaMaks karakter';
    }
    return null;
  }

  // Feedback owner Sprint 1 (8 Des 2026): No. HP 10–13 digit.
  static const int panjangNoHpMin = 10;
  static const int panjangNoHpMaks = 13;

  /// No. HP boleh kosong. Bila diisi: boleh diawali `0` / `62` / `+62`;
  /// panjangnya dihitung dalam bentuk tersimpan `08…` dan harus
  /// [panjangNoHpMin]–[panjangNoHpMaks] digit.
  static String? validasiNoHp(String? noHp) {
    final mentah = (noHp ?? '').replaceAll(RegExp(r'[\s\-()]'), '');
    if (mentah.isEmpty) return null;
    if (!RegExp(r'^\+?\d+$').hasMatch(mentah)) {
      return 'Nomor HP hanya boleh berisi angka';
    }
    final s = normalisasiNoHp(mentah);
    if (!s.startsWith('0')) {
      return 'Nomor HP diawali 0, 62, atau +62 (contoh: 0812 3456 7890)';
    }
    if (s.length < panjangNoHpMin) {
      return 'Nomor HP minimal $panjangNoHpMin digit';
    }
    if (s.length > panjangNoHpMaks) {
      return 'Nomor HP maksimal $panjangNoHpMaks digit';
    }
    return null;
  }

  /// `+62 812-3456` / `62812…` → `0812…` (ARSITEKTUR B4 `no_hp`).
  static String normalisasiNoHp(String noHp) {
    var s = noHp.replaceAll(RegExp(r'[\s\-()]'), '');
    if (s.startsWith('+62')) s = '0${s.substring(3)}';
    if (s.startsWith('62')) s = '0${s.substring(2)}';
    return s;
  }

  static String? validasiHorizon(int? hari) {
    if (hari == null) return 'Wajib diisi';
    if (hari < horizonMin || hari > horizonMaks) {
      return 'Isi antara $horizonMin dan $horizonMaks hari';
    }
    return null;
  }

  static String? validasiToleransi(int? menit) {
    if (menit == null) return 'Wajib diisi';
    if (menit < toleransiMin || menit > toleransiMaks) {
      return 'Isi antara $toleransiMin dan $toleransiMaks menit';
    }
    return null;
  }

  /// US-206 KP1: batas kedua harus lebih besar dari batas pertama.
  static String? validasiBatasTidakDiambil({
    required int? belumDiambil,
    required int? tindakLanjut,
  }) {
    if (belumDiambil == null || tindakLanjut == null) return 'Wajib diisi';
    if (belumDiambil < 1 || tindakLanjut < 1) return 'Minimal 1 hari';
    if (belumDiambil > batasHariMaks || tindakLanjut > batasHariMaks) {
      return 'Maksimal $batasHariMaks hari';
    }
    if (tindakLanjut <= belumDiambil) {
      return '"Perlu Tindak Lanjut" harus lebih lama dari "Belum Diambil"';
    }
    return null;
  }
}
