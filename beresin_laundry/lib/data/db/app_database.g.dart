// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $PengaturanTable extends Pengaturan
    with TableInfo<$PengaturanTable, PengaturanRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PengaturanTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _dibuatPadaMeta = const VerificationMeta(
    'dibuatPada',
  );
  @override
  late final GeneratedColumn<int> dibuatPada = GeneratedColumn<int>(
    'dibuat_pada',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: sekarangMs,
  );
  static const VerificationMeta _diubahPadaMeta = const VerificationMeta(
    'diubahPada',
  );
  @override
  late final GeneratedColumn<int> diubahPada = GeneratedColumn<int>(
    'diubah_pada',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: sekarangMs,
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('utama'),
  );
  static const VerificationMeta _namaLaundryMeta = const VerificationMeta(
    'namaLaundry',
  );
  @override
  late final GeneratedColumn<String> namaLaundry = GeneratedColumn<String>(
    'nama_laundry',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _alamatMeta = const VerificationMeta('alamat');
  @override
  late final GeneratedColumn<String> alamat = GeneratedColumn<String>(
    'alamat',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _noHpMeta = const VerificationMeta('noHp');
  @override
  late final GeneratedColumn<String> noHp = GeneratedColumn<String>(
    'no_hp',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _logoPathMeta = const VerificationMeta(
    'logoPath',
  );
  @override
  late final GeneratedColumn<String> logoPath = GeneratedColumn<String>(
    'logo_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _catatanKakiNotaMeta = const VerificationMeta(
    'catatanKakiNota',
  );
  @override
  late final GeneratedColumn<String> catatanKakiNota = GeneratedColumn<String>(
    'catatan_kaki_nota',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _prefixNotaMeta = const VerificationMeta(
    'prefixNota',
  );
  @override
  late final GeneratedColumn<String> prefixNota = GeneratedColumn<String>(
    'prefix_nota',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('BRS'),
  );
  static const VerificationMeta _aturanJamTutupMeta = const VerificationMeta(
    'aturanJamTutup',
  );
  @override
  late final GeneratedColumn<String> aturanJamTutup = GeneratedColumn<String>(
    'aturan_jam_tutup',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('toleransi'),
  );
  static const VerificationMeta _toleransiMenitMeta = const VerificationMeta(
    'toleransiMenit',
  );
  @override
  late final GeneratedColumn<int> toleransiMenit = GeneratedColumn<int>(
    'toleransi_menit',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(30),
  );
  static const VerificationMeta _horizonAntrianHariMeta =
      const VerificationMeta('horizonAntrianHari');
  @override
  late final GeneratedColumn<int> horizonAntrianHari = GeneratedColumn<int>(
    'horizon_antrian_hari',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(60),
  );
  static const VerificationMeta _batasBelumDiambilHariMeta =
      const VerificationMeta('batasBelumDiambilHari');
  @override
  late final GeneratedColumn<int> batasBelumDiambilHari = GeneratedColumn<int>(
    'batas_belum_diambil_hari',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(7),
  );
  static const VerificationMeta _batasTindakLanjutHariMeta =
      const VerificationMeta('batasTindakLanjutHari');
  @override
  late final GeneratedColumn<int> batasTindakLanjutHari = GeneratedColumn<int>(
    'batas_tindak_lanjut_hari',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(30),
  );
  static const VerificationMeta _cetakOtomatisPengambilanMeta =
      const VerificationMeta('cetakOtomatisPengambilan');
  @override
  late final GeneratedColumn<bool> cetakOtomatisPengambilan =
      GeneratedColumn<bool>(
        'cetak_otomatis_pengambilan',
        aliasedName,
        false,
        type: DriftSqlType.bool,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("cetak_otomatis_pengambilan" IN (0, 1))',
        ),
        defaultValue: const Constant(true),
      );
  static const VerificationMeta _pinHashMeta = const VerificationMeta(
    'pinHash',
  );
  @override
  late final GeneratedColumn<String> pinHash = GeneratedColumn<String>(
    'pin_hash',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pinSaltMeta = const VerificationMeta(
    'pinSalt',
  );
  @override
  late final GeneratedColumn<String> pinSalt = GeneratedColumn<String>(
    'pin_salt',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pinGagalMeta = const VerificationMeta(
    'pinGagal',
  );
  @override
  late final GeneratedColumn<int> pinGagal = GeneratedColumn<int>(
    'pin_gagal',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _pinTerkunciSampaiMeta = const VerificationMeta(
    'pinTerkunciSampai',
  );
  @override
  late final GeneratedColumn<int> pinTerkunciSampai = GeneratedColumn<int>(
    'pin_terkunci_sampai',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _setupSelesaiMeta = const VerificationMeta(
    'setupSelesai',
  );
  @override
  late final GeneratedColumn<bool> setupSelesai = GeneratedColumn<bool>(
    'setup_selesai',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("setup_selesai" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _langkahSetupMeta = const VerificationMeta(
    'langkahSetup',
  );
  @override
  late final GeneratedColumn<int> langkahSetup = GeneratedColumn<int>(
    'langkah_setup',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    dibuatPada,
    diubahPada,
    id,
    namaLaundry,
    alamat,
    noHp,
    logoPath,
    catatanKakiNota,
    prefixNota,
    aturanJamTutup,
    toleransiMenit,
    horizonAntrianHari,
    batasBelumDiambilHari,
    batasTindakLanjutHari,
    cetakOtomatisPengambilan,
    pinHash,
    pinSalt,
    pinGagal,
    pinTerkunciSampai,
    setupSelesai,
    langkahSetup,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pengaturan';
  @override
  VerificationContext validateIntegrity(
    Insertable<PengaturanRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('dibuat_pada')) {
      context.handle(
        _dibuatPadaMeta,
        dibuatPada.isAcceptableOrUnknown(data['dibuat_pada']!, _dibuatPadaMeta),
      );
    }
    if (data.containsKey('diubah_pada')) {
      context.handle(
        _diubahPadaMeta,
        diubahPada.isAcceptableOrUnknown(data['diubah_pada']!, _diubahPadaMeta),
      );
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('nama_laundry')) {
      context.handle(
        _namaLaundryMeta,
        namaLaundry.isAcceptableOrUnknown(
          data['nama_laundry']!,
          _namaLaundryMeta,
        ),
      );
    }
    if (data.containsKey('alamat')) {
      context.handle(
        _alamatMeta,
        alamat.isAcceptableOrUnknown(data['alamat']!, _alamatMeta),
      );
    }
    if (data.containsKey('no_hp')) {
      context.handle(
        _noHpMeta,
        noHp.isAcceptableOrUnknown(data['no_hp']!, _noHpMeta),
      );
    }
    if (data.containsKey('logo_path')) {
      context.handle(
        _logoPathMeta,
        logoPath.isAcceptableOrUnknown(data['logo_path']!, _logoPathMeta),
      );
    }
    if (data.containsKey('catatan_kaki_nota')) {
      context.handle(
        _catatanKakiNotaMeta,
        catatanKakiNota.isAcceptableOrUnknown(
          data['catatan_kaki_nota']!,
          _catatanKakiNotaMeta,
        ),
      );
    }
    if (data.containsKey('prefix_nota')) {
      context.handle(
        _prefixNotaMeta,
        prefixNota.isAcceptableOrUnknown(data['prefix_nota']!, _prefixNotaMeta),
      );
    }
    if (data.containsKey('aturan_jam_tutup')) {
      context.handle(
        _aturanJamTutupMeta,
        aturanJamTutup.isAcceptableOrUnknown(
          data['aturan_jam_tutup']!,
          _aturanJamTutupMeta,
        ),
      );
    }
    if (data.containsKey('toleransi_menit')) {
      context.handle(
        _toleransiMenitMeta,
        toleransiMenit.isAcceptableOrUnknown(
          data['toleransi_menit']!,
          _toleransiMenitMeta,
        ),
      );
    }
    if (data.containsKey('horizon_antrian_hari')) {
      context.handle(
        _horizonAntrianHariMeta,
        horizonAntrianHari.isAcceptableOrUnknown(
          data['horizon_antrian_hari']!,
          _horizonAntrianHariMeta,
        ),
      );
    }
    if (data.containsKey('batas_belum_diambil_hari')) {
      context.handle(
        _batasBelumDiambilHariMeta,
        batasBelumDiambilHari.isAcceptableOrUnknown(
          data['batas_belum_diambil_hari']!,
          _batasBelumDiambilHariMeta,
        ),
      );
    }
    if (data.containsKey('batas_tindak_lanjut_hari')) {
      context.handle(
        _batasTindakLanjutHariMeta,
        batasTindakLanjutHari.isAcceptableOrUnknown(
          data['batas_tindak_lanjut_hari']!,
          _batasTindakLanjutHariMeta,
        ),
      );
    }
    if (data.containsKey('cetak_otomatis_pengambilan')) {
      context.handle(
        _cetakOtomatisPengambilanMeta,
        cetakOtomatisPengambilan.isAcceptableOrUnknown(
          data['cetak_otomatis_pengambilan']!,
          _cetakOtomatisPengambilanMeta,
        ),
      );
    }
    if (data.containsKey('pin_hash')) {
      context.handle(
        _pinHashMeta,
        pinHash.isAcceptableOrUnknown(data['pin_hash']!, _pinHashMeta),
      );
    }
    if (data.containsKey('pin_salt')) {
      context.handle(
        _pinSaltMeta,
        pinSalt.isAcceptableOrUnknown(data['pin_salt']!, _pinSaltMeta),
      );
    }
    if (data.containsKey('pin_gagal')) {
      context.handle(
        _pinGagalMeta,
        pinGagal.isAcceptableOrUnknown(data['pin_gagal']!, _pinGagalMeta),
      );
    }
    if (data.containsKey('pin_terkunci_sampai')) {
      context.handle(
        _pinTerkunciSampaiMeta,
        pinTerkunciSampai.isAcceptableOrUnknown(
          data['pin_terkunci_sampai']!,
          _pinTerkunciSampaiMeta,
        ),
      );
    }
    if (data.containsKey('setup_selesai')) {
      context.handle(
        _setupSelesaiMeta,
        setupSelesai.isAcceptableOrUnknown(
          data['setup_selesai']!,
          _setupSelesaiMeta,
        ),
      );
    }
    if (data.containsKey('langkah_setup')) {
      context.handle(
        _langkahSetupMeta,
        langkahSetup.isAcceptableOrUnknown(
          data['langkah_setup']!,
          _langkahSetupMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PengaturanRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PengaturanRow(
      dibuatPada: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}dibuat_pada'],
      )!,
      diubahPada: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}diubah_pada'],
      )!,
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      namaLaundry: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nama_laundry'],
      )!,
      alamat: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}alamat'],
      ),
      noHp: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}no_hp'],
      ),
      logoPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}logo_path'],
      ),
      catatanKakiNota: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}catatan_kaki_nota'],
      ),
      prefixNota: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}prefix_nota'],
      )!,
      aturanJamTutup: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}aturan_jam_tutup'],
      )!,
      toleransiMenit: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}toleransi_menit'],
      )!,
      horizonAntrianHari: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}horizon_antrian_hari'],
      )!,
      batasBelumDiambilHari: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}batas_belum_diambil_hari'],
      )!,
      batasTindakLanjutHari: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}batas_tindak_lanjut_hari'],
      )!,
      cetakOtomatisPengambilan: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}cetak_otomatis_pengambilan'],
      )!,
      pinHash: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pin_hash'],
      ),
      pinSalt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pin_salt'],
      ),
      pinGagal: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pin_gagal'],
      )!,
      pinTerkunciSampai: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pin_terkunci_sampai'],
      ),
      setupSelesai: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}setup_selesai'],
      )!,
      langkahSetup: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}langkah_setup'],
      )!,
    );
  }

  @override
  $PengaturanTable createAlias(String alias) {
    return $PengaturanTable(attachedDatabase, alias);
  }
}

class PengaturanRow extends DataClass implements Insertable<PengaturanRow> {
  final int dibuatPada;
  final int diubahPada;
  final String id;
  final String namaLaundry;
  final String? alamat;
  final String? noHp;
  final String? logoPath;
  final String? catatanKakiNota;
  final String prefixNota;
  final String aturanJamTutup;
  final int toleransiMenit;
  final int horizonAntrianHari;
  final int batasBelumDiambilHari;
  final int batasTindakLanjutHari;
  final bool cetakOtomatisPengambilan;
  final String? pinHash;
  final String? pinSalt;

  /// Jumlah PIN salah berturut-turut (jeda bertahap, ARSITEKTUR A6).
  final int pinGagal;

  /// Epoch ms; PIN tidak bisa dicoba sebelum waktu ini.
  final int? pinTerkunciSampai;
  final bool setupSelesai;

  /// Langkah wizard terakhir (0–4), agar wizard lanjut setelah aplikasi
  /// ditutup (USERFLOW F01).
  final int langkahSetup;
  const PengaturanRow({
    required this.dibuatPada,
    required this.diubahPada,
    required this.id,
    required this.namaLaundry,
    this.alamat,
    this.noHp,
    this.logoPath,
    this.catatanKakiNota,
    required this.prefixNota,
    required this.aturanJamTutup,
    required this.toleransiMenit,
    required this.horizonAntrianHari,
    required this.batasBelumDiambilHari,
    required this.batasTindakLanjutHari,
    required this.cetakOtomatisPengambilan,
    this.pinHash,
    this.pinSalt,
    required this.pinGagal,
    this.pinTerkunciSampai,
    required this.setupSelesai,
    required this.langkahSetup,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['dibuat_pada'] = Variable<int>(dibuatPada);
    map['diubah_pada'] = Variable<int>(diubahPada);
    map['id'] = Variable<String>(id);
    map['nama_laundry'] = Variable<String>(namaLaundry);
    if (!nullToAbsent || alamat != null) {
      map['alamat'] = Variable<String>(alamat);
    }
    if (!nullToAbsent || noHp != null) {
      map['no_hp'] = Variable<String>(noHp);
    }
    if (!nullToAbsent || logoPath != null) {
      map['logo_path'] = Variable<String>(logoPath);
    }
    if (!nullToAbsent || catatanKakiNota != null) {
      map['catatan_kaki_nota'] = Variable<String>(catatanKakiNota);
    }
    map['prefix_nota'] = Variable<String>(prefixNota);
    map['aturan_jam_tutup'] = Variable<String>(aturanJamTutup);
    map['toleransi_menit'] = Variable<int>(toleransiMenit);
    map['horizon_antrian_hari'] = Variable<int>(horizonAntrianHari);
    map['batas_belum_diambil_hari'] = Variable<int>(batasBelumDiambilHari);
    map['batas_tindak_lanjut_hari'] = Variable<int>(batasTindakLanjutHari);
    map['cetak_otomatis_pengambilan'] = Variable<bool>(
      cetakOtomatisPengambilan,
    );
    if (!nullToAbsent || pinHash != null) {
      map['pin_hash'] = Variable<String>(pinHash);
    }
    if (!nullToAbsent || pinSalt != null) {
      map['pin_salt'] = Variable<String>(pinSalt);
    }
    map['pin_gagal'] = Variable<int>(pinGagal);
    if (!nullToAbsent || pinTerkunciSampai != null) {
      map['pin_terkunci_sampai'] = Variable<int>(pinTerkunciSampai);
    }
    map['setup_selesai'] = Variable<bool>(setupSelesai);
    map['langkah_setup'] = Variable<int>(langkahSetup);
    return map;
  }

  PengaturanCompanion toCompanion(bool nullToAbsent) {
    return PengaturanCompanion(
      dibuatPada: Value(dibuatPada),
      diubahPada: Value(diubahPada),
      id: Value(id),
      namaLaundry: Value(namaLaundry),
      alamat: alamat == null && nullToAbsent
          ? const Value.absent()
          : Value(alamat),
      noHp: noHp == null && nullToAbsent ? const Value.absent() : Value(noHp),
      logoPath: logoPath == null && nullToAbsent
          ? const Value.absent()
          : Value(logoPath),
      catatanKakiNota: catatanKakiNota == null && nullToAbsent
          ? const Value.absent()
          : Value(catatanKakiNota),
      prefixNota: Value(prefixNota),
      aturanJamTutup: Value(aturanJamTutup),
      toleransiMenit: Value(toleransiMenit),
      horizonAntrianHari: Value(horizonAntrianHari),
      batasBelumDiambilHari: Value(batasBelumDiambilHari),
      batasTindakLanjutHari: Value(batasTindakLanjutHari),
      cetakOtomatisPengambilan: Value(cetakOtomatisPengambilan),
      pinHash: pinHash == null && nullToAbsent
          ? const Value.absent()
          : Value(pinHash),
      pinSalt: pinSalt == null && nullToAbsent
          ? const Value.absent()
          : Value(pinSalt),
      pinGagal: Value(pinGagal),
      pinTerkunciSampai: pinTerkunciSampai == null && nullToAbsent
          ? const Value.absent()
          : Value(pinTerkunciSampai),
      setupSelesai: Value(setupSelesai),
      langkahSetup: Value(langkahSetup),
    );
  }

  factory PengaturanRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PengaturanRow(
      dibuatPada: serializer.fromJson<int>(json['dibuatPada']),
      diubahPada: serializer.fromJson<int>(json['diubahPada']),
      id: serializer.fromJson<String>(json['id']),
      namaLaundry: serializer.fromJson<String>(json['namaLaundry']),
      alamat: serializer.fromJson<String?>(json['alamat']),
      noHp: serializer.fromJson<String?>(json['noHp']),
      logoPath: serializer.fromJson<String?>(json['logoPath']),
      catatanKakiNota: serializer.fromJson<String?>(json['catatanKakiNota']),
      prefixNota: serializer.fromJson<String>(json['prefixNota']),
      aturanJamTutup: serializer.fromJson<String>(json['aturanJamTutup']),
      toleransiMenit: serializer.fromJson<int>(json['toleransiMenit']),
      horizonAntrianHari: serializer.fromJson<int>(json['horizonAntrianHari']),
      batasBelumDiambilHari: serializer.fromJson<int>(
        json['batasBelumDiambilHari'],
      ),
      batasTindakLanjutHari: serializer.fromJson<int>(
        json['batasTindakLanjutHari'],
      ),
      cetakOtomatisPengambilan: serializer.fromJson<bool>(
        json['cetakOtomatisPengambilan'],
      ),
      pinHash: serializer.fromJson<String?>(json['pinHash']),
      pinSalt: serializer.fromJson<String?>(json['pinSalt']),
      pinGagal: serializer.fromJson<int>(json['pinGagal']),
      pinTerkunciSampai: serializer.fromJson<int?>(json['pinTerkunciSampai']),
      setupSelesai: serializer.fromJson<bool>(json['setupSelesai']),
      langkahSetup: serializer.fromJson<int>(json['langkahSetup']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'dibuatPada': serializer.toJson<int>(dibuatPada),
      'diubahPada': serializer.toJson<int>(diubahPada),
      'id': serializer.toJson<String>(id),
      'namaLaundry': serializer.toJson<String>(namaLaundry),
      'alamat': serializer.toJson<String?>(alamat),
      'noHp': serializer.toJson<String?>(noHp),
      'logoPath': serializer.toJson<String?>(logoPath),
      'catatanKakiNota': serializer.toJson<String?>(catatanKakiNota),
      'prefixNota': serializer.toJson<String>(prefixNota),
      'aturanJamTutup': serializer.toJson<String>(aturanJamTutup),
      'toleransiMenit': serializer.toJson<int>(toleransiMenit),
      'horizonAntrianHari': serializer.toJson<int>(horizonAntrianHari),
      'batasBelumDiambilHari': serializer.toJson<int>(batasBelumDiambilHari),
      'batasTindakLanjutHari': serializer.toJson<int>(batasTindakLanjutHari),
      'cetakOtomatisPengambilan': serializer.toJson<bool>(
        cetakOtomatisPengambilan,
      ),
      'pinHash': serializer.toJson<String?>(pinHash),
      'pinSalt': serializer.toJson<String?>(pinSalt),
      'pinGagal': serializer.toJson<int>(pinGagal),
      'pinTerkunciSampai': serializer.toJson<int?>(pinTerkunciSampai),
      'setupSelesai': serializer.toJson<bool>(setupSelesai),
      'langkahSetup': serializer.toJson<int>(langkahSetup),
    };
  }

  PengaturanRow copyWith({
    int? dibuatPada,
    int? diubahPada,
    String? id,
    String? namaLaundry,
    Value<String?> alamat = const Value.absent(),
    Value<String?> noHp = const Value.absent(),
    Value<String?> logoPath = const Value.absent(),
    Value<String?> catatanKakiNota = const Value.absent(),
    String? prefixNota,
    String? aturanJamTutup,
    int? toleransiMenit,
    int? horizonAntrianHari,
    int? batasBelumDiambilHari,
    int? batasTindakLanjutHari,
    bool? cetakOtomatisPengambilan,
    Value<String?> pinHash = const Value.absent(),
    Value<String?> pinSalt = const Value.absent(),
    int? pinGagal,
    Value<int?> pinTerkunciSampai = const Value.absent(),
    bool? setupSelesai,
    int? langkahSetup,
  }) => PengaturanRow(
    dibuatPada: dibuatPada ?? this.dibuatPada,
    diubahPada: diubahPada ?? this.diubahPada,
    id: id ?? this.id,
    namaLaundry: namaLaundry ?? this.namaLaundry,
    alamat: alamat.present ? alamat.value : this.alamat,
    noHp: noHp.present ? noHp.value : this.noHp,
    logoPath: logoPath.present ? logoPath.value : this.logoPath,
    catatanKakiNota: catatanKakiNota.present
        ? catatanKakiNota.value
        : this.catatanKakiNota,
    prefixNota: prefixNota ?? this.prefixNota,
    aturanJamTutup: aturanJamTutup ?? this.aturanJamTutup,
    toleransiMenit: toleransiMenit ?? this.toleransiMenit,
    horizonAntrianHari: horizonAntrianHari ?? this.horizonAntrianHari,
    batasBelumDiambilHari: batasBelumDiambilHari ?? this.batasBelumDiambilHari,
    batasTindakLanjutHari: batasTindakLanjutHari ?? this.batasTindakLanjutHari,
    cetakOtomatisPengambilan:
        cetakOtomatisPengambilan ?? this.cetakOtomatisPengambilan,
    pinHash: pinHash.present ? pinHash.value : this.pinHash,
    pinSalt: pinSalt.present ? pinSalt.value : this.pinSalt,
    pinGagal: pinGagal ?? this.pinGagal,
    pinTerkunciSampai: pinTerkunciSampai.present
        ? pinTerkunciSampai.value
        : this.pinTerkunciSampai,
    setupSelesai: setupSelesai ?? this.setupSelesai,
    langkahSetup: langkahSetup ?? this.langkahSetup,
  );
  PengaturanRow copyWithCompanion(PengaturanCompanion data) {
    return PengaturanRow(
      dibuatPada: data.dibuatPada.present
          ? data.dibuatPada.value
          : this.dibuatPada,
      diubahPada: data.diubahPada.present
          ? data.diubahPada.value
          : this.diubahPada,
      id: data.id.present ? data.id.value : this.id,
      namaLaundry: data.namaLaundry.present
          ? data.namaLaundry.value
          : this.namaLaundry,
      alamat: data.alamat.present ? data.alamat.value : this.alamat,
      noHp: data.noHp.present ? data.noHp.value : this.noHp,
      logoPath: data.logoPath.present ? data.logoPath.value : this.logoPath,
      catatanKakiNota: data.catatanKakiNota.present
          ? data.catatanKakiNota.value
          : this.catatanKakiNota,
      prefixNota: data.prefixNota.present
          ? data.prefixNota.value
          : this.prefixNota,
      aturanJamTutup: data.aturanJamTutup.present
          ? data.aturanJamTutup.value
          : this.aturanJamTutup,
      toleransiMenit: data.toleransiMenit.present
          ? data.toleransiMenit.value
          : this.toleransiMenit,
      horizonAntrianHari: data.horizonAntrianHari.present
          ? data.horizonAntrianHari.value
          : this.horizonAntrianHari,
      batasBelumDiambilHari: data.batasBelumDiambilHari.present
          ? data.batasBelumDiambilHari.value
          : this.batasBelumDiambilHari,
      batasTindakLanjutHari: data.batasTindakLanjutHari.present
          ? data.batasTindakLanjutHari.value
          : this.batasTindakLanjutHari,
      cetakOtomatisPengambilan: data.cetakOtomatisPengambilan.present
          ? data.cetakOtomatisPengambilan.value
          : this.cetakOtomatisPengambilan,
      pinHash: data.pinHash.present ? data.pinHash.value : this.pinHash,
      pinSalt: data.pinSalt.present ? data.pinSalt.value : this.pinSalt,
      pinGagal: data.pinGagal.present ? data.pinGagal.value : this.pinGagal,
      pinTerkunciSampai: data.pinTerkunciSampai.present
          ? data.pinTerkunciSampai.value
          : this.pinTerkunciSampai,
      setupSelesai: data.setupSelesai.present
          ? data.setupSelesai.value
          : this.setupSelesai,
      langkahSetup: data.langkahSetup.present
          ? data.langkahSetup.value
          : this.langkahSetup,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PengaturanRow(')
          ..write('dibuatPada: $dibuatPada, ')
          ..write('diubahPada: $diubahPada, ')
          ..write('id: $id, ')
          ..write('namaLaundry: $namaLaundry, ')
          ..write('alamat: $alamat, ')
          ..write('noHp: $noHp, ')
          ..write('logoPath: $logoPath, ')
          ..write('catatanKakiNota: $catatanKakiNota, ')
          ..write('prefixNota: $prefixNota, ')
          ..write('aturanJamTutup: $aturanJamTutup, ')
          ..write('toleransiMenit: $toleransiMenit, ')
          ..write('horizonAntrianHari: $horizonAntrianHari, ')
          ..write('batasBelumDiambilHari: $batasBelumDiambilHari, ')
          ..write('batasTindakLanjutHari: $batasTindakLanjutHari, ')
          ..write('cetakOtomatisPengambilan: $cetakOtomatisPengambilan, ')
          ..write('pinHash: $pinHash, ')
          ..write('pinSalt: $pinSalt, ')
          ..write('pinGagal: $pinGagal, ')
          ..write('pinTerkunciSampai: $pinTerkunciSampai, ')
          ..write('setupSelesai: $setupSelesai, ')
          ..write('langkahSetup: $langkahSetup')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    dibuatPada,
    diubahPada,
    id,
    namaLaundry,
    alamat,
    noHp,
    logoPath,
    catatanKakiNota,
    prefixNota,
    aturanJamTutup,
    toleransiMenit,
    horizonAntrianHari,
    batasBelumDiambilHari,
    batasTindakLanjutHari,
    cetakOtomatisPengambilan,
    pinHash,
    pinSalt,
    pinGagal,
    pinTerkunciSampai,
    setupSelesai,
    langkahSetup,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PengaturanRow &&
          other.dibuatPada == this.dibuatPada &&
          other.diubahPada == this.diubahPada &&
          other.id == this.id &&
          other.namaLaundry == this.namaLaundry &&
          other.alamat == this.alamat &&
          other.noHp == this.noHp &&
          other.logoPath == this.logoPath &&
          other.catatanKakiNota == this.catatanKakiNota &&
          other.prefixNota == this.prefixNota &&
          other.aturanJamTutup == this.aturanJamTutup &&
          other.toleransiMenit == this.toleransiMenit &&
          other.horizonAntrianHari == this.horizonAntrianHari &&
          other.batasBelumDiambilHari == this.batasBelumDiambilHari &&
          other.batasTindakLanjutHari == this.batasTindakLanjutHari &&
          other.cetakOtomatisPengambilan == this.cetakOtomatisPengambilan &&
          other.pinHash == this.pinHash &&
          other.pinSalt == this.pinSalt &&
          other.pinGagal == this.pinGagal &&
          other.pinTerkunciSampai == this.pinTerkunciSampai &&
          other.setupSelesai == this.setupSelesai &&
          other.langkahSetup == this.langkahSetup);
}

class PengaturanCompanion extends UpdateCompanion<PengaturanRow> {
  final Value<int> dibuatPada;
  final Value<int> diubahPada;
  final Value<String> id;
  final Value<String> namaLaundry;
  final Value<String?> alamat;
  final Value<String?> noHp;
  final Value<String?> logoPath;
  final Value<String?> catatanKakiNota;
  final Value<String> prefixNota;
  final Value<String> aturanJamTutup;
  final Value<int> toleransiMenit;
  final Value<int> horizonAntrianHari;
  final Value<int> batasBelumDiambilHari;
  final Value<int> batasTindakLanjutHari;
  final Value<bool> cetakOtomatisPengambilan;
  final Value<String?> pinHash;
  final Value<String?> pinSalt;
  final Value<int> pinGagal;
  final Value<int?> pinTerkunciSampai;
  final Value<bool> setupSelesai;
  final Value<int> langkahSetup;
  final Value<int> rowid;
  const PengaturanCompanion({
    this.dibuatPada = const Value.absent(),
    this.diubahPada = const Value.absent(),
    this.id = const Value.absent(),
    this.namaLaundry = const Value.absent(),
    this.alamat = const Value.absent(),
    this.noHp = const Value.absent(),
    this.logoPath = const Value.absent(),
    this.catatanKakiNota = const Value.absent(),
    this.prefixNota = const Value.absent(),
    this.aturanJamTutup = const Value.absent(),
    this.toleransiMenit = const Value.absent(),
    this.horizonAntrianHari = const Value.absent(),
    this.batasBelumDiambilHari = const Value.absent(),
    this.batasTindakLanjutHari = const Value.absent(),
    this.cetakOtomatisPengambilan = const Value.absent(),
    this.pinHash = const Value.absent(),
    this.pinSalt = const Value.absent(),
    this.pinGagal = const Value.absent(),
    this.pinTerkunciSampai = const Value.absent(),
    this.setupSelesai = const Value.absent(),
    this.langkahSetup = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PengaturanCompanion.insert({
    this.dibuatPada = const Value.absent(),
    this.diubahPada = const Value.absent(),
    this.id = const Value.absent(),
    this.namaLaundry = const Value.absent(),
    this.alamat = const Value.absent(),
    this.noHp = const Value.absent(),
    this.logoPath = const Value.absent(),
    this.catatanKakiNota = const Value.absent(),
    this.prefixNota = const Value.absent(),
    this.aturanJamTutup = const Value.absent(),
    this.toleransiMenit = const Value.absent(),
    this.horizonAntrianHari = const Value.absent(),
    this.batasBelumDiambilHari = const Value.absent(),
    this.batasTindakLanjutHari = const Value.absent(),
    this.cetakOtomatisPengambilan = const Value.absent(),
    this.pinHash = const Value.absent(),
    this.pinSalt = const Value.absent(),
    this.pinGagal = const Value.absent(),
    this.pinTerkunciSampai = const Value.absent(),
    this.setupSelesai = const Value.absent(),
    this.langkahSetup = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  static Insertable<PengaturanRow> custom({
    Expression<int>? dibuatPada,
    Expression<int>? diubahPada,
    Expression<String>? id,
    Expression<String>? namaLaundry,
    Expression<String>? alamat,
    Expression<String>? noHp,
    Expression<String>? logoPath,
    Expression<String>? catatanKakiNota,
    Expression<String>? prefixNota,
    Expression<String>? aturanJamTutup,
    Expression<int>? toleransiMenit,
    Expression<int>? horizonAntrianHari,
    Expression<int>? batasBelumDiambilHari,
    Expression<int>? batasTindakLanjutHari,
    Expression<bool>? cetakOtomatisPengambilan,
    Expression<String>? pinHash,
    Expression<String>? pinSalt,
    Expression<int>? pinGagal,
    Expression<int>? pinTerkunciSampai,
    Expression<bool>? setupSelesai,
    Expression<int>? langkahSetup,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (dibuatPada != null) 'dibuat_pada': dibuatPada,
      if (diubahPada != null) 'diubah_pada': diubahPada,
      if (id != null) 'id': id,
      if (namaLaundry != null) 'nama_laundry': namaLaundry,
      if (alamat != null) 'alamat': alamat,
      if (noHp != null) 'no_hp': noHp,
      if (logoPath != null) 'logo_path': logoPath,
      if (catatanKakiNota != null) 'catatan_kaki_nota': catatanKakiNota,
      if (prefixNota != null) 'prefix_nota': prefixNota,
      if (aturanJamTutup != null) 'aturan_jam_tutup': aturanJamTutup,
      if (toleransiMenit != null) 'toleransi_menit': toleransiMenit,
      if (horizonAntrianHari != null)
        'horizon_antrian_hari': horizonAntrianHari,
      if (batasBelumDiambilHari != null)
        'batas_belum_diambil_hari': batasBelumDiambilHari,
      if (batasTindakLanjutHari != null)
        'batas_tindak_lanjut_hari': batasTindakLanjutHari,
      if (cetakOtomatisPengambilan != null)
        'cetak_otomatis_pengambilan': cetakOtomatisPengambilan,
      if (pinHash != null) 'pin_hash': pinHash,
      if (pinSalt != null) 'pin_salt': pinSalt,
      if (pinGagal != null) 'pin_gagal': pinGagal,
      if (pinTerkunciSampai != null) 'pin_terkunci_sampai': pinTerkunciSampai,
      if (setupSelesai != null) 'setup_selesai': setupSelesai,
      if (langkahSetup != null) 'langkah_setup': langkahSetup,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PengaturanCompanion copyWith({
    Value<int>? dibuatPada,
    Value<int>? diubahPada,
    Value<String>? id,
    Value<String>? namaLaundry,
    Value<String?>? alamat,
    Value<String?>? noHp,
    Value<String?>? logoPath,
    Value<String?>? catatanKakiNota,
    Value<String>? prefixNota,
    Value<String>? aturanJamTutup,
    Value<int>? toleransiMenit,
    Value<int>? horizonAntrianHari,
    Value<int>? batasBelumDiambilHari,
    Value<int>? batasTindakLanjutHari,
    Value<bool>? cetakOtomatisPengambilan,
    Value<String?>? pinHash,
    Value<String?>? pinSalt,
    Value<int>? pinGagal,
    Value<int?>? pinTerkunciSampai,
    Value<bool>? setupSelesai,
    Value<int>? langkahSetup,
    Value<int>? rowid,
  }) {
    return PengaturanCompanion(
      dibuatPada: dibuatPada ?? this.dibuatPada,
      diubahPada: diubahPada ?? this.diubahPada,
      id: id ?? this.id,
      namaLaundry: namaLaundry ?? this.namaLaundry,
      alamat: alamat ?? this.alamat,
      noHp: noHp ?? this.noHp,
      logoPath: logoPath ?? this.logoPath,
      catatanKakiNota: catatanKakiNota ?? this.catatanKakiNota,
      prefixNota: prefixNota ?? this.prefixNota,
      aturanJamTutup: aturanJamTutup ?? this.aturanJamTutup,
      toleransiMenit: toleransiMenit ?? this.toleransiMenit,
      horizonAntrianHari: horizonAntrianHari ?? this.horizonAntrianHari,
      batasBelumDiambilHari:
          batasBelumDiambilHari ?? this.batasBelumDiambilHari,
      batasTindakLanjutHari:
          batasTindakLanjutHari ?? this.batasTindakLanjutHari,
      cetakOtomatisPengambilan:
          cetakOtomatisPengambilan ?? this.cetakOtomatisPengambilan,
      pinHash: pinHash ?? this.pinHash,
      pinSalt: pinSalt ?? this.pinSalt,
      pinGagal: pinGagal ?? this.pinGagal,
      pinTerkunciSampai: pinTerkunciSampai ?? this.pinTerkunciSampai,
      setupSelesai: setupSelesai ?? this.setupSelesai,
      langkahSetup: langkahSetup ?? this.langkahSetup,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (dibuatPada.present) {
      map['dibuat_pada'] = Variable<int>(dibuatPada.value);
    }
    if (diubahPada.present) {
      map['diubah_pada'] = Variable<int>(diubahPada.value);
    }
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (namaLaundry.present) {
      map['nama_laundry'] = Variable<String>(namaLaundry.value);
    }
    if (alamat.present) {
      map['alamat'] = Variable<String>(alamat.value);
    }
    if (noHp.present) {
      map['no_hp'] = Variable<String>(noHp.value);
    }
    if (logoPath.present) {
      map['logo_path'] = Variable<String>(logoPath.value);
    }
    if (catatanKakiNota.present) {
      map['catatan_kaki_nota'] = Variable<String>(catatanKakiNota.value);
    }
    if (prefixNota.present) {
      map['prefix_nota'] = Variable<String>(prefixNota.value);
    }
    if (aturanJamTutup.present) {
      map['aturan_jam_tutup'] = Variable<String>(aturanJamTutup.value);
    }
    if (toleransiMenit.present) {
      map['toleransi_menit'] = Variable<int>(toleransiMenit.value);
    }
    if (horizonAntrianHari.present) {
      map['horizon_antrian_hari'] = Variable<int>(horizonAntrianHari.value);
    }
    if (batasBelumDiambilHari.present) {
      map['batas_belum_diambil_hari'] = Variable<int>(
        batasBelumDiambilHari.value,
      );
    }
    if (batasTindakLanjutHari.present) {
      map['batas_tindak_lanjut_hari'] = Variable<int>(
        batasTindakLanjutHari.value,
      );
    }
    if (cetakOtomatisPengambilan.present) {
      map['cetak_otomatis_pengambilan'] = Variable<bool>(
        cetakOtomatisPengambilan.value,
      );
    }
    if (pinHash.present) {
      map['pin_hash'] = Variable<String>(pinHash.value);
    }
    if (pinSalt.present) {
      map['pin_salt'] = Variable<String>(pinSalt.value);
    }
    if (pinGagal.present) {
      map['pin_gagal'] = Variable<int>(pinGagal.value);
    }
    if (pinTerkunciSampai.present) {
      map['pin_terkunci_sampai'] = Variable<int>(pinTerkunciSampai.value);
    }
    if (setupSelesai.present) {
      map['setup_selesai'] = Variable<bool>(setupSelesai.value);
    }
    if (langkahSetup.present) {
      map['langkah_setup'] = Variable<int>(langkahSetup.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PengaturanCompanion(')
          ..write('dibuatPada: $dibuatPada, ')
          ..write('diubahPada: $diubahPada, ')
          ..write('id: $id, ')
          ..write('namaLaundry: $namaLaundry, ')
          ..write('alamat: $alamat, ')
          ..write('noHp: $noHp, ')
          ..write('logoPath: $logoPath, ')
          ..write('catatanKakiNota: $catatanKakiNota, ')
          ..write('prefixNota: $prefixNota, ')
          ..write('aturanJamTutup: $aturanJamTutup, ')
          ..write('toleransiMenit: $toleransiMenit, ')
          ..write('horizonAntrianHari: $horizonAntrianHari, ')
          ..write('batasBelumDiambilHari: $batasBelumDiambilHari, ')
          ..write('batasTindakLanjutHari: $batasTindakLanjutHari, ')
          ..write('cetakOtomatisPengambilan: $cetakOtomatisPengambilan, ')
          ..write('pinHash: $pinHash, ')
          ..write('pinSalt: $pinSalt, ')
          ..write('pinGagal: $pinGagal, ')
          ..write('pinTerkunciSampai: $pinTerkunciSampai, ')
          ..write('setupSelesai: $setupSelesai, ')
          ..write('langkahSetup: $langkahSetup, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $JamOperasionalTable extends JamOperasional
    with TableInfo<$JamOperasionalTable, JamOperasionalRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $JamOperasionalTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _dibuatPadaMeta = const VerificationMeta(
    'dibuatPada',
  );
  @override
  late final GeneratedColumn<int> dibuatPada = GeneratedColumn<int>(
    'dibuat_pada',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: sekarangMs,
  );
  static const VerificationMeta _diubahPadaMeta = const VerificationMeta(
    'diubahPada',
  );
  @override
  late final GeneratedColumn<int> diubahPada = GeneratedColumn<int>(
    'diubah_pada',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: sekarangMs,
  );
  static const VerificationMeta _hariMeta = const VerificationMeta('hari');
  @override
  late final GeneratedColumn<int> hari = GeneratedColumn<int>(
    'hari',
    aliasedName,
    false,
    check: () => ComparableExpr(hari).isBetweenValues(1, 7),
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _tutupMeta = const VerificationMeta('tutup');
  @override
  late final GeneratedColumn<bool> tutup = GeneratedColumn<bool>(
    'tutup',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("tutup" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _bukaMenitMeta = const VerificationMeta(
    'bukaMenit',
  );
  @override
  late final GeneratedColumn<int> bukaMenit = GeneratedColumn<int>(
    'buka_menit',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tutupMenitMeta = const VerificationMeta(
    'tutupMenit',
  );
  @override
  late final GeneratedColumn<int> tutupMenit = GeneratedColumn<int>(
    'tutup_menit',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    dibuatPada,
    diubahPada,
    hari,
    tutup,
    bukaMenit,
    tutupMenit,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'jam_operasional';
  @override
  VerificationContext validateIntegrity(
    Insertable<JamOperasionalRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('dibuat_pada')) {
      context.handle(
        _dibuatPadaMeta,
        dibuatPada.isAcceptableOrUnknown(data['dibuat_pada']!, _dibuatPadaMeta),
      );
    }
    if (data.containsKey('diubah_pada')) {
      context.handle(
        _diubahPadaMeta,
        diubahPada.isAcceptableOrUnknown(data['diubah_pada']!, _diubahPadaMeta),
      );
    }
    if (data.containsKey('hari')) {
      context.handle(
        _hariMeta,
        hari.isAcceptableOrUnknown(data['hari']!, _hariMeta),
      );
    }
    if (data.containsKey('tutup')) {
      context.handle(
        _tutupMeta,
        tutup.isAcceptableOrUnknown(data['tutup']!, _tutupMeta),
      );
    }
    if (data.containsKey('buka_menit')) {
      context.handle(
        _bukaMenitMeta,
        bukaMenit.isAcceptableOrUnknown(data['buka_menit']!, _bukaMenitMeta),
      );
    } else if (isInserting) {
      context.missing(_bukaMenitMeta);
    }
    if (data.containsKey('tutup_menit')) {
      context.handle(
        _tutupMenitMeta,
        tutupMenit.isAcceptableOrUnknown(data['tutup_menit']!, _tutupMenitMeta),
      );
    } else if (isInserting) {
      context.missing(_tutupMenitMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {hari};
  @override
  JamOperasionalRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return JamOperasionalRow(
      dibuatPada: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}dibuat_pada'],
      )!,
      diubahPada: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}diubah_pada'],
      )!,
      hari: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}hari'],
      )!,
      tutup: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}tutup'],
      )!,
      bukaMenit: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}buka_menit'],
      )!,
      tutupMenit: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}tutup_menit'],
      )!,
    );
  }

  @override
  $JamOperasionalTable createAlias(String alias) {
    return $JamOperasionalTable(attachedDatabase, alias);
  }
}

class JamOperasionalRow extends DataClass
    implements Insertable<JamOperasionalRow> {
  final int dibuatPada;
  final int diubahPada;

  /// 1 = Senin … 7 = Minggu.
  final int hari;
  final bool tutup;
  final int bukaMenit;
  final int tutupMenit;
  const JamOperasionalRow({
    required this.dibuatPada,
    required this.diubahPada,
    required this.hari,
    required this.tutup,
    required this.bukaMenit,
    required this.tutupMenit,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['dibuat_pada'] = Variable<int>(dibuatPada);
    map['diubah_pada'] = Variable<int>(diubahPada);
    map['hari'] = Variable<int>(hari);
    map['tutup'] = Variable<bool>(tutup);
    map['buka_menit'] = Variable<int>(bukaMenit);
    map['tutup_menit'] = Variable<int>(tutupMenit);
    return map;
  }

  JamOperasionalCompanion toCompanion(bool nullToAbsent) {
    return JamOperasionalCompanion(
      dibuatPada: Value(dibuatPada),
      diubahPada: Value(diubahPada),
      hari: Value(hari),
      tutup: Value(tutup),
      bukaMenit: Value(bukaMenit),
      tutupMenit: Value(tutupMenit),
    );
  }

  factory JamOperasionalRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return JamOperasionalRow(
      dibuatPada: serializer.fromJson<int>(json['dibuatPada']),
      diubahPada: serializer.fromJson<int>(json['diubahPada']),
      hari: serializer.fromJson<int>(json['hari']),
      tutup: serializer.fromJson<bool>(json['tutup']),
      bukaMenit: serializer.fromJson<int>(json['bukaMenit']),
      tutupMenit: serializer.fromJson<int>(json['tutupMenit']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'dibuatPada': serializer.toJson<int>(dibuatPada),
      'diubahPada': serializer.toJson<int>(diubahPada),
      'hari': serializer.toJson<int>(hari),
      'tutup': serializer.toJson<bool>(tutup),
      'bukaMenit': serializer.toJson<int>(bukaMenit),
      'tutupMenit': serializer.toJson<int>(tutupMenit),
    };
  }

  JamOperasionalRow copyWith({
    int? dibuatPada,
    int? diubahPada,
    int? hari,
    bool? tutup,
    int? bukaMenit,
    int? tutupMenit,
  }) => JamOperasionalRow(
    dibuatPada: dibuatPada ?? this.dibuatPada,
    diubahPada: diubahPada ?? this.diubahPada,
    hari: hari ?? this.hari,
    tutup: tutup ?? this.tutup,
    bukaMenit: bukaMenit ?? this.bukaMenit,
    tutupMenit: tutupMenit ?? this.tutupMenit,
  );
  JamOperasionalRow copyWithCompanion(JamOperasionalCompanion data) {
    return JamOperasionalRow(
      dibuatPada: data.dibuatPada.present
          ? data.dibuatPada.value
          : this.dibuatPada,
      diubahPada: data.diubahPada.present
          ? data.diubahPada.value
          : this.diubahPada,
      hari: data.hari.present ? data.hari.value : this.hari,
      tutup: data.tutup.present ? data.tutup.value : this.tutup,
      bukaMenit: data.bukaMenit.present ? data.bukaMenit.value : this.bukaMenit,
      tutupMenit: data.tutupMenit.present
          ? data.tutupMenit.value
          : this.tutupMenit,
    );
  }

  @override
  String toString() {
    return (StringBuffer('JamOperasionalRow(')
          ..write('dibuatPada: $dibuatPada, ')
          ..write('diubahPada: $diubahPada, ')
          ..write('hari: $hari, ')
          ..write('tutup: $tutup, ')
          ..write('bukaMenit: $bukaMenit, ')
          ..write('tutupMenit: $tutupMenit')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(dibuatPada, diubahPada, hari, tutup, bukaMenit, tutupMenit);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is JamOperasionalRow &&
          other.dibuatPada == this.dibuatPada &&
          other.diubahPada == this.diubahPada &&
          other.hari == this.hari &&
          other.tutup == this.tutup &&
          other.bukaMenit == this.bukaMenit &&
          other.tutupMenit == this.tutupMenit);
}

class JamOperasionalCompanion extends UpdateCompanion<JamOperasionalRow> {
  final Value<int> dibuatPada;
  final Value<int> diubahPada;
  final Value<int> hari;
  final Value<bool> tutup;
  final Value<int> bukaMenit;
  final Value<int> tutupMenit;
  const JamOperasionalCompanion({
    this.dibuatPada = const Value.absent(),
    this.diubahPada = const Value.absent(),
    this.hari = const Value.absent(),
    this.tutup = const Value.absent(),
    this.bukaMenit = const Value.absent(),
    this.tutupMenit = const Value.absent(),
  });
  JamOperasionalCompanion.insert({
    this.dibuatPada = const Value.absent(),
    this.diubahPada = const Value.absent(),
    this.hari = const Value.absent(),
    this.tutup = const Value.absent(),
    required int bukaMenit,
    required int tutupMenit,
  }) : bukaMenit = Value(bukaMenit),
       tutupMenit = Value(tutupMenit);
  static Insertable<JamOperasionalRow> custom({
    Expression<int>? dibuatPada,
    Expression<int>? diubahPada,
    Expression<int>? hari,
    Expression<bool>? tutup,
    Expression<int>? bukaMenit,
    Expression<int>? tutupMenit,
  }) {
    return RawValuesInsertable({
      if (dibuatPada != null) 'dibuat_pada': dibuatPada,
      if (diubahPada != null) 'diubah_pada': diubahPada,
      if (hari != null) 'hari': hari,
      if (tutup != null) 'tutup': tutup,
      if (bukaMenit != null) 'buka_menit': bukaMenit,
      if (tutupMenit != null) 'tutup_menit': tutupMenit,
    });
  }

  JamOperasionalCompanion copyWith({
    Value<int>? dibuatPada,
    Value<int>? diubahPada,
    Value<int>? hari,
    Value<bool>? tutup,
    Value<int>? bukaMenit,
    Value<int>? tutupMenit,
  }) {
    return JamOperasionalCompanion(
      dibuatPada: dibuatPada ?? this.dibuatPada,
      diubahPada: diubahPada ?? this.diubahPada,
      hari: hari ?? this.hari,
      tutup: tutup ?? this.tutup,
      bukaMenit: bukaMenit ?? this.bukaMenit,
      tutupMenit: tutupMenit ?? this.tutupMenit,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (dibuatPada.present) {
      map['dibuat_pada'] = Variable<int>(dibuatPada.value);
    }
    if (diubahPada.present) {
      map['diubah_pada'] = Variable<int>(diubahPada.value);
    }
    if (hari.present) {
      map['hari'] = Variable<int>(hari.value);
    }
    if (tutup.present) {
      map['tutup'] = Variable<bool>(tutup.value);
    }
    if (bukaMenit.present) {
      map['buka_menit'] = Variable<int>(bukaMenit.value);
    }
    if (tutupMenit.present) {
      map['tutup_menit'] = Variable<int>(tutupMenit.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('JamOperasionalCompanion(')
          ..write('dibuatPada: $dibuatPada, ')
          ..write('diubahPada: $diubahPada, ')
          ..write('hari: $hari, ')
          ..write('tutup: $tutup, ')
          ..write('bukaMenit: $bukaMenit, ')
          ..write('tutupMenit: $tutupMenit')
          ..write(')'))
        .toString();
  }
}

class $HariLiburTable extends HariLibur
    with TableInfo<$HariLiburTable, HariLiburRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HariLiburTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _dibuatPadaMeta = const VerificationMeta(
    'dibuatPada',
  );
  @override
  late final GeneratedColumn<int> dibuatPada = GeneratedColumn<int>(
    'dibuat_pada',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: sekarangMs,
  );
  static const VerificationMeta _diubahPadaMeta = const VerificationMeta(
    'diubahPada',
  );
  @override
  late final GeneratedColumn<int> diubahPada = GeneratedColumn<int>(
    'diubah_pada',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: sekarangMs,
  );
  static const VerificationMeta _tanggalMeta = const VerificationMeta(
    'tanggal',
  );
  @override
  late final GeneratedColumn<String> tanggal = GeneratedColumn<String>(
    'tanggal',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _keteranganMeta = const VerificationMeta(
    'keterangan',
  );
  @override
  late final GeneratedColumn<String> keterangan = GeneratedColumn<String>(
    'keterangan',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  @override
  List<GeneratedColumn> get $columns => [
    dibuatPada,
    diubahPada,
    tanggal,
    keterangan,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'hari_libur';
  @override
  VerificationContext validateIntegrity(
    Insertable<HariLiburRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('dibuat_pada')) {
      context.handle(
        _dibuatPadaMeta,
        dibuatPada.isAcceptableOrUnknown(data['dibuat_pada']!, _dibuatPadaMeta),
      );
    }
    if (data.containsKey('diubah_pada')) {
      context.handle(
        _diubahPadaMeta,
        diubahPada.isAcceptableOrUnknown(data['diubah_pada']!, _diubahPadaMeta),
      );
    }
    if (data.containsKey('tanggal')) {
      context.handle(
        _tanggalMeta,
        tanggal.isAcceptableOrUnknown(data['tanggal']!, _tanggalMeta),
      );
    } else if (isInserting) {
      context.missing(_tanggalMeta);
    }
    if (data.containsKey('keterangan')) {
      context.handle(
        _keteranganMeta,
        keterangan.isAcceptableOrUnknown(data['keterangan']!, _keteranganMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {tanggal};
  @override
  HariLiburRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HariLiburRow(
      dibuatPada: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}dibuat_pada'],
      )!,
      diubahPada: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}diubah_pada'],
      )!,
      tanggal: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tanggal'],
      )!,
      keterangan: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}keterangan'],
      )!,
    );
  }

  @override
  $HariLiburTable createAlias(String alias) {
    return $HariLiburTable(attachedDatabase, alias);
  }
}

class HariLiburRow extends DataClass implements Insertable<HariLiburRow> {
  final int dibuatPada;
  final int diubahPada;

  /// `YYYY-MM-DD`.
  final String tanggal;
  final String keterangan;
  const HariLiburRow({
    required this.dibuatPada,
    required this.diubahPada,
    required this.tanggal,
    required this.keterangan,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['dibuat_pada'] = Variable<int>(dibuatPada);
    map['diubah_pada'] = Variable<int>(diubahPada);
    map['tanggal'] = Variable<String>(tanggal);
    map['keterangan'] = Variable<String>(keterangan);
    return map;
  }

  HariLiburCompanion toCompanion(bool nullToAbsent) {
    return HariLiburCompanion(
      dibuatPada: Value(dibuatPada),
      diubahPada: Value(diubahPada),
      tanggal: Value(tanggal),
      keterangan: Value(keterangan),
    );
  }

  factory HariLiburRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return HariLiburRow(
      dibuatPada: serializer.fromJson<int>(json['dibuatPada']),
      diubahPada: serializer.fromJson<int>(json['diubahPada']),
      tanggal: serializer.fromJson<String>(json['tanggal']),
      keterangan: serializer.fromJson<String>(json['keterangan']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'dibuatPada': serializer.toJson<int>(dibuatPada),
      'diubahPada': serializer.toJson<int>(diubahPada),
      'tanggal': serializer.toJson<String>(tanggal),
      'keterangan': serializer.toJson<String>(keterangan),
    };
  }

  HariLiburRow copyWith({
    int? dibuatPada,
    int? diubahPada,
    String? tanggal,
    String? keterangan,
  }) => HariLiburRow(
    dibuatPada: dibuatPada ?? this.dibuatPada,
    diubahPada: diubahPada ?? this.diubahPada,
    tanggal: tanggal ?? this.tanggal,
    keterangan: keterangan ?? this.keterangan,
  );
  HariLiburRow copyWithCompanion(HariLiburCompanion data) {
    return HariLiburRow(
      dibuatPada: data.dibuatPada.present
          ? data.dibuatPada.value
          : this.dibuatPada,
      diubahPada: data.diubahPada.present
          ? data.diubahPada.value
          : this.diubahPada,
      tanggal: data.tanggal.present ? data.tanggal.value : this.tanggal,
      keterangan: data.keterangan.present
          ? data.keterangan.value
          : this.keterangan,
    );
  }

  @override
  String toString() {
    return (StringBuffer('HariLiburRow(')
          ..write('dibuatPada: $dibuatPada, ')
          ..write('diubahPada: $diubahPada, ')
          ..write('tanggal: $tanggal, ')
          ..write('keterangan: $keterangan')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(dibuatPada, diubahPada, tanggal, keterangan);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HariLiburRow &&
          other.dibuatPada == this.dibuatPada &&
          other.diubahPada == this.diubahPada &&
          other.tanggal == this.tanggal &&
          other.keterangan == this.keterangan);
}

class HariLiburCompanion extends UpdateCompanion<HariLiburRow> {
  final Value<int> dibuatPada;
  final Value<int> diubahPada;
  final Value<String> tanggal;
  final Value<String> keterangan;
  final Value<int> rowid;
  const HariLiburCompanion({
    this.dibuatPada = const Value.absent(),
    this.diubahPada = const Value.absent(),
    this.tanggal = const Value.absent(),
    this.keterangan = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  HariLiburCompanion.insert({
    this.dibuatPada = const Value.absent(),
    this.diubahPada = const Value.absent(),
    required String tanggal,
    this.keterangan = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : tanggal = Value(tanggal);
  static Insertable<HariLiburRow> custom({
    Expression<int>? dibuatPada,
    Expression<int>? diubahPada,
    Expression<String>? tanggal,
    Expression<String>? keterangan,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (dibuatPada != null) 'dibuat_pada': dibuatPada,
      if (diubahPada != null) 'diubah_pada': diubahPada,
      if (tanggal != null) 'tanggal': tanggal,
      if (keterangan != null) 'keterangan': keterangan,
      if (rowid != null) 'rowid': rowid,
    });
  }

  HariLiburCompanion copyWith({
    Value<int>? dibuatPada,
    Value<int>? diubahPada,
    Value<String>? tanggal,
    Value<String>? keterangan,
    Value<int>? rowid,
  }) {
    return HariLiburCompanion(
      dibuatPada: dibuatPada ?? this.dibuatPada,
      diubahPada: diubahPada ?? this.diubahPada,
      tanggal: tanggal ?? this.tanggal,
      keterangan: keterangan ?? this.keterangan,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (dibuatPada.present) {
      map['dibuat_pada'] = Variable<int>(dibuatPada.value);
    }
    if (diubahPada.present) {
      map['diubah_pada'] = Variable<int>(diubahPada.value);
    }
    if (tanggal.present) {
      map['tanggal'] = Variable<String>(tanggal.value);
    }
    if (keterangan.present) {
      map['keterangan'] = Variable<String>(keterangan.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HariLiburCompanion(')
          ..write('dibuatPada: $dibuatPada, ')
          ..write('diubahPada: $diubahPada, ')
          ..write('tanggal: $tanggal, ')
          ..write('keterangan: $keterangan, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $KelasKecepatanTable extends KelasKecepatan
    with TableInfo<$KelasKecepatanTable, KelasKecepatanRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $KelasKecepatanTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: uuidBaru,
  );
  static const VerificationMeta _dibuatPadaMeta = const VerificationMeta(
    'dibuatPada',
  );
  @override
  late final GeneratedColumn<int> dibuatPada = GeneratedColumn<int>(
    'dibuat_pada',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: sekarangMs,
  );
  static const VerificationMeta _diubahPadaMeta = const VerificationMeta(
    'diubahPada',
  );
  @override
  late final GeneratedColumn<int> diubahPada = GeneratedColumn<int>(
    'diubah_pada',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: sekarangMs,
  );
  static const VerificationMeta _namaMeta = const VerificationMeta('nama');
  @override
  late final GeneratedColumn<String> nama = GeneratedColumn<String>(
    'nama',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _prioritasMeta = const VerificationMeta(
    'prioritas',
  );
  @override
  late final GeneratedColumn<int> prioritas = GeneratedColumn<int>(
    'prioritas',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _jenisBiayaMeta = const VerificationMeta(
    'jenisBiaya',
  );
  @override
  late final GeneratedColumn<String> jenisBiaya = GeneratedColumn<String>(
    'jenis_biaya',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('nominal'),
  );
  static const VerificationMeta _nilaiBiayaMeta = const VerificationMeta(
    'nilaiBiaya',
  );
  @override
  late final GeneratedColumn<int> nilaiBiaya = GeneratedColumn<int>(
    'nilai_biaya',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _janjiMinimumJamMeta = const VerificationMeta(
    'janjiMinimumJam',
  );
  @override
  late final GeneratedColumn<int> janjiMinimumJam = GeneratedColumn<int>(
    'janji_minimum_jam',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bolehMenyalipMeta = const VerificationMeta(
    'bolehMenyalip',
  );
  @override
  late final GeneratedColumn<bool> bolehMenyalip = GeneratedColumn<bool>(
    'boleh_menyalip',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("boleh_menyalip" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _warnaMeta = const VerificationMeta('warna');
  @override
  late final GeneratedColumn<String> warna = GeneratedColumn<String>(
    'warna',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nonaktifMeta = const VerificationMeta(
    'nonaktif',
  );
  @override
  late final GeneratedColumn<bool> nonaktif = GeneratedColumn<bool>(
    'nonaktif',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("nonaktif" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    dibuatPada,
    diubahPada,
    nama,
    prioritas,
    jenisBiaya,
    nilaiBiaya,
    janjiMinimumJam,
    bolehMenyalip,
    warna,
    nonaktif,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'kelas_kecepatan';
  @override
  VerificationContext validateIntegrity(
    Insertable<KelasKecepatanRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('dibuat_pada')) {
      context.handle(
        _dibuatPadaMeta,
        dibuatPada.isAcceptableOrUnknown(data['dibuat_pada']!, _dibuatPadaMeta),
      );
    }
    if (data.containsKey('diubah_pada')) {
      context.handle(
        _diubahPadaMeta,
        diubahPada.isAcceptableOrUnknown(data['diubah_pada']!, _diubahPadaMeta),
      );
    }
    if (data.containsKey('nama')) {
      context.handle(
        _namaMeta,
        nama.isAcceptableOrUnknown(data['nama']!, _namaMeta),
      );
    } else if (isInserting) {
      context.missing(_namaMeta);
    }
    if (data.containsKey('prioritas')) {
      context.handle(
        _prioritasMeta,
        prioritas.isAcceptableOrUnknown(data['prioritas']!, _prioritasMeta),
      );
    } else if (isInserting) {
      context.missing(_prioritasMeta);
    }
    if (data.containsKey('jenis_biaya')) {
      context.handle(
        _jenisBiayaMeta,
        jenisBiaya.isAcceptableOrUnknown(data['jenis_biaya']!, _jenisBiayaMeta),
      );
    }
    if (data.containsKey('nilai_biaya')) {
      context.handle(
        _nilaiBiayaMeta,
        nilaiBiaya.isAcceptableOrUnknown(data['nilai_biaya']!, _nilaiBiayaMeta),
      );
    }
    if (data.containsKey('janji_minimum_jam')) {
      context.handle(
        _janjiMinimumJamMeta,
        janjiMinimumJam.isAcceptableOrUnknown(
          data['janji_minimum_jam']!,
          _janjiMinimumJamMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_janjiMinimumJamMeta);
    }
    if (data.containsKey('boleh_menyalip')) {
      context.handle(
        _bolehMenyalipMeta,
        bolehMenyalip.isAcceptableOrUnknown(
          data['boleh_menyalip']!,
          _bolehMenyalipMeta,
        ),
      );
    }
    if (data.containsKey('warna')) {
      context.handle(
        _warnaMeta,
        warna.isAcceptableOrUnknown(data['warna']!, _warnaMeta),
      );
    }
    if (data.containsKey('nonaktif')) {
      context.handle(
        _nonaktifMeta,
        nonaktif.isAcceptableOrUnknown(data['nonaktif']!, _nonaktifMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  KelasKecepatanRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return KelasKecepatanRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      dibuatPada: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}dibuat_pada'],
      )!,
      diubahPada: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}diubah_pada'],
      )!,
      nama: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nama'],
      )!,
      prioritas: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}prioritas'],
      )!,
      jenisBiaya: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}jenis_biaya'],
      )!,
      nilaiBiaya: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}nilai_biaya'],
      )!,
      janjiMinimumJam: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}janji_minimum_jam'],
      )!,
      bolehMenyalip: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}boleh_menyalip'],
      )!,
      warna: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}warna'],
      ),
      nonaktif: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}nonaktif'],
      )!,
    );
  }

  @override
  $KelasKecepatanTable createAlias(String alias) {
    return $KelasKecepatanTable(attachedDatabase, alias);
  }
}

class KelasKecepatanRow extends DataClass
    implements Insertable<KelasKecepatanRow> {
  final String id;
  final int dibuatPada;
  final int diubahPada;
  final String nama;

  /// 1 = tertinggi.
  final int prioritas;

  /// Nilai **bawaan** biaya kelas untuk layanan yang belum punya pengaturan
  /// sendiri (P-16): `persen` / `nominal` (Rp per kg atau per satuan).
  /// `per_kg` dari skema v1 dibaca sebagai `nominal`.
  final String jenisBiaya;

  /// Rupiah, atau persen ×100 (50% = 5000).
  final int nilaiBiaya;
  final int janjiMinimumJam;
  final bool bolehMenyalip;
  final String? warna;
  final bool nonaktif;
  const KelasKecepatanRow({
    required this.id,
    required this.dibuatPada,
    required this.diubahPada,
    required this.nama,
    required this.prioritas,
    required this.jenisBiaya,
    required this.nilaiBiaya,
    required this.janjiMinimumJam,
    required this.bolehMenyalip,
    this.warna,
    required this.nonaktif,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['dibuat_pada'] = Variable<int>(dibuatPada);
    map['diubah_pada'] = Variable<int>(diubahPada);
    map['nama'] = Variable<String>(nama);
    map['prioritas'] = Variable<int>(prioritas);
    map['jenis_biaya'] = Variable<String>(jenisBiaya);
    map['nilai_biaya'] = Variable<int>(nilaiBiaya);
    map['janji_minimum_jam'] = Variable<int>(janjiMinimumJam);
    map['boleh_menyalip'] = Variable<bool>(bolehMenyalip);
    if (!nullToAbsent || warna != null) {
      map['warna'] = Variable<String>(warna);
    }
    map['nonaktif'] = Variable<bool>(nonaktif);
    return map;
  }

  KelasKecepatanCompanion toCompanion(bool nullToAbsent) {
    return KelasKecepatanCompanion(
      id: Value(id),
      dibuatPada: Value(dibuatPada),
      diubahPada: Value(diubahPada),
      nama: Value(nama),
      prioritas: Value(prioritas),
      jenisBiaya: Value(jenisBiaya),
      nilaiBiaya: Value(nilaiBiaya),
      janjiMinimumJam: Value(janjiMinimumJam),
      bolehMenyalip: Value(bolehMenyalip),
      warna: warna == null && nullToAbsent
          ? const Value.absent()
          : Value(warna),
      nonaktif: Value(nonaktif),
    );
  }

  factory KelasKecepatanRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return KelasKecepatanRow(
      id: serializer.fromJson<String>(json['id']),
      dibuatPada: serializer.fromJson<int>(json['dibuatPada']),
      diubahPada: serializer.fromJson<int>(json['diubahPada']),
      nama: serializer.fromJson<String>(json['nama']),
      prioritas: serializer.fromJson<int>(json['prioritas']),
      jenisBiaya: serializer.fromJson<String>(json['jenisBiaya']),
      nilaiBiaya: serializer.fromJson<int>(json['nilaiBiaya']),
      janjiMinimumJam: serializer.fromJson<int>(json['janjiMinimumJam']),
      bolehMenyalip: serializer.fromJson<bool>(json['bolehMenyalip']),
      warna: serializer.fromJson<String?>(json['warna']),
      nonaktif: serializer.fromJson<bool>(json['nonaktif']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'dibuatPada': serializer.toJson<int>(dibuatPada),
      'diubahPada': serializer.toJson<int>(diubahPada),
      'nama': serializer.toJson<String>(nama),
      'prioritas': serializer.toJson<int>(prioritas),
      'jenisBiaya': serializer.toJson<String>(jenisBiaya),
      'nilaiBiaya': serializer.toJson<int>(nilaiBiaya),
      'janjiMinimumJam': serializer.toJson<int>(janjiMinimumJam),
      'bolehMenyalip': serializer.toJson<bool>(bolehMenyalip),
      'warna': serializer.toJson<String?>(warna),
      'nonaktif': serializer.toJson<bool>(nonaktif),
    };
  }

  KelasKecepatanRow copyWith({
    String? id,
    int? dibuatPada,
    int? diubahPada,
    String? nama,
    int? prioritas,
    String? jenisBiaya,
    int? nilaiBiaya,
    int? janjiMinimumJam,
    bool? bolehMenyalip,
    Value<String?> warna = const Value.absent(),
    bool? nonaktif,
  }) => KelasKecepatanRow(
    id: id ?? this.id,
    dibuatPada: dibuatPada ?? this.dibuatPada,
    diubahPada: diubahPada ?? this.diubahPada,
    nama: nama ?? this.nama,
    prioritas: prioritas ?? this.prioritas,
    jenisBiaya: jenisBiaya ?? this.jenisBiaya,
    nilaiBiaya: nilaiBiaya ?? this.nilaiBiaya,
    janjiMinimumJam: janjiMinimumJam ?? this.janjiMinimumJam,
    bolehMenyalip: bolehMenyalip ?? this.bolehMenyalip,
    warna: warna.present ? warna.value : this.warna,
    nonaktif: nonaktif ?? this.nonaktif,
  );
  KelasKecepatanRow copyWithCompanion(KelasKecepatanCompanion data) {
    return KelasKecepatanRow(
      id: data.id.present ? data.id.value : this.id,
      dibuatPada: data.dibuatPada.present
          ? data.dibuatPada.value
          : this.dibuatPada,
      diubahPada: data.diubahPada.present
          ? data.diubahPada.value
          : this.diubahPada,
      nama: data.nama.present ? data.nama.value : this.nama,
      prioritas: data.prioritas.present ? data.prioritas.value : this.prioritas,
      jenisBiaya: data.jenisBiaya.present
          ? data.jenisBiaya.value
          : this.jenisBiaya,
      nilaiBiaya: data.nilaiBiaya.present
          ? data.nilaiBiaya.value
          : this.nilaiBiaya,
      janjiMinimumJam: data.janjiMinimumJam.present
          ? data.janjiMinimumJam.value
          : this.janjiMinimumJam,
      bolehMenyalip: data.bolehMenyalip.present
          ? data.bolehMenyalip.value
          : this.bolehMenyalip,
      warna: data.warna.present ? data.warna.value : this.warna,
      nonaktif: data.nonaktif.present ? data.nonaktif.value : this.nonaktif,
    );
  }

  @override
  String toString() {
    return (StringBuffer('KelasKecepatanRow(')
          ..write('id: $id, ')
          ..write('dibuatPada: $dibuatPada, ')
          ..write('diubahPada: $diubahPada, ')
          ..write('nama: $nama, ')
          ..write('prioritas: $prioritas, ')
          ..write('jenisBiaya: $jenisBiaya, ')
          ..write('nilaiBiaya: $nilaiBiaya, ')
          ..write('janjiMinimumJam: $janjiMinimumJam, ')
          ..write('bolehMenyalip: $bolehMenyalip, ')
          ..write('warna: $warna, ')
          ..write('nonaktif: $nonaktif')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    dibuatPada,
    diubahPada,
    nama,
    prioritas,
    jenisBiaya,
    nilaiBiaya,
    janjiMinimumJam,
    bolehMenyalip,
    warna,
    nonaktif,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is KelasKecepatanRow &&
          other.id == this.id &&
          other.dibuatPada == this.dibuatPada &&
          other.diubahPada == this.diubahPada &&
          other.nama == this.nama &&
          other.prioritas == this.prioritas &&
          other.jenisBiaya == this.jenisBiaya &&
          other.nilaiBiaya == this.nilaiBiaya &&
          other.janjiMinimumJam == this.janjiMinimumJam &&
          other.bolehMenyalip == this.bolehMenyalip &&
          other.warna == this.warna &&
          other.nonaktif == this.nonaktif);
}

class KelasKecepatanCompanion extends UpdateCompanion<KelasKecepatanRow> {
  final Value<String> id;
  final Value<int> dibuatPada;
  final Value<int> diubahPada;
  final Value<String> nama;
  final Value<int> prioritas;
  final Value<String> jenisBiaya;
  final Value<int> nilaiBiaya;
  final Value<int> janjiMinimumJam;
  final Value<bool> bolehMenyalip;
  final Value<String?> warna;
  final Value<bool> nonaktif;
  final Value<int> rowid;
  const KelasKecepatanCompanion({
    this.id = const Value.absent(),
    this.dibuatPada = const Value.absent(),
    this.diubahPada = const Value.absent(),
    this.nama = const Value.absent(),
    this.prioritas = const Value.absent(),
    this.jenisBiaya = const Value.absent(),
    this.nilaiBiaya = const Value.absent(),
    this.janjiMinimumJam = const Value.absent(),
    this.bolehMenyalip = const Value.absent(),
    this.warna = const Value.absent(),
    this.nonaktif = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  KelasKecepatanCompanion.insert({
    this.id = const Value.absent(),
    this.dibuatPada = const Value.absent(),
    this.diubahPada = const Value.absent(),
    required String nama,
    required int prioritas,
    this.jenisBiaya = const Value.absent(),
    this.nilaiBiaya = const Value.absent(),
    required int janjiMinimumJam,
    this.bolehMenyalip = const Value.absent(),
    this.warna = const Value.absent(),
    this.nonaktif = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : nama = Value(nama),
       prioritas = Value(prioritas),
       janjiMinimumJam = Value(janjiMinimumJam);
  static Insertable<KelasKecepatanRow> custom({
    Expression<String>? id,
    Expression<int>? dibuatPada,
    Expression<int>? diubahPada,
    Expression<String>? nama,
    Expression<int>? prioritas,
    Expression<String>? jenisBiaya,
    Expression<int>? nilaiBiaya,
    Expression<int>? janjiMinimumJam,
    Expression<bool>? bolehMenyalip,
    Expression<String>? warna,
    Expression<bool>? nonaktif,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (dibuatPada != null) 'dibuat_pada': dibuatPada,
      if (diubahPada != null) 'diubah_pada': diubahPada,
      if (nama != null) 'nama': nama,
      if (prioritas != null) 'prioritas': prioritas,
      if (jenisBiaya != null) 'jenis_biaya': jenisBiaya,
      if (nilaiBiaya != null) 'nilai_biaya': nilaiBiaya,
      if (janjiMinimumJam != null) 'janji_minimum_jam': janjiMinimumJam,
      if (bolehMenyalip != null) 'boleh_menyalip': bolehMenyalip,
      if (warna != null) 'warna': warna,
      if (nonaktif != null) 'nonaktif': nonaktif,
      if (rowid != null) 'rowid': rowid,
    });
  }

  KelasKecepatanCompanion copyWith({
    Value<String>? id,
    Value<int>? dibuatPada,
    Value<int>? diubahPada,
    Value<String>? nama,
    Value<int>? prioritas,
    Value<String>? jenisBiaya,
    Value<int>? nilaiBiaya,
    Value<int>? janjiMinimumJam,
    Value<bool>? bolehMenyalip,
    Value<String?>? warna,
    Value<bool>? nonaktif,
    Value<int>? rowid,
  }) {
    return KelasKecepatanCompanion(
      id: id ?? this.id,
      dibuatPada: dibuatPada ?? this.dibuatPada,
      diubahPada: diubahPada ?? this.diubahPada,
      nama: nama ?? this.nama,
      prioritas: prioritas ?? this.prioritas,
      jenisBiaya: jenisBiaya ?? this.jenisBiaya,
      nilaiBiaya: nilaiBiaya ?? this.nilaiBiaya,
      janjiMinimumJam: janjiMinimumJam ?? this.janjiMinimumJam,
      bolehMenyalip: bolehMenyalip ?? this.bolehMenyalip,
      warna: warna ?? this.warna,
      nonaktif: nonaktif ?? this.nonaktif,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (dibuatPada.present) {
      map['dibuat_pada'] = Variable<int>(dibuatPada.value);
    }
    if (diubahPada.present) {
      map['diubah_pada'] = Variable<int>(diubahPada.value);
    }
    if (nama.present) {
      map['nama'] = Variable<String>(nama.value);
    }
    if (prioritas.present) {
      map['prioritas'] = Variable<int>(prioritas.value);
    }
    if (jenisBiaya.present) {
      map['jenis_biaya'] = Variable<String>(jenisBiaya.value);
    }
    if (nilaiBiaya.present) {
      map['nilai_biaya'] = Variable<int>(nilaiBiaya.value);
    }
    if (janjiMinimumJam.present) {
      map['janji_minimum_jam'] = Variable<int>(janjiMinimumJam.value);
    }
    if (bolehMenyalip.present) {
      map['boleh_menyalip'] = Variable<bool>(bolehMenyalip.value);
    }
    if (warna.present) {
      map['warna'] = Variable<String>(warna.value);
    }
    if (nonaktif.present) {
      map['nonaktif'] = Variable<bool>(nonaktif.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('KelasKecepatanCompanion(')
          ..write('id: $id, ')
          ..write('dibuatPada: $dibuatPada, ')
          ..write('diubahPada: $diubahPada, ')
          ..write('nama: $nama, ')
          ..write('prioritas: $prioritas, ')
          ..write('jenisBiaya: $jenisBiaya, ')
          ..write('nilaiBiaya: $nilaiBiaya, ')
          ..write('janjiMinimumJam: $janjiMinimumJam, ')
          ..write('bolehMenyalip: $bolehMenyalip, ')
          ..write('warna: $warna, ')
          ..write('nonaktif: $nonaktif, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SatuanHitungTable extends SatuanHitung
    with TableInfo<$SatuanHitungTable, SatuanHitungRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SatuanHitungTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: uuidBaru,
  );
  static const VerificationMeta _dibuatPadaMeta = const VerificationMeta(
    'dibuatPada',
  );
  @override
  late final GeneratedColumn<int> dibuatPada = GeneratedColumn<int>(
    'dibuat_pada',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: sekarangMs,
  );
  static const VerificationMeta _diubahPadaMeta = const VerificationMeta(
    'diubahPada',
  );
  @override
  late final GeneratedColumn<int> diubahPada = GeneratedColumn<int>(
    'diubah_pada',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: sekarangMs,
  );
  static const VerificationMeta _namaMeta = const VerificationMeta('nama');
  @override
  late final GeneratedColumn<String> nama = GeneratedColumn<String>(
    'nama',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _nonaktifMeta = const VerificationMeta(
    'nonaktif',
  );
  @override
  late final GeneratedColumn<bool> nonaktif = GeneratedColumn<bool>(
    'nonaktif',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("nonaktif" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    dibuatPada,
    diubahPada,
    nama,
    nonaktif,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'satuan_hitung';
  @override
  VerificationContext validateIntegrity(
    Insertable<SatuanHitungRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('dibuat_pada')) {
      context.handle(
        _dibuatPadaMeta,
        dibuatPada.isAcceptableOrUnknown(data['dibuat_pada']!, _dibuatPadaMeta),
      );
    }
    if (data.containsKey('diubah_pada')) {
      context.handle(
        _diubahPadaMeta,
        diubahPada.isAcceptableOrUnknown(data['diubah_pada']!, _diubahPadaMeta),
      );
    }
    if (data.containsKey('nama')) {
      context.handle(
        _namaMeta,
        nama.isAcceptableOrUnknown(data['nama']!, _namaMeta),
      );
    } else if (isInserting) {
      context.missing(_namaMeta);
    }
    if (data.containsKey('nonaktif')) {
      context.handle(
        _nonaktifMeta,
        nonaktif.isAcceptableOrUnknown(data['nonaktif']!, _nonaktifMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SatuanHitungRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SatuanHitungRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      dibuatPada: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}dibuat_pada'],
      )!,
      diubahPada: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}diubah_pada'],
      )!,
      nama: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nama'],
      )!,
      nonaktif: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}nonaktif'],
      )!,
    );
  }

  @override
  $SatuanHitungTable createAlias(String alias) {
    return $SatuanHitungTable(attachedDatabase, alias);
  }
}

class SatuanHitungRow extends DataClass implements Insertable<SatuanHitungRow> {
  final String id;
  final int dibuatPada;
  final int diubahPada;
  final String nama;
  final bool nonaktif;
  const SatuanHitungRow({
    required this.id,
    required this.dibuatPada,
    required this.diubahPada,
    required this.nama,
    required this.nonaktif,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['dibuat_pada'] = Variable<int>(dibuatPada);
    map['diubah_pada'] = Variable<int>(diubahPada);
    map['nama'] = Variable<String>(nama);
    map['nonaktif'] = Variable<bool>(nonaktif);
    return map;
  }

  SatuanHitungCompanion toCompanion(bool nullToAbsent) {
    return SatuanHitungCompanion(
      id: Value(id),
      dibuatPada: Value(dibuatPada),
      diubahPada: Value(diubahPada),
      nama: Value(nama),
      nonaktif: Value(nonaktif),
    );
  }

  factory SatuanHitungRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SatuanHitungRow(
      id: serializer.fromJson<String>(json['id']),
      dibuatPada: serializer.fromJson<int>(json['dibuatPada']),
      diubahPada: serializer.fromJson<int>(json['diubahPada']),
      nama: serializer.fromJson<String>(json['nama']),
      nonaktif: serializer.fromJson<bool>(json['nonaktif']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'dibuatPada': serializer.toJson<int>(dibuatPada),
      'diubahPada': serializer.toJson<int>(diubahPada),
      'nama': serializer.toJson<String>(nama),
      'nonaktif': serializer.toJson<bool>(nonaktif),
    };
  }

  SatuanHitungRow copyWith({
    String? id,
    int? dibuatPada,
    int? diubahPada,
    String? nama,
    bool? nonaktif,
  }) => SatuanHitungRow(
    id: id ?? this.id,
    dibuatPada: dibuatPada ?? this.dibuatPada,
    diubahPada: diubahPada ?? this.diubahPada,
    nama: nama ?? this.nama,
    nonaktif: nonaktif ?? this.nonaktif,
  );
  SatuanHitungRow copyWithCompanion(SatuanHitungCompanion data) {
    return SatuanHitungRow(
      id: data.id.present ? data.id.value : this.id,
      dibuatPada: data.dibuatPada.present
          ? data.dibuatPada.value
          : this.dibuatPada,
      diubahPada: data.diubahPada.present
          ? data.diubahPada.value
          : this.diubahPada,
      nama: data.nama.present ? data.nama.value : this.nama,
      nonaktif: data.nonaktif.present ? data.nonaktif.value : this.nonaktif,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SatuanHitungRow(')
          ..write('id: $id, ')
          ..write('dibuatPada: $dibuatPada, ')
          ..write('diubahPada: $diubahPada, ')
          ..write('nama: $nama, ')
          ..write('nonaktif: $nonaktif')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, dibuatPada, diubahPada, nama, nonaktif);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SatuanHitungRow &&
          other.id == this.id &&
          other.dibuatPada == this.dibuatPada &&
          other.diubahPada == this.diubahPada &&
          other.nama == this.nama &&
          other.nonaktif == this.nonaktif);
}

class SatuanHitungCompanion extends UpdateCompanion<SatuanHitungRow> {
  final Value<String> id;
  final Value<int> dibuatPada;
  final Value<int> diubahPada;
  final Value<String> nama;
  final Value<bool> nonaktif;
  final Value<int> rowid;
  const SatuanHitungCompanion({
    this.id = const Value.absent(),
    this.dibuatPada = const Value.absent(),
    this.diubahPada = const Value.absent(),
    this.nama = const Value.absent(),
    this.nonaktif = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SatuanHitungCompanion.insert({
    this.id = const Value.absent(),
    this.dibuatPada = const Value.absent(),
    this.diubahPada = const Value.absent(),
    required String nama,
    this.nonaktif = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : nama = Value(nama);
  static Insertable<SatuanHitungRow> custom({
    Expression<String>? id,
    Expression<int>? dibuatPada,
    Expression<int>? diubahPada,
    Expression<String>? nama,
    Expression<bool>? nonaktif,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (dibuatPada != null) 'dibuat_pada': dibuatPada,
      if (diubahPada != null) 'diubah_pada': diubahPada,
      if (nama != null) 'nama': nama,
      if (nonaktif != null) 'nonaktif': nonaktif,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SatuanHitungCompanion copyWith({
    Value<String>? id,
    Value<int>? dibuatPada,
    Value<int>? diubahPada,
    Value<String>? nama,
    Value<bool>? nonaktif,
    Value<int>? rowid,
  }) {
    return SatuanHitungCompanion(
      id: id ?? this.id,
      dibuatPada: dibuatPada ?? this.dibuatPada,
      diubahPada: diubahPada ?? this.diubahPada,
      nama: nama ?? this.nama,
      nonaktif: nonaktif ?? this.nonaktif,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (dibuatPada.present) {
      map['dibuat_pada'] = Variable<int>(dibuatPada.value);
    }
    if (diubahPada.present) {
      map['diubah_pada'] = Variable<int>(diubahPada.value);
    }
    if (nama.present) {
      map['nama'] = Variable<String>(nama.value);
    }
    if (nonaktif.present) {
      map['nonaktif'] = Variable<bool>(nonaktif.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SatuanHitungCompanion(')
          ..write('id: $id, ')
          ..write('dibuatPada: $dibuatPada, ')
          ..write('diubahPada: $diubahPada, ')
          ..write('nama: $nama, ')
          ..write('nonaktif: $nonaktif, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LayananTable extends Layanan with TableInfo<$LayananTable, LayananRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LayananTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: uuidBaru,
  );
  static const VerificationMeta _dibuatPadaMeta = const VerificationMeta(
    'dibuatPada',
  );
  @override
  late final GeneratedColumn<int> dibuatPada = GeneratedColumn<int>(
    'dibuat_pada',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: sekarangMs,
  );
  static const VerificationMeta _diubahPadaMeta = const VerificationMeta(
    'diubahPada',
  );
  @override
  late final GeneratedColumn<int> diubahPada = GeneratedColumn<int>(
    'diubah_pada',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: sekarangMs,
  );
  static const VerificationMeta _namaMeta = const VerificationMeta('nama');
  @override
  late final GeneratedColumn<String> nama = GeneratedColumn<String>(
    'nama',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kategoriMeta = const VerificationMeta(
    'kategori',
  );
  @override
  late final GeneratedColumn<String> kategori = GeneratedColumn<String>(
    'kategori',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _tipeMeta = const VerificationMeta('tipe');
  @override
  late final GeneratedColumn<String> tipe = GeneratedColumn<String>(
    'tipe',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _hargaRpMeta = const VerificationMeta(
    'hargaRp',
  );
  @override
  late final GeneratedColumn<int> hargaRp = GeneratedColumn<int>(
    'harga_rp',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _beratMinimalGMeta = const VerificationMeta(
    'beratMinimalG',
  );
  @override
  late final GeneratedColumn<int> beratMinimalG = GeneratedColumn<int>(
    'berat_minimal_g',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _pembulatanGMeta = const VerificationMeta(
    'pembulatanG',
  );
  @override
  late final GeneratedColumn<int> pembulatanG = GeneratedColumn<int>(
    'pembulatan_g',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(100),
  );
  static const VerificationMeta _satuanHitungIdMeta = const VerificationMeta(
    'satuanHitungId',
  );
  @override
  late final GeneratedColumn<String> satuanHitungId = GeneratedColumn<String>(
    'satuan_hitung_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES satuan_hitung (id)',
    ),
  );
  static const VerificationMeta _izinkanDesimalMeta = const VerificationMeta(
    'izinkanDesimal',
  );
  @override
  late final GeneratedColumn<bool> izinkanDesimal = GeneratedColumn<bool>(
    'izinkan_desimal',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("izinkan_desimal" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _pakaiMesinMeta = const VerificationMeta(
    'pakaiMesin',
  );
  @override
  late final GeneratedColumn<bool> pakaiMesin = GeneratedColumn<bool>(
    'pakai_mesin',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("pakai_mesin" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _bobotSetaraGMeta = const VerificationMeta(
    'bobotSetaraG',
  );
  @override
  late final GeneratedColumn<int> bobotSetaraG = GeneratedColumn<int>(
    'bobot_setara_g',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nonaktifMeta = const VerificationMeta(
    'nonaktif',
  );
  @override
  late final GeneratedColumn<bool> nonaktif = GeneratedColumn<bool>(
    'nonaktif',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("nonaktif" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    dibuatPada,
    diubahPada,
    nama,
    kategori,
    tipe,
    hargaRp,
    beratMinimalG,
    pembulatanG,
    satuanHitungId,
    izinkanDesimal,
    pakaiMesin,
    bobotSetaraG,
    nonaktif,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'layanan';
  @override
  VerificationContext validateIntegrity(
    Insertable<LayananRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('dibuat_pada')) {
      context.handle(
        _dibuatPadaMeta,
        dibuatPada.isAcceptableOrUnknown(data['dibuat_pada']!, _dibuatPadaMeta),
      );
    }
    if (data.containsKey('diubah_pada')) {
      context.handle(
        _diubahPadaMeta,
        diubahPada.isAcceptableOrUnknown(data['diubah_pada']!, _diubahPadaMeta),
      );
    }
    if (data.containsKey('nama')) {
      context.handle(
        _namaMeta,
        nama.isAcceptableOrUnknown(data['nama']!, _namaMeta),
      );
    } else if (isInserting) {
      context.missing(_namaMeta);
    }
    if (data.containsKey('kategori')) {
      context.handle(
        _kategoriMeta,
        kategori.isAcceptableOrUnknown(data['kategori']!, _kategoriMeta),
      );
    }
    if (data.containsKey('tipe')) {
      context.handle(
        _tipeMeta,
        tipe.isAcceptableOrUnknown(data['tipe']!, _tipeMeta),
      );
    } else if (isInserting) {
      context.missing(_tipeMeta);
    }
    if (data.containsKey('harga_rp')) {
      context.handle(
        _hargaRpMeta,
        hargaRp.isAcceptableOrUnknown(data['harga_rp']!, _hargaRpMeta),
      );
    } else if (isInserting) {
      context.missing(_hargaRpMeta);
    }
    if (data.containsKey('berat_minimal_g')) {
      context.handle(
        _beratMinimalGMeta,
        beratMinimalG.isAcceptableOrUnknown(
          data['berat_minimal_g']!,
          _beratMinimalGMeta,
        ),
      );
    }
    if (data.containsKey('pembulatan_g')) {
      context.handle(
        _pembulatanGMeta,
        pembulatanG.isAcceptableOrUnknown(
          data['pembulatan_g']!,
          _pembulatanGMeta,
        ),
      );
    }
    if (data.containsKey('satuan_hitung_id')) {
      context.handle(
        _satuanHitungIdMeta,
        satuanHitungId.isAcceptableOrUnknown(
          data['satuan_hitung_id']!,
          _satuanHitungIdMeta,
        ),
      );
    }
    if (data.containsKey('izinkan_desimal')) {
      context.handle(
        _izinkanDesimalMeta,
        izinkanDesimal.isAcceptableOrUnknown(
          data['izinkan_desimal']!,
          _izinkanDesimalMeta,
        ),
      );
    }
    if (data.containsKey('pakai_mesin')) {
      context.handle(
        _pakaiMesinMeta,
        pakaiMesin.isAcceptableOrUnknown(data['pakai_mesin']!, _pakaiMesinMeta),
      );
    }
    if (data.containsKey('bobot_setara_g')) {
      context.handle(
        _bobotSetaraGMeta,
        bobotSetaraG.isAcceptableOrUnknown(
          data['bobot_setara_g']!,
          _bobotSetaraGMeta,
        ),
      );
    }
    if (data.containsKey('nonaktif')) {
      context.handle(
        _nonaktifMeta,
        nonaktif.isAcceptableOrUnknown(data['nonaktif']!, _nonaktifMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LayananRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LayananRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      dibuatPada: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}dibuat_pada'],
      )!,
      diubahPada: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}diubah_pada'],
      )!,
      nama: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nama'],
      )!,
      kategori: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kategori'],
      )!,
      tipe: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tipe'],
      )!,
      hargaRp: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}harga_rp'],
      )!,
      beratMinimalG: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}berat_minimal_g'],
      )!,
      pembulatanG: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pembulatan_g'],
      )!,
      satuanHitungId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}satuan_hitung_id'],
      ),
      izinkanDesimal: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}izinkan_desimal'],
      )!,
      pakaiMesin: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}pakai_mesin'],
      )!,
      bobotSetaraG: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}bobot_setara_g'],
      ),
      nonaktif: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}nonaktif'],
      )!,
    );
  }

  @override
  $LayananTable createAlias(String alias) {
    return $LayananTable(attachedDatabase, alias);
  }
}

class LayananRow extends DataClass implements Insertable<LayananRow> {
  final String id;
  final int dibuatPada;
  final int diubahPada;
  final String nama;
  final String kategori;

  /// `kiloan` / `satuan`.
  final String tipe;

  /// Per kg (kiloan) atau per satuan.
  final int hargaRp;
  final int beratMinimalG;

  /// 100 / 500 / 1000 gram (kiloan).
  final int pembulatanG;
  final String? satuanHitungId;
  final bool izinkanDesimal;
  final bool pakaiMesin;
  final int? bobotSetaraG;
  final bool nonaktif;
  const LayananRow({
    required this.id,
    required this.dibuatPada,
    required this.diubahPada,
    required this.nama,
    required this.kategori,
    required this.tipe,
    required this.hargaRp,
    required this.beratMinimalG,
    required this.pembulatanG,
    this.satuanHitungId,
    required this.izinkanDesimal,
    required this.pakaiMesin,
    this.bobotSetaraG,
    required this.nonaktif,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['dibuat_pada'] = Variable<int>(dibuatPada);
    map['diubah_pada'] = Variable<int>(diubahPada);
    map['nama'] = Variable<String>(nama);
    map['kategori'] = Variable<String>(kategori);
    map['tipe'] = Variable<String>(tipe);
    map['harga_rp'] = Variable<int>(hargaRp);
    map['berat_minimal_g'] = Variable<int>(beratMinimalG);
    map['pembulatan_g'] = Variable<int>(pembulatanG);
    if (!nullToAbsent || satuanHitungId != null) {
      map['satuan_hitung_id'] = Variable<String>(satuanHitungId);
    }
    map['izinkan_desimal'] = Variable<bool>(izinkanDesimal);
    map['pakai_mesin'] = Variable<bool>(pakaiMesin);
    if (!nullToAbsent || bobotSetaraG != null) {
      map['bobot_setara_g'] = Variable<int>(bobotSetaraG);
    }
    map['nonaktif'] = Variable<bool>(nonaktif);
    return map;
  }

  LayananCompanion toCompanion(bool nullToAbsent) {
    return LayananCompanion(
      id: Value(id),
      dibuatPada: Value(dibuatPada),
      diubahPada: Value(diubahPada),
      nama: Value(nama),
      kategori: Value(kategori),
      tipe: Value(tipe),
      hargaRp: Value(hargaRp),
      beratMinimalG: Value(beratMinimalG),
      pembulatanG: Value(pembulatanG),
      satuanHitungId: satuanHitungId == null && nullToAbsent
          ? const Value.absent()
          : Value(satuanHitungId),
      izinkanDesimal: Value(izinkanDesimal),
      pakaiMesin: Value(pakaiMesin),
      bobotSetaraG: bobotSetaraG == null && nullToAbsent
          ? const Value.absent()
          : Value(bobotSetaraG),
      nonaktif: Value(nonaktif),
    );
  }

  factory LayananRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LayananRow(
      id: serializer.fromJson<String>(json['id']),
      dibuatPada: serializer.fromJson<int>(json['dibuatPada']),
      diubahPada: serializer.fromJson<int>(json['diubahPada']),
      nama: serializer.fromJson<String>(json['nama']),
      kategori: serializer.fromJson<String>(json['kategori']),
      tipe: serializer.fromJson<String>(json['tipe']),
      hargaRp: serializer.fromJson<int>(json['hargaRp']),
      beratMinimalG: serializer.fromJson<int>(json['beratMinimalG']),
      pembulatanG: serializer.fromJson<int>(json['pembulatanG']),
      satuanHitungId: serializer.fromJson<String?>(json['satuanHitungId']),
      izinkanDesimal: serializer.fromJson<bool>(json['izinkanDesimal']),
      pakaiMesin: serializer.fromJson<bool>(json['pakaiMesin']),
      bobotSetaraG: serializer.fromJson<int?>(json['bobotSetaraG']),
      nonaktif: serializer.fromJson<bool>(json['nonaktif']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'dibuatPada': serializer.toJson<int>(dibuatPada),
      'diubahPada': serializer.toJson<int>(diubahPada),
      'nama': serializer.toJson<String>(nama),
      'kategori': serializer.toJson<String>(kategori),
      'tipe': serializer.toJson<String>(tipe),
      'hargaRp': serializer.toJson<int>(hargaRp),
      'beratMinimalG': serializer.toJson<int>(beratMinimalG),
      'pembulatanG': serializer.toJson<int>(pembulatanG),
      'satuanHitungId': serializer.toJson<String?>(satuanHitungId),
      'izinkanDesimal': serializer.toJson<bool>(izinkanDesimal),
      'pakaiMesin': serializer.toJson<bool>(pakaiMesin),
      'bobotSetaraG': serializer.toJson<int?>(bobotSetaraG),
      'nonaktif': serializer.toJson<bool>(nonaktif),
    };
  }

  LayananRow copyWith({
    String? id,
    int? dibuatPada,
    int? diubahPada,
    String? nama,
    String? kategori,
    String? tipe,
    int? hargaRp,
    int? beratMinimalG,
    int? pembulatanG,
    Value<String?> satuanHitungId = const Value.absent(),
    bool? izinkanDesimal,
    bool? pakaiMesin,
    Value<int?> bobotSetaraG = const Value.absent(),
    bool? nonaktif,
  }) => LayananRow(
    id: id ?? this.id,
    dibuatPada: dibuatPada ?? this.dibuatPada,
    diubahPada: diubahPada ?? this.diubahPada,
    nama: nama ?? this.nama,
    kategori: kategori ?? this.kategori,
    tipe: tipe ?? this.tipe,
    hargaRp: hargaRp ?? this.hargaRp,
    beratMinimalG: beratMinimalG ?? this.beratMinimalG,
    pembulatanG: pembulatanG ?? this.pembulatanG,
    satuanHitungId: satuanHitungId.present
        ? satuanHitungId.value
        : this.satuanHitungId,
    izinkanDesimal: izinkanDesimal ?? this.izinkanDesimal,
    pakaiMesin: pakaiMesin ?? this.pakaiMesin,
    bobotSetaraG: bobotSetaraG.present ? bobotSetaraG.value : this.bobotSetaraG,
    nonaktif: nonaktif ?? this.nonaktif,
  );
  LayananRow copyWithCompanion(LayananCompanion data) {
    return LayananRow(
      id: data.id.present ? data.id.value : this.id,
      dibuatPada: data.dibuatPada.present
          ? data.dibuatPada.value
          : this.dibuatPada,
      diubahPada: data.diubahPada.present
          ? data.diubahPada.value
          : this.diubahPada,
      nama: data.nama.present ? data.nama.value : this.nama,
      kategori: data.kategori.present ? data.kategori.value : this.kategori,
      tipe: data.tipe.present ? data.tipe.value : this.tipe,
      hargaRp: data.hargaRp.present ? data.hargaRp.value : this.hargaRp,
      beratMinimalG: data.beratMinimalG.present
          ? data.beratMinimalG.value
          : this.beratMinimalG,
      pembulatanG: data.pembulatanG.present
          ? data.pembulatanG.value
          : this.pembulatanG,
      satuanHitungId: data.satuanHitungId.present
          ? data.satuanHitungId.value
          : this.satuanHitungId,
      izinkanDesimal: data.izinkanDesimal.present
          ? data.izinkanDesimal.value
          : this.izinkanDesimal,
      pakaiMesin: data.pakaiMesin.present
          ? data.pakaiMesin.value
          : this.pakaiMesin,
      bobotSetaraG: data.bobotSetaraG.present
          ? data.bobotSetaraG.value
          : this.bobotSetaraG,
      nonaktif: data.nonaktif.present ? data.nonaktif.value : this.nonaktif,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LayananRow(')
          ..write('id: $id, ')
          ..write('dibuatPada: $dibuatPada, ')
          ..write('diubahPada: $diubahPada, ')
          ..write('nama: $nama, ')
          ..write('kategori: $kategori, ')
          ..write('tipe: $tipe, ')
          ..write('hargaRp: $hargaRp, ')
          ..write('beratMinimalG: $beratMinimalG, ')
          ..write('pembulatanG: $pembulatanG, ')
          ..write('satuanHitungId: $satuanHitungId, ')
          ..write('izinkanDesimal: $izinkanDesimal, ')
          ..write('pakaiMesin: $pakaiMesin, ')
          ..write('bobotSetaraG: $bobotSetaraG, ')
          ..write('nonaktif: $nonaktif')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    dibuatPada,
    diubahPada,
    nama,
    kategori,
    tipe,
    hargaRp,
    beratMinimalG,
    pembulatanG,
    satuanHitungId,
    izinkanDesimal,
    pakaiMesin,
    bobotSetaraG,
    nonaktif,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LayananRow &&
          other.id == this.id &&
          other.dibuatPada == this.dibuatPada &&
          other.diubahPada == this.diubahPada &&
          other.nama == this.nama &&
          other.kategori == this.kategori &&
          other.tipe == this.tipe &&
          other.hargaRp == this.hargaRp &&
          other.beratMinimalG == this.beratMinimalG &&
          other.pembulatanG == this.pembulatanG &&
          other.satuanHitungId == this.satuanHitungId &&
          other.izinkanDesimal == this.izinkanDesimal &&
          other.pakaiMesin == this.pakaiMesin &&
          other.bobotSetaraG == this.bobotSetaraG &&
          other.nonaktif == this.nonaktif);
}

class LayananCompanion extends UpdateCompanion<LayananRow> {
  final Value<String> id;
  final Value<int> dibuatPada;
  final Value<int> diubahPada;
  final Value<String> nama;
  final Value<String> kategori;
  final Value<String> tipe;
  final Value<int> hargaRp;
  final Value<int> beratMinimalG;
  final Value<int> pembulatanG;
  final Value<String?> satuanHitungId;
  final Value<bool> izinkanDesimal;
  final Value<bool> pakaiMesin;
  final Value<int?> bobotSetaraG;
  final Value<bool> nonaktif;
  final Value<int> rowid;
  const LayananCompanion({
    this.id = const Value.absent(),
    this.dibuatPada = const Value.absent(),
    this.diubahPada = const Value.absent(),
    this.nama = const Value.absent(),
    this.kategori = const Value.absent(),
    this.tipe = const Value.absent(),
    this.hargaRp = const Value.absent(),
    this.beratMinimalG = const Value.absent(),
    this.pembulatanG = const Value.absent(),
    this.satuanHitungId = const Value.absent(),
    this.izinkanDesimal = const Value.absent(),
    this.pakaiMesin = const Value.absent(),
    this.bobotSetaraG = const Value.absent(),
    this.nonaktif = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LayananCompanion.insert({
    this.id = const Value.absent(),
    this.dibuatPada = const Value.absent(),
    this.diubahPada = const Value.absent(),
    required String nama,
    this.kategori = const Value.absent(),
    required String tipe,
    required int hargaRp,
    this.beratMinimalG = const Value.absent(),
    this.pembulatanG = const Value.absent(),
    this.satuanHitungId = const Value.absent(),
    this.izinkanDesimal = const Value.absent(),
    this.pakaiMesin = const Value.absent(),
    this.bobotSetaraG = const Value.absent(),
    this.nonaktif = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : nama = Value(nama),
       tipe = Value(tipe),
       hargaRp = Value(hargaRp);
  static Insertable<LayananRow> custom({
    Expression<String>? id,
    Expression<int>? dibuatPada,
    Expression<int>? diubahPada,
    Expression<String>? nama,
    Expression<String>? kategori,
    Expression<String>? tipe,
    Expression<int>? hargaRp,
    Expression<int>? beratMinimalG,
    Expression<int>? pembulatanG,
    Expression<String>? satuanHitungId,
    Expression<bool>? izinkanDesimal,
    Expression<bool>? pakaiMesin,
    Expression<int>? bobotSetaraG,
    Expression<bool>? nonaktif,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (dibuatPada != null) 'dibuat_pada': dibuatPada,
      if (diubahPada != null) 'diubah_pada': diubahPada,
      if (nama != null) 'nama': nama,
      if (kategori != null) 'kategori': kategori,
      if (tipe != null) 'tipe': tipe,
      if (hargaRp != null) 'harga_rp': hargaRp,
      if (beratMinimalG != null) 'berat_minimal_g': beratMinimalG,
      if (pembulatanG != null) 'pembulatan_g': pembulatanG,
      if (satuanHitungId != null) 'satuan_hitung_id': satuanHitungId,
      if (izinkanDesimal != null) 'izinkan_desimal': izinkanDesimal,
      if (pakaiMesin != null) 'pakai_mesin': pakaiMesin,
      if (bobotSetaraG != null) 'bobot_setara_g': bobotSetaraG,
      if (nonaktif != null) 'nonaktif': nonaktif,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LayananCompanion copyWith({
    Value<String>? id,
    Value<int>? dibuatPada,
    Value<int>? diubahPada,
    Value<String>? nama,
    Value<String>? kategori,
    Value<String>? tipe,
    Value<int>? hargaRp,
    Value<int>? beratMinimalG,
    Value<int>? pembulatanG,
    Value<String?>? satuanHitungId,
    Value<bool>? izinkanDesimal,
    Value<bool>? pakaiMesin,
    Value<int?>? bobotSetaraG,
    Value<bool>? nonaktif,
    Value<int>? rowid,
  }) {
    return LayananCompanion(
      id: id ?? this.id,
      dibuatPada: dibuatPada ?? this.dibuatPada,
      diubahPada: diubahPada ?? this.diubahPada,
      nama: nama ?? this.nama,
      kategori: kategori ?? this.kategori,
      tipe: tipe ?? this.tipe,
      hargaRp: hargaRp ?? this.hargaRp,
      beratMinimalG: beratMinimalG ?? this.beratMinimalG,
      pembulatanG: pembulatanG ?? this.pembulatanG,
      satuanHitungId: satuanHitungId ?? this.satuanHitungId,
      izinkanDesimal: izinkanDesimal ?? this.izinkanDesimal,
      pakaiMesin: pakaiMesin ?? this.pakaiMesin,
      bobotSetaraG: bobotSetaraG ?? this.bobotSetaraG,
      nonaktif: nonaktif ?? this.nonaktif,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (dibuatPada.present) {
      map['dibuat_pada'] = Variable<int>(dibuatPada.value);
    }
    if (diubahPada.present) {
      map['diubah_pada'] = Variable<int>(diubahPada.value);
    }
    if (nama.present) {
      map['nama'] = Variable<String>(nama.value);
    }
    if (kategori.present) {
      map['kategori'] = Variable<String>(kategori.value);
    }
    if (tipe.present) {
      map['tipe'] = Variable<String>(tipe.value);
    }
    if (hargaRp.present) {
      map['harga_rp'] = Variable<int>(hargaRp.value);
    }
    if (beratMinimalG.present) {
      map['berat_minimal_g'] = Variable<int>(beratMinimalG.value);
    }
    if (pembulatanG.present) {
      map['pembulatan_g'] = Variable<int>(pembulatanG.value);
    }
    if (satuanHitungId.present) {
      map['satuan_hitung_id'] = Variable<String>(satuanHitungId.value);
    }
    if (izinkanDesimal.present) {
      map['izinkan_desimal'] = Variable<bool>(izinkanDesimal.value);
    }
    if (pakaiMesin.present) {
      map['pakai_mesin'] = Variable<bool>(pakaiMesin.value);
    }
    if (bobotSetaraG.present) {
      map['bobot_setara_g'] = Variable<int>(bobotSetaraG.value);
    }
    if (nonaktif.present) {
      map['nonaktif'] = Variable<bool>(nonaktif.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LayananCompanion(')
          ..write('id: $id, ')
          ..write('dibuatPada: $dibuatPada, ')
          ..write('diubahPada: $diubahPada, ')
          ..write('nama: $nama, ')
          ..write('kategori: $kategori, ')
          ..write('tipe: $tipe, ')
          ..write('hargaRp: $hargaRp, ')
          ..write('beratMinimalG: $beratMinimalG, ')
          ..write('pembulatanG: $pembulatanG, ')
          ..write('satuanHitungId: $satuanHitungId, ')
          ..write('izinkanDesimal: $izinkanDesimal, ')
          ..write('pakaiMesin: $pakaiMesin, ')
          ..write('bobotSetaraG: $bobotSetaraG, ')
          ..write('nonaktif: $nonaktif, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LayananPascaCuciTable extends LayananPascaCuci
    with TableInfo<$LayananPascaCuciTable, LayananPascaCuciRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LayananPascaCuciTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _dibuatPadaMeta = const VerificationMeta(
    'dibuatPada',
  );
  @override
  late final GeneratedColumn<int> dibuatPada = GeneratedColumn<int>(
    'dibuat_pada',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: sekarangMs,
  );
  static const VerificationMeta _diubahPadaMeta = const VerificationMeta(
    'diubahPada',
  );
  @override
  late final GeneratedColumn<int> diubahPada = GeneratedColumn<int>(
    'diubah_pada',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: sekarangMs,
  );
  static const VerificationMeta _layananIdMeta = const VerificationMeta(
    'layananId',
  );
  @override
  late final GeneratedColumn<String> layananId = GeneratedColumn<String>(
    'layanan_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES layanan (id)',
    ),
  );
  static const VerificationMeta _kelasIdMeta = const VerificationMeta(
    'kelasId',
  );
  @override
  late final GeneratedColumn<String> kelasId = GeneratedColumn<String>(
    'kelas_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES kelas_kecepatan (id)',
    ),
  );
  static const VerificationMeta _durasiMenitMeta = const VerificationMeta(
    'durasiMenit',
  );
  @override
  late final GeneratedColumn<int> durasiMenit = GeneratedColumn<int>(
    'durasi_menit',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    dibuatPada,
    diubahPada,
    layananId,
    kelasId,
    durasiMenit,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'layanan_pasca_cuci';
  @override
  VerificationContext validateIntegrity(
    Insertable<LayananPascaCuciRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('dibuat_pada')) {
      context.handle(
        _dibuatPadaMeta,
        dibuatPada.isAcceptableOrUnknown(data['dibuat_pada']!, _dibuatPadaMeta),
      );
    }
    if (data.containsKey('diubah_pada')) {
      context.handle(
        _diubahPadaMeta,
        diubahPada.isAcceptableOrUnknown(data['diubah_pada']!, _diubahPadaMeta),
      );
    }
    if (data.containsKey('layanan_id')) {
      context.handle(
        _layananIdMeta,
        layananId.isAcceptableOrUnknown(data['layanan_id']!, _layananIdMeta),
      );
    } else if (isInserting) {
      context.missing(_layananIdMeta);
    }
    if (data.containsKey('kelas_id')) {
      context.handle(
        _kelasIdMeta,
        kelasId.isAcceptableOrUnknown(data['kelas_id']!, _kelasIdMeta),
      );
    } else if (isInserting) {
      context.missing(_kelasIdMeta);
    }
    if (data.containsKey('durasi_menit')) {
      context.handle(
        _durasiMenitMeta,
        durasiMenit.isAcceptableOrUnknown(
          data['durasi_menit']!,
          _durasiMenitMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_durasiMenitMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {layananId, kelasId};
  @override
  LayananPascaCuciRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LayananPascaCuciRow(
      dibuatPada: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}dibuat_pada'],
      )!,
      diubahPada: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}diubah_pada'],
      )!,
      layananId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}layanan_id'],
      )!,
      kelasId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kelas_id'],
      )!,
      durasiMenit: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}durasi_menit'],
      )!,
    );
  }

  @override
  $LayananPascaCuciTable createAlias(String alias) {
    return $LayananPascaCuciTable(attachedDatabase, alias);
  }
}

class LayananPascaCuciRow extends DataClass
    implements Insertable<LayananPascaCuciRow> {
  final int dibuatPada;
  final int diubahPada;
  final String layananId;
  final String kelasId;
  final int durasiMenit;
  const LayananPascaCuciRow({
    required this.dibuatPada,
    required this.diubahPada,
    required this.layananId,
    required this.kelasId,
    required this.durasiMenit,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['dibuat_pada'] = Variable<int>(dibuatPada);
    map['diubah_pada'] = Variable<int>(diubahPada);
    map['layanan_id'] = Variable<String>(layananId);
    map['kelas_id'] = Variable<String>(kelasId);
    map['durasi_menit'] = Variable<int>(durasiMenit);
    return map;
  }

  LayananPascaCuciCompanion toCompanion(bool nullToAbsent) {
    return LayananPascaCuciCompanion(
      dibuatPada: Value(dibuatPada),
      diubahPada: Value(diubahPada),
      layananId: Value(layananId),
      kelasId: Value(kelasId),
      durasiMenit: Value(durasiMenit),
    );
  }

  factory LayananPascaCuciRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LayananPascaCuciRow(
      dibuatPada: serializer.fromJson<int>(json['dibuatPada']),
      diubahPada: serializer.fromJson<int>(json['diubahPada']),
      layananId: serializer.fromJson<String>(json['layananId']),
      kelasId: serializer.fromJson<String>(json['kelasId']),
      durasiMenit: serializer.fromJson<int>(json['durasiMenit']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'dibuatPada': serializer.toJson<int>(dibuatPada),
      'diubahPada': serializer.toJson<int>(diubahPada),
      'layananId': serializer.toJson<String>(layananId),
      'kelasId': serializer.toJson<String>(kelasId),
      'durasiMenit': serializer.toJson<int>(durasiMenit),
    };
  }

  LayananPascaCuciRow copyWith({
    int? dibuatPada,
    int? diubahPada,
    String? layananId,
    String? kelasId,
    int? durasiMenit,
  }) => LayananPascaCuciRow(
    dibuatPada: dibuatPada ?? this.dibuatPada,
    diubahPada: diubahPada ?? this.diubahPada,
    layananId: layananId ?? this.layananId,
    kelasId: kelasId ?? this.kelasId,
    durasiMenit: durasiMenit ?? this.durasiMenit,
  );
  LayananPascaCuciRow copyWithCompanion(LayananPascaCuciCompanion data) {
    return LayananPascaCuciRow(
      dibuatPada: data.dibuatPada.present
          ? data.dibuatPada.value
          : this.dibuatPada,
      diubahPada: data.diubahPada.present
          ? data.diubahPada.value
          : this.diubahPada,
      layananId: data.layananId.present ? data.layananId.value : this.layananId,
      kelasId: data.kelasId.present ? data.kelasId.value : this.kelasId,
      durasiMenit: data.durasiMenit.present
          ? data.durasiMenit.value
          : this.durasiMenit,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LayananPascaCuciRow(')
          ..write('dibuatPada: $dibuatPada, ')
          ..write('diubahPada: $diubahPada, ')
          ..write('layananId: $layananId, ')
          ..write('kelasId: $kelasId, ')
          ..write('durasiMenit: $durasiMenit')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(dibuatPada, diubahPada, layananId, kelasId, durasiMenit);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LayananPascaCuciRow &&
          other.dibuatPada == this.dibuatPada &&
          other.diubahPada == this.diubahPada &&
          other.layananId == this.layananId &&
          other.kelasId == this.kelasId &&
          other.durasiMenit == this.durasiMenit);
}

class LayananPascaCuciCompanion extends UpdateCompanion<LayananPascaCuciRow> {
  final Value<int> dibuatPada;
  final Value<int> diubahPada;
  final Value<String> layananId;
  final Value<String> kelasId;
  final Value<int> durasiMenit;
  final Value<int> rowid;
  const LayananPascaCuciCompanion({
    this.dibuatPada = const Value.absent(),
    this.diubahPada = const Value.absent(),
    this.layananId = const Value.absent(),
    this.kelasId = const Value.absent(),
    this.durasiMenit = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LayananPascaCuciCompanion.insert({
    this.dibuatPada = const Value.absent(),
    this.diubahPada = const Value.absent(),
    required String layananId,
    required String kelasId,
    required int durasiMenit,
    this.rowid = const Value.absent(),
  }) : layananId = Value(layananId),
       kelasId = Value(kelasId),
       durasiMenit = Value(durasiMenit);
  static Insertable<LayananPascaCuciRow> custom({
    Expression<int>? dibuatPada,
    Expression<int>? diubahPada,
    Expression<String>? layananId,
    Expression<String>? kelasId,
    Expression<int>? durasiMenit,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (dibuatPada != null) 'dibuat_pada': dibuatPada,
      if (diubahPada != null) 'diubah_pada': diubahPada,
      if (layananId != null) 'layanan_id': layananId,
      if (kelasId != null) 'kelas_id': kelasId,
      if (durasiMenit != null) 'durasi_menit': durasiMenit,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LayananPascaCuciCompanion copyWith({
    Value<int>? dibuatPada,
    Value<int>? diubahPada,
    Value<String>? layananId,
    Value<String>? kelasId,
    Value<int>? durasiMenit,
    Value<int>? rowid,
  }) {
    return LayananPascaCuciCompanion(
      dibuatPada: dibuatPada ?? this.dibuatPada,
      diubahPada: diubahPada ?? this.diubahPada,
      layananId: layananId ?? this.layananId,
      kelasId: kelasId ?? this.kelasId,
      durasiMenit: durasiMenit ?? this.durasiMenit,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (dibuatPada.present) {
      map['dibuat_pada'] = Variable<int>(dibuatPada.value);
    }
    if (diubahPada.present) {
      map['diubah_pada'] = Variable<int>(diubahPada.value);
    }
    if (layananId.present) {
      map['layanan_id'] = Variable<String>(layananId.value);
    }
    if (kelasId.present) {
      map['kelas_id'] = Variable<String>(kelasId.value);
    }
    if (durasiMenit.present) {
      map['durasi_menit'] = Variable<int>(durasiMenit.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LayananPascaCuciCompanion(')
          ..write('dibuatPada: $dibuatPada, ')
          ..write('diubahPada: $diubahPada, ')
          ..write('layananId: $layananId, ')
          ..write('kelasId: $kelasId, ')
          ..write('durasiMenit: $durasiMenit, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LayananBiayaKelasTable extends LayananBiayaKelas
    with TableInfo<$LayananBiayaKelasTable, LayananBiayaKelasRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LayananBiayaKelasTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _dibuatPadaMeta = const VerificationMeta(
    'dibuatPada',
  );
  @override
  late final GeneratedColumn<int> dibuatPada = GeneratedColumn<int>(
    'dibuat_pada',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: sekarangMs,
  );
  static const VerificationMeta _diubahPadaMeta = const VerificationMeta(
    'diubahPada',
  );
  @override
  late final GeneratedColumn<int> diubahPada = GeneratedColumn<int>(
    'diubah_pada',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: sekarangMs,
  );
  static const VerificationMeta _layananIdMeta = const VerificationMeta(
    'layananId',
  );
  @override
  late final GeneratedColumn<String> layananId = GeneratedColumn<String>(
    'layanan_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES layanan (id)',
    ),
  );
  static const VerificationMeta _kelasIdMeta = const VerificationMeta(
    'kelasId',
  );
  @override
  late final GeneratedColumn<String> kelasId = GeneratedColumn<String>(
    'kelas_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES kelas_kecepatan (id)',
    ),
  );
  static const VerificationMeta _jenisMeta = const VerificationMeta('jenis');
  @override
  late final GeneratedColumn<String> jenis = GeneratedColumn<String>(
    'jenis',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nilaiMeta = const VerificationMeta('nilai');
  @override
  late final GeneratedColumn<int> nilai = GeneratedColumn<int>(
    'nilai',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    dibuatPada,
    diubahPada,
    layananId,
    kelasId,
    jenis,
    nilai,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'layanan_biaya_kelas';
  @override
  VerificationContext validateIntegrity(
    Insertable<LayananBiayaKelasRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('dibuat_pada')) {
      context.handle(
        _dibuatPadaMeta,
        dibuatPada.isAcceptableOrUnknown(data['dibuat_pada']!, _dibuatPadaMeta),
      );
    }
    if (data.containsKey('diubah_pada')) {
      context.handle(
        _diubahPadaMeta,
        diubahPada.isAcceptableOrUnknown(data['diubah_pada']!, _diubahPadaMeta),
      );
    }
    if (data.containsKey('layanan_id')) {
      context.handle(
        _layananIdMeta,
        layananId.isAcceptableOrUnknown(data['layanan_id']!, _layananIdMeta),
      );
    } else if (isInserting) {
      context.missing(_layananIdMeta);
    }
    if (data.containsKey('kelas_id')) {
      context.handle(
        _kelasIdMeta,
        kelasId.isAcceptableOrUnknown(data['kelas_id']!, _kelasIdMeta),
      );
    } else if (isInserting) {
      context.missing(_kelasIdMeta);
    }
    if (data.containsKey('jenis')) {
      context.handle(
        _jenisMeta,
        jenis.isAcceptableOrUnknown(data['jenis']!, _jenisMeta),
      );
    } else if (isInserting) {
      context.missing(_jenisMeta);
    }
    if (data.containsKey('nilai')) {
      context.handle(
        _nilaiMeta,
        nilai.isAcceptableOrUnknown(data['nilai']!, _nilaiMeta),
      );
    } else if (isInserting) {
      context.missing(_nilaiMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {layananId, kelasId};
  @override
  LayananBiayaKelasRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LayananBiayaKelasRow(
      dibuatPada: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}dibuat_pada'],
      )!,
      diubahPada: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}diubah_pada'],
      )!,
      layananId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}layanan_id'],
      )!,
      kelasId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kelas_id'],
      )!,
      jenis: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}jenis'],
      )!,
      nilai: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}nilai'],
      )!,
    );
  }

  @override
  $LayananBiayaKelasTable createAlias(String alias) {
    return $LayananBiayaKelasTable(attachedDatabase, alias);
  }
}

class LayananBiayaKelasRow extends DataClass
    implements Insertable<LayananBiayaKelasRow> {
  final int dibuatPada;
  final int diubahPada;
  final String layananId;
  final String kelasId;

  /// `persen` / `nominal`.
  final String jenis;

  /// Persen ×100, atau Rupiah per satuan hitung.
  final int nilai;
  const LayananBiayaKelasRow({
    required this.dibuatPada,
    required this.diubahPada,
    required this.layananId,
    required this.kelasId,
    required this.jenis,
    required this.nilai,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['dibuat_pada'] = Variable<int>(dibuatPada);
    map['diubah_pada'] = Variable<int>(diubahPada);
    map['layanan_id'] = Variable<String>(layananId);
    map['kelas_id'] = Variable<String>(kelasId);
    map['jenis'] = Variable<String>(jenis);
    map['nilai'] = Variable<int>(nilai);
    return map;
  }

  LayananBiayaKelasCompanion toCompanion(bool nullToAbsent) {
    return LayananBiayaKelasCompanion(
      dibuatPada: Value(dibuatPada),
      diubahPada: Value(diubahPada),
      layananId: Value(layananId),
      kelasId: Value(kelasId),
      jenis: Value(jenis),
      nilai: Value(nilai),
    );
  }

  factory LayananBiayaKelasRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LayananBiayaKelasRow(
      dibuatPada: serializer.fromJson<int>(json['dibuatPada']),
      diubahPada: serializer.fromJson<int>(json['diubahPada']),
      layananId: serializer.fromJson<String>(json['layananId']),
      kelasId: serializer.fromJson<String>(json['kelasId']),
      jenis: serializer.fromJson<String>(json['jenis']),
      nilai: serializer.fromJson<int>(json['nilai']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'dibuatPada': serializer.toJson<int>(dibuatPada),
      'diubahPada': serializer.toJson<int>(diubahPada),
      'layananId': serializer.toJson<String>(layananId),
      'kelasId': serializer.toJson<String>(kelasId),
      'jenis': serializer.toJson<String>(jenis),
      'nilai': serializer.toJson<int>(nilai),
    };
  }

  LayananBiayaKelasRow copyWith({
    int? dibuatPada,
    int? diubahPada,
    String? layananId,
    String? kelasId,
    String? jenis,
    int? nilai,
  }) => LayananBiayaKelasRow(
    dibuatPada: dibuatPada ?? this.dibuatPada,
    diubahPada: diubahPada ?? this.diubahPada,
    layananId: layananId ?? this.layananId,
    kelasId: kelasId ?? this.kelasId,
    jenis: jenis ?? this.jenis,
    nilai: nilai ?? this.nilai,
  );
  LayananBiayaKelasRow copyWithCompanion(LayananBiayaKelasCompanion data) {
    return LayananBiayaKelasRow(
      dibuatPada: data.dibuatPada.present
          ? data.dibuatPada.value
          : this.dibuatPada,
      diubahPada: data.diubahPada.present
          ? data.diubahPada.value
          : this.diubahPada,
      layananId: data.layananId.present ? data.layananId.value : this.layananId,
      kelasId: data.kelasId.present ? data.kelasId.value : this.kelasId,
      jenis: data.jenis.present ? data.jenis.value : this.jenis,
      nilai: data.nilai.present ? data.nilai.value : this.nilai,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LayananBiayaKelasRow(')
          ..write('dibuatPada: $dibuatPada, ')
          ..write('diubahPada: $diubahPada, ')
          ..write('layananId: $layananId, ')
          ..write('kelasId: $kelasId, ')
          ..write('jenis: $jenis, ')
          ..write('nilai: $nilai')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(dibuatPada, diubahPada, layananId, kelasId, jenis, nilai);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LayananBiayaKelasRow &&
          other.dibuatPada == this.dibuatPada &&
          other.diubahPada == this.diubahPada &&
          other.layananId == this.layananId &&
          other.kelasId == this.kelasId &&
          other.jenis == this.jenis &&
          other.nilai == this.nilai);
}

class LayananBiayaKelasCompanion extends UpdateCompanion<LayananBiayaKelasRow> {
  final Value<int> dibuatPada;
  final Value<int> diubahPada;
  final Value<String> layananId;
  final Value<String> kelasId;
  final Value<String> jenis;
  final Value<int> nilai;
  final Value<int> rowid;
  const LayananBiayaKelasCompanion({
    this.dibuatPada = const Value.absent(),
    this.diubahPada = const Value.absent(),
    this.layananId = const Value.absent(),
    this.kelasId = const Value.absent(),
    this.jenis = const Value.absent(),
    this.nilai = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LayananBiayaKelasCompanion.insert({
    this.dibuatPada = const Value.absent(),
    this.diubahPada = const Value.absent(),
    required String layananId,
    required String kelasId,
    required String jenis,
    required int nilai,
    this.rowid = const Value.absent(),
  }) : layananId = Value(layananId),
       kelasId = Value(kelasId),
       jenis = Value(jenis),
       nilai = Value(nilai);
  static Insertable<LayananBiayaKelasRow> custom({
    Expression<int>? dibuatPada,
    Expression<int>? diubahPada,
    Expression<String>? layananId,
    Expression<String>? kelasId,
    Expression<String>? jenis,
    Expression<int>? nilai,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (dibuatPada != null) 'dibuat_pada': dibuatPada,
      if (diubahPada != null) 'diubah_pada': diubahPada,
      if (layananId != null) 'layanan_id': layananId,
      if (kelasId != null) 'kelas_id': kelasId,
      if (jenis != null) 'jenis': jenis,
      if (nilai != null) 'nilai': nilai,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LayananBiayaKelasCompanion copyWith({
    Value<int>? dibuatPada,
    Value<int>? diubahPada,
    Value<String>? layananId,
    Value<String>? kelasId,
    Value<String>? jenis,
    Value<int>? nilai,
    Value<int>? rowid,
  }) {
    return LayananBiayaKelasCompanion(
      dibuatPada: dibuatPada ?? this.dibuatPada,
      diubahPada: diubahPada ?? this.diubahPada,
      layananId: layananId ?? this.layananId,
      kelasId: kelasId ?? this.kelasId,
      jenis: jenis ?? this.jenis,
      nilai: nilai ?? this.nilai,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (dibuatPada.present) {
      map['dibuat_pada'] = Variable<int>(dibuatPada.value);
    }
    if (diubahPada.present) {
      map['diubah_pada'] = Variable<int>(diubahPada.value);
    }
    if (layananId.present) {
      map['layanan_id'] = Variable<String>(layananId.value);
    }
    if (kelasId.present) {
      map['kelas_id'] = Variable<String>(kelasId.value);
    }
    if (jenis.present) {
      map['jenis'] = Variable<String>(jenis.value);
    }
    if (nilai.present) {
      map['nilai'] = Variable<int>(nilai.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LayananBiayaKelasCompanion(')
          ..write('dibuatPada: $dibuatPada, ')
          ..write('diubahPada: $diubahPada, ')
          ..write('layananId: $layananId, ')
          ..write('kelasId: $kelasId, ')
          ..write('jenis: $jenis, ')
          ..write('nilai: $nilai, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MesinTable extends Mesin with TableInfo<$MesinTable, MesinRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MesinTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: uuidBaru,
  );
  static const VerificationMeta _dibuatPadaMeta = const VerificationMeta(
    'dibuatPada',
  );
  @override
  late final GeneratedColumn<int> dibuatPada = GeneratedColumn<int>(
    'dibuat_pada',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: sekarangMs,
  );
  static const VerificationMeta _diubahPadaMeta = const VerificationMeta(
    'diubahPada',
  );
  @override
  late final GeneratedColumn<int> diubahPada = GeneratedColumn<int>(
    'diubah_pada',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: sekarangMs,
  );
  static const VerificationMeta _namaMeta = const VerificationMeta('nama');
  @override
  late final GeneratedColumn<String> nama = GeneratedColumn<String>(
    'nama',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _urutanMeta = const VerificationMeta('urutan');
  @override
  late final GeneratedColumn<int> urutan = GeneratedColumn<int>(
    'urutan',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _kapasitasGMeta = const VerificationMeta(
    'kapasitasG',
  );
  @override
  late final GeneratedColumn<int> kapasitasG = GeneratedColumn<int>(
    'kapasitas_g',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _durasiSiklusMenitMeta = const VerificationMeta(
    'durasiSiklusMenit',
  );
  @override
  late final GeneratedColumn<int> durasiSiklusMenit = GeneratedColumn<int>(
    'durasi_siklus_menit',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('aktif'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    dibuatPada,
    diubahPada,
    nama,
    urutan,
    kapasitasG,
    durasiSiklusMenit,
    status,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'mesin';
  @override
  VerificationContext validateIntegrity(
    Insertable<MesinRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('dibuat_pada')) {
      context.handle(
        _dibuatPadaMeta,
        dibuatPada.isAcceptableOrUnknown(data['dibuat_pada']!, _dibuatPadaMeta),
      );
    }
    if (data.containsKey('diubah_pada')) {
      context.handle(
        _diubahPadaMeta,
        diubahPada.isAcceptableOrUnknown(data['diubah_pada']!, _diubahPadaMeta),
      );
    }
    if (data.containsKey('nama')) {
      context.handle(
        _namaMeta,
        nama.isAcceptableOrUnknown(data['nama']!, _namaMeta),
      );
    } else if (isInserting) {
      context.missing(_namaMeta);
    }
    if (data.containsKey('urutan')) {
      context.handle(
        _urutanMeta,
        urutan.isAcceptableOrUnknown(data['urutan']!, _urutanMeta),
      );
    } else if (isInserting) {
      context.missing(_urutanMeta);
    }
    if (data.containsKey('kapasitas_g')) {
      context.handle(
        _kapasitasGMeta,
        kapasitasG.isAcceptableOrUnknown(data['kapasitas_g']!, _kapasitasGMeta),
      );
    } else if (isInserting) {
      context.missing(_kapasitasGMeta);
    }
    if (data.containsKey('durasi_siklus_menit')) {
      context.handle(
        _durasiSiklusMenitMeta,
        durasiSiklusMenit.isAcceptableOrUnknown(
          data['durasi_siklus_menit']!,
          _durasiSiklusMenitMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_durasiSiklusMenitMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MesinRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MesinRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      dibuatPada: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}dibuat_pada'],
      )!,
      diubahPada: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}diubah_pada'],
      )!,
      nama: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nama'],
      )!,
      urutan: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}urutan'],
      )!,
      kapasitasG: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}kapasitas_g'],
      )!,
      durasiSiklusMenit: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}durasi_siklus_menit'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
    );
  }

  @override
  $MesinTable createAlias(String alias) {
    return $MesinTable(attachedDatabase, alias);
  }
}

class MesinRow extends DataClass implements Insertable<MesinRow> {
  final String id;
  final int dibuatPada;
  final int diubahPada;
  final String nama;

  /// Penentu seri (SPEC 5.2).
  final int urutan;
  final int kapasitasG;
  final int durasiSiklusMenit;

  /// `aktif` / `rusak` / `perawatan` / `nonaktif`.
  final String status;
  const MesinRow({
    required this.id,
    required this.dibuatPada,
    required this.diubahPada,
    required this.nama,
    required this.urutan,
    required this.kapasitasG,
    required this.durasiSiklusMenit,
    required this.status,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['dibuat_pada'] = Variable<int>(dibuatPada);
    map['diubah_pada'] = Variable<int>(diubahPada);
    map['nama'] = Variable<String>(nama);
    map['urutan'] = Variable<int>(urutan);
    map['kapasitas_g'] = Variable<int>(kapasitasG);
    map['durasi_siklus_menit'] = Variable<int>(durasiSiklusMenit);
    map['status'] = Variable<String>(status);
    return map;
  }

  MesinCompanion toCompanion(bool nullToAbsent) {
    return MesinCompanion(
      id: Value(id),
      dibuatPada: Value(dibuatPada),
      diubahPada: Value(diubahPada),
      nama: Value(nama),
      urutan: Value(urutan),
      kapasitasG: Value(kapasitasG),
      durasiSiklusMenit: Value(durasiSiklusMenit),
      status: Value(status),
    );
  }

  factory MesinRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MesinRow(
      id: serializer.fromJson<String>(json['id']),
      dibuatPada: serializer.fromJson<int>(json['dibuatPada']),
      diubahPada: serializer.fromJson<int>(json['diubahPada']),
      nama: serializer.fromJson<String>(json['nama']),
      urutan: serializer.fromJson<int>(json['urutan']),
      kapasitasG: serializer.fromJson<int>(json['kapasitasG']),
      durasiSiklusMenit: serializer.fromJson<int>(json['durasiSiklusMenit']),
      status: serializer.fromJson<String>(json['status']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'dibuatPada': serializer.toJson<int>(dibuatPada),
      'diubahPada': serializer.toJson<int>(diubahPada),
      'nama': serializer.toJson<String>(nama),
      'urutan': serializer.toJson<int>(urutan),
      'kapasitasG': serializer.toJson<int>(kapasitasG),
      'durasiSiklusMenit': serializer.toJson<int>(durasiSiklusMenit),
      'status': serializer.toJson<String>(status),
    };
  }

  MesinRow copyWith({
    String? id,
    int? dibuatPada,
    int? diubahPada,
    String? nama,
    int? urutan,
    int? kapasitasG,
    int? durasiSiklusMenit,
    String? status,
  }) => MesinRow(
    id: id ?? this.id,
    dibuatPada: dibuatPada ?? this.dibuatPada,
    diubahPada: diubahPada ?? this.diubahPada,
    nama: nama ?? this.nama,
    urutan: urutan ?? this.urutan,
    kapasitasG: kapasitasG ?? this.kapasitasG,
    durasiSiklusMenit: durasiSiklusMenit ?? this.durasiSiklusMenit,
    status: status ?? this.status,
  );
  MesinRow copyWithCompanion(MesinCompanion data) {
    return MesinRow(
      id: data.id.present ? data.id.value : this.id,
      dibuatPada: data.dibuatPada.present
          ? data.dibuatPada.value
          : this.dibuatPada,
      diubahPada: data.diubahPada.present
          ? data.diubahPada.value
          : this.diubahPada,
      nama: data.nama.present ? data.nama.value : this.nama,
      urutan: data.urutan.present ? data.urutan.value : this.urutan,
      kapasitasG: data.kapasitasG.present
          ? data.kapasitasG.value
          : this.kapasitasG,
      durasiSiklusMenit: data.durasiSiklusMenit.present
          ? data.durasiSiklusMenit.value
          : this.durasiSiklusMenit,
      status: data.status.present ? data.status.value : this.status,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MesinRow(')
          ..write('id: $id, ')
          ..write('dibuatPada: $dibuatPada, ')
          ..write('diubahPada: $diubahPada, ')
          ..write('nama: $nama, ')
          ..write('urutan: $urutan, ')
          ..write('kapasitasG: $kapasitasG, ')
          ..write('durasiSiklusMenit: $durasiSiklusMenit, ')
          ..write('status: $status')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    dibuatPada,
    diubahPada,
    nama,
    urutan,
    kapasitasG,
    durasiSiklusMenit,
    status,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MesinRow &&
          other.id == this.id &&
          other.dibuatPada == this.dibuatPada &&
          other.diubahPada == this.diubahPada &&
          other.nama == this.nama &&
          other.urutan == this.urutan &&
          other.kapasitasG == this.kapasitasG &&
          other.durasiSiklusMenit == this.durasiSiklusMenit &&
          other.status == this.status);
}

class MesinCompanion extends UpdateCompanion<MesinRow> {
  final Value<String> id;
  final Value<int> dibuatPada;
  final Value<int> diubahPada;
  final Value<String> nama;
  final Value<int> urutan;
  final Value<int> kapasitasG;
  final Value<int> durasiSiklusMenit;
  final Value<String> status;
  final Value<int> rowid;
  const MesinCompanion({
    this.id = const Value.absent(),
    this.dibuatPada = const Value.absent(),
    this.diubahPada = const Value.absent(),
    this.nama = const Value.absent(),
    this.urutan = const Value.absent(),
    this.kapasitasG = const Value.absent(),
    this.durasiSiklusMenit = const Value.absent(),
    this.status = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MesinCompanion.insert({
    this.id = const Value.absent(),
    this.dibuatPada = const Value.absent(),
    this.diubahPada = const Value.absent(),
    required String nama,
    required int urutan,
    required int kapasitasG,
    required int durasiSiklusMenit,
    this.status = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : nama = Value(nama),
       urutan = Value(urutan),
       kapasitasG = Value(kapasitasG),
       durasiSiklusMenit = Value(durasiSiklusMenit);
  static Insertable<MesinRow> custom({
    Expression<String>? id,
    Expression<int>? dibuatPada,
    Expression<int>? diubahPada,
    Expression<String>? nama,
    Expression<int>? urutan,
    Expression<int>? kapasitasG,
    Expression<int>? durasiSiklusMenit,
    Expression<String>? status,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (dibuatPada != null) 'dibuat_pada': dibuatPada,
      if (diubahPada != null) 'diubah_pada': diubahPada,
      if (nama != null) 'nama': nama,
      if (urutan != null) 'urutan': urutan,
      if (kapasitasG != null) 'kapasitas_g': kapasitasG,
      if (durasiSiklusMenit != null) 'durasi_siklus_menit': durasiSiklusMenit,
      if (status != null) 'status': status,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MesinCompanion copyWith({
    Value<String>? id,
    Value<int>? dibuatPada,
    Value<int>? diubahPada,
    Value<String>? nama,
    Value<int>? urutan,
    Value<int>? kapasitasG,
    Value<int>? durasiSiklusMenit,
    Value<String>? status,
    Value<int>? rowid,
  }) {
    return MesinCompanion(
      id: id ?? this.id,
      dibuatPada: dibuatPada ?? this.dibuatPada,
      diubahPada: diubahPada ?? this.diubahPada,
      nama: nama ?? this.nama,
      urutan: urutan ?? this.urutan,
      kapasitasG: kapasitasG ?? this.kapasitasG,
      durasiSiklusMenit: durasiSiklusMenit ?? this.durasiSiklusMenit,
      status: status ?? this.status,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (dibuatPada.present) {
      map['dibuat_pada'] = Variable<int>(dibuatPada.value);
    }
    if (diubahPada.present) {
      map['diubah_pada'] = Variable<int>(diubahPada.value);
    }
    if (nama.present) {
      map['nama'] = Variable<String>(nama.value);
    }
    if (urutan.present) {
      map['urutan'] = Variable<int>(urutan.value);
    }
    if (kapasitasG.present) {
      map['kapasitas_g'] = Variable<int>(kapasitasG.value);
    }
    if (durasiSiklusMenit.present) {
      map['durasi_siklus_menit'] = Variable<int>(durasiSiklusMenit.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MesinCompanion(')
          ..write('id: $id, ')
          ..write('dibuatPada: $dibuatPada, ')
          ..write('diubahPada: $diubahPada, ')
          ..write('nama: $nama, ')
          ..write('urutan: $urutan, ')
          ..write('kapasitasG: $kapasitasG, ')
          ..write('durasiSiklusMenit: $durasiSiklusMenit, ')
          ..write('status: $status, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $KategoriPengeluaranTable extends KategoriPengeluaran
    with TableInfo<$KategoriPengeluaranTable, KategoriPengeluaranRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $KategoriPengeluaranTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: uuidBaru,
  );
  static const VerificationMeta _dibuatPadaMeta = const VerificationMeta(
    'dibuatPada',
  );
  @override
  late final GeneratedColumn<int> dibuatPada = GeneratedColumn<int>(
    'dibuat_pada',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: sekarangMs,
  );
  static const VerificationMeta _diubahPadaMeta = const VerificationMeta(
    'diubahPada',
  );
  @override
  late final GeneratedColumn<int> diubahPada = GeneratedColumn<int>(
    'diubah_pada',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: sekarangMs,
  );
  static const VerificationMeta _namaMeta = const VerificationMeta('nama');
  @override
  late final GeneratedColumn<String> nama = GeneratedColumn<String>(
    'nama',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _nonaktifMeta = const VerificationMeta(
    'nonaktif',
  );
  @override
  late final GeneratedColumn<bool> nonaktif = GeneratedColumn<bool>(
    'nonaktif',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("nonaktif" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    dibuatPada,
    diubahPada,
    nama,
    nonaktif,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'kategori_pengeluaran';
  @override
  VerificationContext validateIntegrity(
    Insertable<KategoriPengeluaranRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('dibuat_pada')) {
      context.handle(
        _dibuatPadaMeta,
        dibuatPada.isAcceptableOrUnknown(data['dibuat_pada']!, _dibuatPadaMeta),
      );
    }
    if (data.containsKey('diubah_pada')) {
      context.handle(
        _diubahPadaMeta,
        diubahPada.isAcceptableOrUnknown(data['diubah_pada']!, _diubahPadaMeta),
      );
    }
    if (data.containsKey('nama')) {
      context.handle(
        _namaMeta,
        nama.isAcceptableOrUnknown(data['nama']!, _namaMeta),
      );
    } else if (isInserting) {
      context.missing(_namaMeta);
    }
    if (data.containsKey('nonaktif')) {
      context.handle(
        _nonaktifMeta,
        nonaktif.isAcceptableOrUnknown(data['nonaktif']!, _nonaktifMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  KategoriPengeluaranRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return KategoriPengeluaranRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      dibuatPada: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}dibuat_pada'],
      )!,
      diubahPada: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}diubah_pada'],
      )!,
      nama: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nama'],
      )!,
      nonaktif: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}nonaktif'],
      )!,
    );
  }

  @override
  $KategoriPengeluaranTable createAlias(String alias) {
    return $KategoriPengeluaranTable(attachedDatabase, alias);
  }
}

class KategoriPengeluaranRow extends DataClass
    implements Insertable<KategoriPengeluaranRow> {
  final String id;
  final int dibuatPada;
  final int diubahPada;
  final String nama;
  final bool nonaktif;
  const KategoriPengeluaranRow({
    required this.id,
    required this.dibuatPada,
    required this.diubahPada,
    required this.nama,
    required this.nonaktif,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['dibuat_pada'] = Variable<int>(dibuatPada);
    map['diubah_pada'] = Variable<int>(diubahPada);
    map['nama'] = Variable<String>(nama);
    map['nonaktif'] = Variable<bool>(nonaktif);
    return map;
  }

  KategoriPengeluaranCompanion toCompanion(bool nullToAbsent) {
    return KategoriPengeluaranCompanion(
      id: Value(id),
      dibuatPada: Value(dibuatPada),
      diubahPada: Value(diubahPada),
      nama: Value(nama),
      nonaktif: Value(nonaktif),
    );
  }

  factory KategoriPengeluaranRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return KategoriPengeluaranRow(
      id: serializer.fromJson<String>(json['id']),
      dibuatPada: serializer.fromJson<int>(json['dibuatPada']),
      diubahPada: serializer.fromJson<int>(json['diubahPada']),
      nama: serializer.fromJson<String>(json['nama']),
      nonaktif: serializer.fromJson<bool>(json['nonaktif']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'dibuatPada': serializer.toJson<int>(dibuatPada),
      'diubahPada': serializer.toJson<int>(diubahPada),
      'nama': serializer.toJson<String>(nama),
      'nonaktif': serializer.toJson<bool>(nonaktif),
    };
  }

  KategoriPengeluaranRow copyWith({
    String? id,
    int? dibuatPada,
    int? diubahPada,
    String? nama,
    bool? nonaktif,
  }) => KategoriPengeluaranRow(
    id: id ?? this.id,
    dibuatPada: dibuatPada ?? this.dibuatPada,
    diubahPada: diubahPada ?? this.diubahPada,
    nama: nama ?? this.nama,
    nonaktif: nonaktif ?? this.nonaktif,
  );
  KategoriPengeluaranRow copyWithCompanion(KategoriPengeluaranCompanion data) {
    return KategoriPengeluaranRow(
      id: data.id.present ? data.id.value : this.id,
      dibuatPada: data.dibuatPada.present
          ? data.dibuatPada.value
          : this.dibuatPada,
      diubahPada: data.diubahPada.present
          ? data.diubahPada.value
          : this.diubahPada,
      nama: data.nama.present ? data.nama.value : this.nama,
      nonaktif: data.nonaktif.present ? data.nonaktif.value : this.nonaktif,
    );
  }

  @override
  String toString() {
    return (StringBuffer('KategoriPengeluaranRow(')
          ..write('id: $id, ')
          ..write('dibuatPada: $dibuatPada, ')
          ..write('diubahPada: $diubahPada, ')
          ..write('nama: $nama, ')
          ..write('nonaktif: $nonaktif')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, dibuatPada, diubahPada, nama, nonaktif);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is KategoriPengeluaranRow &&
          other.id == this.id &&
          other.dibuatPada == this.dibuatPada &&
          other.diubahPada == this.diubahPada &&
          other.nama == this.nama &&
          other.nonaktif == this.nonaktif);
}

class KategoriPengeluaranCompanion
    extends UpdateCompanion<KategoriPengeluaranRow> {
  final Value<String> id;
  final Value<int> dibuatPada;
  final Value<int> diubahPada;
  final Value<String> nama;
  final Value<bool> nonaktif;
  final Value<int> rowid;
  const KategoriPengeluaranCompanion({
    this.id = const Value.absent(),
    this.dibuatPada = const Value.absent(),
    this.diubahPada = const Value.absent(),
    this.nama = const Value.absent(),
    this.nonaktif = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  KategoriPengeluaranCompanion.insert({
    this.id = const Value.absent(),
    this.dibuatPada = const Value.absent(),
    this.diubahPada = const Value.absent(),
    required String nama,
    this.nonaktif = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : nama = Value(nama);
  static Insertable<KategoriPengeluaranRow> custom({
    Expression<String>? id,
    Expression<int>? dibuatPada,
    Expression<int>? diubahPada,
    Expression<String>? nama,
    Expression<bool>? nonaktif,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (dibuatPada != null) 'dibuat_pada': dibuatPada,
      if (diubahPada != null) 'diubah_pada': diubahPada,
      if (nama != null) 'nama': nama,
      if (nonaktif != null) 'nonaktif': nonaktif,
      if (rowid != null) 'rowid': rowid,
    });
  }

  KategoriPengeluaranCompanion copyWith({
    Value<String>? id,
    Value<int>? dibuatPada,
    Value<int>? diubahPada,
    Value<String>? nama,
    Value<bool>? nonaktif,
    Value<int>? rowid,
  }) {
    return KategoriPengeluaranCompanion(
      id: id ?? this.id,
      dibuatPada: dibuatPada ?? this.dibuatPada,
      diubahPada: diubahPada ?? this.diubahPada,
      nama: nama ?? this.nama,
      nonaktif: nonaktif ?? this.nonaktif,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (dibuatPada.present) {
      map['dibuat_pada'] = Variable<int>(dibuatPada.value);
    }
    if (diubahPada.present) {
      map['diubah_pada'] = Variable<int>(diubahPada.value);
    }
    if (nama.present) {
      map['nama'] = Variable<String>(nama.value);
    }
    if (nonaktif.present) {
      map['nonaktif'] = Variable<bool>(nonaktif.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('KategoriPengeluaranCompanion(')
          ..write('id: $id, ')
          ..write('dibuatPada: $dibuatPada, ')
          ..write('diubahPada: $diubahPada, ')
          ..write('nama: $nama, ')
          ..write('nonaktif: $nonaktif, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PelangganTable extends Pelanggan
    with TableInfo<$PelangganTable, PelangganRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PelangganTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: uuidBaru,
  );
  static const VerificationMeta _dibuatPadaMeta = const VerificationMeta(
    'dibuatPada',
  );
  @override
  late final GeneratedColumn<int> dibuatPada = GeneratedColumn<int>(
    'dibuat_pada',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: sekarangMs,
  );
  static const VerificationMeta _diubahPadaMeta = const VerificationMeta(
    'diubahPada',
  );
  @override
  late final GeneratedColumn<int> diubahPada = GeneratedColumn<int>(
    'diubah_pada',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: sekarangMs,
  );
  static const VerificationMeta _namaMeta = const VerificationMeta('nama');
  @override
  late final GeneratedColumn<String> nama = GeneratedColumn<String>(
    'nama',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _noHpMeta = const VerificationMeta('noHp');
  @override
  late final GeneratedColumn<String> noHp = GeneratedColumn<String>(
    'no_hp',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _alamatMeta = const VerificationMeta('alamat');
  @override
  late final GeneratedColumn<String> alamat = GeneratedColumn<String>(
    'alamat',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _catatanMeta = const VerificationMeta(
    'catatan',
  );
  @override
  late final GeneratedColumn<String> catatan = GeneratedColumn<String>(
    'catatan',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nonaktifMeta = const VerificationMeta(
    'nonaktif',
  );
  @override
  late final GeneratedColumn<bool> nonaktif = GeneratedColumn<bool>(
    'nonaktif',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("nonaktif" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    dibuatPada,
    diubahPada,
    nama,
    noHp,
    alamat,
    catatan,
    nonaktif,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pelanggan';
  @override
  VerificationContext validateIntegrity(
    Insertable<PelangganRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('dibuat_pada')) {
      context.handle(
        _dibuatPadaMeta,
        dibuatPada.isAcceptableOrUnknown(data['dibuat_pada']!, _dibuatPadaMeta),
      );
    }
    if (data.containsKey('diubah_pada')) {
      context.handle(
        _diubahPadaMeta,
        diubahPada.isAcceptableOrUnknown(data['diubah_pada']!, _diubahPadaMeta),
      );
    }
    if (data.containsKey('nama')) {
      context.handle(
        _namaMeta,
        nama.isAcceptableOrUnknown(data['nama']!, _namaMeta),
      );
    } else if (isInserting) {
      context.missing(_namaMeta);
    }
    if (data.containsKey('no_hp')) {
      context.handle(
        _noHpMeta,
        noHp.isAcceptableOrUnknown(data['no_hp']!, _noHpMeta),
      );
    }
    if (data.containsKey('alamat')) {
      context.handle(
        _alamatMeta,
        alamat.isAcceptableOrUnknown(data['alamat']!, _alamatMeta),
      );
    }
    if (data.containsKey('catatan')) {
      context.handle(
        _catatanMeta,
        catatan.isAcceptableOrUnknown(data['catatan']!, _catatanMeta),
      );
    }
    if (data.containsKey('nonaktif')) {
      context.handle(
        _nonaktifMeta,
        nonaktif.isAcceptableOrUnknown(data['nonaktif']!, _nonaktifMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PelangganRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PelangganRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      dibuatPada: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}dibuat_pada'],
      )!,
      diubahPada: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}diubah_pada'],
      )!,
      nama: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nama'],
      )!,
      noHp: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}no_hp'],
      ),
      alamat: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}alamat'],
      ),
      catatan: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}catatan'],
      ),
      nonaktif: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}nonaktif'],
      )!,
    );
  }

  @override
  $PelangganTable createAlias(String alias) {
    return $PelangganTable(attachedDatabase, alias);
  }
}

class PelangganRow extends DataClass implements Insertable<PelangganRow> {
  final String id;
  final int dibuatPada;
  final int diubahPada;
  final String nama;
  final String? noHp;
  final String? alamat;
  final String? catatan;
  final bool nonaktif;
  const PelangganRow({
    required this.id,
    required this.dibuatPada,
    required this.diubahPada,
    required this.nama,
    this.noHp,
    this.alamat,
    this.catatan,
    required this.nonaktif,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['dibuat_pada'] = Variable<int>(dibuatPada);
    map['diubah_pada'] = Variable<int>(diubahPada);
    map['nama'] = Variable<String>(nama);
    if (!nullToAbsent || noHp != null) {
      map['no_hp'] = Variable<String>(noHp);
    }
    if (!nullToAbsent || alamat != null) {
      map['alamat'] = Variable<String>(alamat);
    }
    if (!nullToAbsent || catatan != null) {
      map['catatan'] = Variable<String>(catatan);
    }
    map['nonaktif'] = Variable<bool>(nonaktif);
    return map;
  }

  PelangganCompanion toCompanion(bool nullToAbsent) {
    return PelangganCompanion(
      id: Value(id),
      dibuatPada: Value(dibuatPada),
      diubahPada: Value(diubahPada),
      nama: Value(nama),
      noHp: noHp == null && nullToAbsent ? const Value.absent() : Value(noHp),
      alamat: alamat == null && nullToAbsent
          ? const Value.absent()
          : Value(alamat),
      catatan: catatan == null && nullToAbsent
          ? const Value.absent()
          : Value(catatan),
      nonaktif: Value(nonaktif),
    );
  }

  factory PelangganRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PelangganRow(
      id: serializer.fromJson<String>(json['id']),
      dibuatPada: serializer.fromJson<int>(json['dibuatPada']),
      diubahPada: serializer.fromJson<int>(json['diubahPada']),
      nama: serializer.fromJson<String>(json['nama']),
      noHp: serializer.fromJson<String?>(json['noHp']),
      alamat: serializer.fromJson<String?>(json['alamat']),
      catatan: serializer.fromJson<String?>(json['catatan']),
      nonaktif: serializer.fromJson<bool>(json['nonaktif']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'dibuatPada': serializer.toJson<int>(dibuatPada),
      'diubahPada': serializer.toJson<int>(diubahPada),
      'nama': serializer.toJson<String>(nama),
      'noHp': serializer.toJson<String?>(noHp),
      'alamat': serializer.toJson<String?>(alamat),
      'catatan': serializer.toJson<String?>(catatan),
      'nonaktif': serializer.toJson<bool>(nonaktif),
    };
  }

  PelangganRow copyWith({
    String? id,
    int? dibuatPada,
    int? diubahPada,
    String? nama,
    Value<String?> noHp = const Value.absent(),
    Value<String?> alamat = const Value.absent(),
    Value<String?> catatan = const Value.absent(),
    bool? nonaktif,
  }) => PelangganRow(
    id: id ?? this.id,
    dibuatPada: dibuatPada ?? this.dibuatPada,
    diubahPada: diubahPada ?? this.diubahPada,
    nama: nama ?? this.nama,
    noHp: noHp.present ? noHp.value : this.noHp,
    alamat: alamat.present ? alamat.value : this.alamat,
    catatan: catatan.present ? catatan.value : this.catatan,
    nonaktif: nonaktif ?? this.nonaktif,
  );
  PelangganRow copyWithCompanion(PelangganCompanion data) {
    return PelangganRow(
      id: data.id.present ? data.id.value : this.id,
      dibuatPada: data.dibuatPada.present
          ? data.dibuatPada.value
          : this.dibuatPada,
      diubahPada: data.diubahPada.present
          ? data.diubahPada.value
          : this.diubahPada,
      nama: data.nama.present ? data.nama.value : this.nama,
      noHp: data.noHp.present ? data.noHp.value : this.noHp,
      alamat: data.alamat.present ? data.alamat.value : this.alamat,
      catatan: data.catatan.present ? data.catatan.value : this.catatan,
      nonaktif: data.nonaktif.present ? data.nonaktif.value : this.nonaktif,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PelangganRow(')
          ..write('id: $id, ')
          ..write('dibuatPada: $dibuatPada, ')
          ..write('diubahPada: $diubahPada, ')
          ..write('nama: $nama, ')
          ..write('noHp: $noHp, ')
          ..write('alamat: $alamat, ')
          ..write('catatan: $catatan, ')
          ..write('nonaktif: $nonaktif')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    dibuatPada,
    diubahPada,
    nama,
    noHp,
    alamat,
    catatan,
    nonaktif,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PelangganRow &&
          other.id == this.id &&
          other.dibuatPada == this.dibuatPada &&
          other.diubahPada == this.diubahPada &&
          other.nama == this.nama &&
          other.noHp == this.noHp &&
          other.alamat == this.alamat &&
          other.catatan == this.catatan &&
          other.nonaktif == this.nonaktif);
}

class PelangganCompanion extends UpdateCompanion<PelangganRow> {
  final Value<String> id;
  final Value<int> dibuatPada;
  final Value<int> diubahPada;
  final Value<String> nama;
  final Value<String?> noHp;
  final Value<String?> alamat;
  final Value<String?> catatan;
  final Value<bool> nonaktif;
  final Value<int> rowid;
  const PelangganCompanion({
    this.id = const Value.absent(),
    this.dibuatPada = const Value.absent(),
    this.diubahPada = const Value.absent(),
    this.nama = const Value.absent(),
    this.noHp = const Value.absent(),
    this.alamat = const Value.absent(),
    this.catatan = const Value.absent(),
    this.nonaktif = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PelangganCompanion.insert({
    this.id = const Value.absent(),
    this.dibuatPada = const Value.absent(),
    this.diubahPada = const Value.absent(),
    required String nama,
    this.noHp = const Value.absent(),
    this.alamat = const Value.absent(),
    this.catatan = const Value.absent(),
    this.nonaktif = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : nama = Value(nama);
  static Insertable<PelangganRow> custom({
    Expression<String>? id,
    Expression<int>? dibuatPada,
    Expression<int>? diubahPada,
    Expression<String>? nama,
    Expression<String>? noHp,
    Expression<String>? alamat,
    Expression<String>? catatan,
    Expression<bool>? nonaktif,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (dibuatPada != null) 'dibuat_pada': dibuatPada,
      if (diubahPada != null) 'diubah_pada': diubahPada,
      if (nama != null) 'nama': nama,
      if (noHp != null) 'no_hp': noHp,
      if (alamat != null) 'alamat': alamat,
      if (catatan != null) 'catatan': catatan,
      if (nonaktif != null) 'nonaktif': nonaktif,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PelangganCompanion copyWith({
    Value<String>? id,
    Value<int>? dibuatPada,
    Value<int>? diubahPada,
    Value<String>? nama,
    Value<String?>? noHp,
    Value<String?>? alamat,
    Value<String?>? catatan,
    Value<bool>? nonaktif,
    Value<int>? rowid,
  }) {
    return PelangganCompanion(
      id: id ?? this.id,
      dibuatPada: dibuatPada ?? this.dibuatPada,
      diubahPada: diubahPada ?? this.diubahPada,
      nama: nama ?? this.nama,
      noHp: noHp ?? this.noHp,
      alamat: alamat ?? this.alamat,
      catatan: catatan ?? this.catatan,
      nonaktif: nonaktif ?? this.nonaktif,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (dibuatPada.present) {
      map['dibuat_pada'] = Variable<int>(dibuatPada.value);
    }
    if (diubahPada.present) {
      map['diubah_pada'] = Variable<int>(diubahPada.value);
    }
    if (nama.present) {
      map['nama'] = Variable<String>(nama.value);
    }
    if (noHp.present) {
      map['no_hp'] = Variable<String>(noHp.value);
    }
    if (alamat.present) {
      map['alamat'] = Variable<String>(alamat.value);
    }
    if (catatan.present) {
      map['catatan'] = Variable<String>(catatan.value);
    }
    if (nonaktif.present) {
      map['nonaktif'] = Variable<bool>(nonaktif.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PelangganCompanion(')
          ..write('id: $id, ')
          ..write('dibuatPada: $dibuatPada, ')
          ..write('diubahPada: $diubahPada, ')
          ..write('nama: $nama, ')
          ..write('noHp: $noHp, ')
          ..write('alamat: $alamat, ')
          ..write('catatan: $catatan, ')
          ..write('nonaktif: $nonaktif, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PesananTable extends Pesanan with TableInfo<$PesananTable, PesananRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PesananTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: uuidBaru,
  );
  static const VerificationMeta _dibuatPadaMeta = const VerificationMeta(
    'dibuatPada',
  );
  @override
  late final GeneratedColumn<int> dibuatPada = GeneratedColumn<int>(
    'dibuat_pada',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: sekarangMs,
  );
  static const VerificationMeta _diubahPadaMeta = const VerificationMeta(
    'diubahPada',
  );
  @override
  late final GeneratedColumn<int> diubahPada = GeneratedColumn<int>(
    'diubah_pada',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: sekarangMs,
  );
  static const VerificationMeta _noNotaMeta = const VerificationMeta('noNota');
  @override
  late final GeneratedColumn<String> noNota = GeneratedColumn<String>(
    'no_nota',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _pelangganIdMeta = const VerificationMeta(
    'pelangganId',
  );
  @override
  late final GeneratedColumn<String> pelangganId = GeneratedColumn<String>(
    'pelanggan_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES pelanggan (id)',
    ),
  );
  static const VerificationMeta _namaPelangganSnapshotMeta =
      const VerificationMeta('namaPelangganSnapshot');
  @override
  late final GeneratedColumn<String> namaPelangganSnapshot =
      GeneratedColumn<String>(
        'nama_pelanggan_snapshot',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _noHpSnapshotMeta = const VerificationMeta(
    'noHpSnapshot',
  );
  @override
  late final GeneratedColumn<String> noHpSnapshot = GeneratedColumn<String>(
    'no_hp_snapshot',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _kelasIdMeta = const VerificationMeta(
    'kelasId',
  );
  @override
  late final GeneratedColumn<String> kelasId = GeneratedColumn<String>(
    'kelas_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES kelas_kecepatan (id)',
    ),
  );
  static const VerificationMeta _kelasNamaSnapshotMeta = const VerificationMeta(
    'kelasNamaSnapshot',
  );
  @override
  late final GeneratedColumn<String> kelasNamaSnapshot =
      GeneratedColumn<String>(
        'kelas_nama_snapshot',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _prioritasSnapshotMeta = const VerificationMeta(
    'prioritasSnapshot',
  );
  @override
  late final GeneratedColumn<int> prioritasSnapshot = GeneratedColumn<int>(
    'prioritas_snapshot',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bolehMenyalipSnapshotMeta =
      const VerificationMeta('bolehMenyalipSnapshot');
  @override
  late final GeneratedColumn<bool> bolehMenyalipSnapshot =
      GeneratedColumn<bool>(
        'boleh_menyalip_snapshot',
        aliasedName,
        false,
        type: DriftSqlType.bool,
        requiredDuringInsert: true,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("boleh_menyalip_snapshot" IN (0, 1))',
        ),
      );
  static const VerificationMeta _janjiMinimumJamSnapshotMeta =
      const VerificationMeta('janjiMinimumJamSnapshot');
  @override
  late final GeneratedColumn<int> janjiMinimumJamSnapshot =
      GeneratedColumn<int>(
        'janji_minimum_jam_snapshot',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _pascaCuciMenitSnapshotMeta =
      const VerificationMeta('pascaCuciMenitSnapshot');
  @override
  late final GeneratedColumn<int> pascaCuciMenitSnapshot = GeneratedColumn<int>(
    'pasca_cuci_menit_snapshot',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _beratMesinGMeta = const VerificationMeta(
    'beratMesinG',
  );
  @override
  late final GeneratedColumn<int> beratMesinG = GeneratedColumn<int>(
    'berat_mesin_g',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _jumlahPotongMeta = const VerificationMeta(
    'jumlahPotong',
  );
  @override
  late final GeneratedColumn<int> jumlahPotong = GeneratedColumn<int>(
    'jumlah_potong',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _kondisiMeta = const VerificationMeta(
    'kondisi',
  );
  @override
  late final GeneratedColumn<String> kondisi = GeneratedColumn<String>(
    'kondisi',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _catatanKondisiMeta = const VerificationMeta(
    'catatanKondisi',
  );
  @override
  late final GeneratedColumn<String> catatanKondisi = GeneratedColumn<String>(
    'catatan_kondisi',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _subtotalRpMeta = const VerificationMeta(
    'subtotalRp',
  );
  @override
  late final GeneratedColumn<int> subtotalRp = GeneratedColumn<int>(
    'subtotal_rp',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _biayaKelasRpMeta = const VerificationMeta(
    'biayaKelasRp',
  );
  @override
  late final GeneratedColumn<int> biayaKelasRp = GeneratedColumn<int>(
    'biaya_kelas_rp',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _diskonRpMeta = const VerificationMeta(
    'diskonRp',
  );
  @override
  late final GeneratedColumn<int> diskonRp = GeneratedColumn<int>(
    'diskon_rp',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _diskonJenisMeta = const VerificationMeta(
    'diskonJenis',
  );
  @override
  late final GeneratedColumn<String> diskonJenis = GeneratedColumn<String>(
    'diskon_jenis',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _diskonNilaiMeta = const VerificationMeta(
    'diskonNilai',
  );
  @override
  late final GeneratedColumn<int> diskonNilai = GeneratedColumn<int>(
    'diskon_nilai',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _totalRpMeta = const VerificationMeta(
    'totalRp',
  );
  @override
  late final GeneratedColumn<int> totalRp = GeneratedColumn<int>(
    'total_rp',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _estimasiNotaPadaMeta = const VerificationMeta(
    'estimasiNotaPada',
  );
  @override
  late final GeneratedColumn<int> estimasiNotaPada = GeneratedColumn<int>(
    'estimasi_nota_pada',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _estimasiManualMeta = const VerificationMeta(
    'estimasiManual',
  );
  @override
  late final GeneratedColumn<bool> estimasiManual = GeneratedColumn<bool>(
    'estimasi_manual',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("estimasi_manual" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _estimasiTerkiniPadaMeta =
      const VerificationMeta('estimasiTerkiniPada');
  @override
  late final GeneratedColumn<int> estimasiTerkiniPada = GeneratedColumn<int>(
    'estimasi_terkini_pada',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _berisikoTerlambatMeta = const VerificationMeta(
    'berisikoTerlambat',
  );
  @override
  late final GeneratedColumn<bool> berisikoTerlambat = GeneratedColumn<bool>(
    'berisiko_terlambat',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("berisiko_terlambat" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _urutManualMeta = const VerificationMeta(
    'urutManual',
  );
  @override
  late final GeneratedColumn<int> urutManual = GeneratedColumn<int>(
    'urut_manual',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _kunciMesinIdMeta = const VerificationMeta(
    'kunciMesinId',
  );
  @override
  late final GeneratedColumn<String> kunciMesinId = GeneratedColumn<String>(
    'kunci_mesin_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES mesin (id)',
    ),
  );
  static const VerificationMeta _siapDiambilPadaMeta = const VerificationMeta(
    'siapDiambilPada',
  );
  @override
  late final GeneratedColumn<int> siapDiambilPada = GeneratedColumn<int>(
    'siap_diambil_pada',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _diambilPadaMeta = const VerificationMeta(
    'diambilPada',
  );
  @override
  late final GeneratedColumn<int> diambilPada = GeneratedColumn<int>(
    'diambil_pada',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _namaPengambilMeta = const VerificationMeta(
    'namaPengambil',
  );
  @override
  late final GeneratedColumn<String> namaPengambil = GeneratedColumn<String>(
    'nama_pengambil',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dibatalkanPadaMeta = const VerificationMeta(
    'dibatalkanPada',
  );
  @override
  late final GeneratedColumn<int> dibatalkanPada = GeneratedColumn<int>(
    'dibatalkan_pada',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _alasanBatalMeta = const VerificationMeta(
    'alasanBatal',
  );
  @override
  late final GeneratedColumn<String> alasanBatal = GeneratedColumn<String>(
    'alasan_batal',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    dibuatPada,
    diubahPada,
    noNota,
    pelangganId,
    namaPelangganSnapshot,
    noHpSnapshot,
    kelasId,
    kelasNamaSnapshot,
    prioritasSnapshot,
    bolehMenyalipSnapshot,
    janjiMinimumJamSnapshot,
    pascaCuciMenitSnapshot,
    status,
    beratMesinG,
    jumlahPotong,
    kondisi,
    catatanKondisi,
    subtotalRp,
    biayaKelasRp,
    diskonRp,
    diskonJenis,
    diskonNilai,
    totalRp,
    estimasiNotaPada,
    estimasiManual,
    estimasiTerkiniPada,
    berisikoTerlambat,
    urutManual,
    kunciMesinId,
    siapDiambilPada,
    diambilPada,
    namaPengambil,
    dibatalkanPada,
    alasanBatal,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pesanan';
  @override
  VerificationContext validateIntegrity(
    Insertable<PesananRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('dibuat_pada')) {
      context.handle(
        _dibuatPadaMeta,
        dibuatPada.isAcceptableOrUnknown(data['dibuat_pada']!, _dibuatPadaMeta),
      );
    }
    if (data.containsKey('diubah_pada')) {
      context.handle(
        _diubahPadaMeta,
        diubahPada.isAcceptableOrUnknown(data['diubah_pada']!, _diubahPadaMeta),
      );
    }
    if (data.containsKey('no_nota')) {
      context.handle(
        _noNotaMeta,
        noNota.isAcceptableOrUnknown(data['no_nota']!, _noNotaMeta),
      );
    } else if (isInserting) {
      context.missing(_noNotaMeta);
    }
    if (data.containsKey('pelanggan_id')) {
      context.handle(
        _pelangganIdMeta,
        pelangganId.isAcceptableOrUnknown(
          data['pelanggan_id']!,
          _pelangganIdMeta,
        ),
      );
    }
    if (data.containsKey('nama_pelanggan_snapshot')) {
      context.handle(
        _namaPelangganSnapshotMeta,
        namaPelangganSnapshot.isAcceptableOrUnknown(
          data['nama_pelanggan_snapshot']!,
          _namaPelangganSnapshotMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_namaPelangganSnapshotMeta);
    }
    if (data.containsKey('no_hp_snapshot')) {
      context.handle(
        _noHpSnapshotMeta,
        noHpSnapshot.isAcceptableOrUnknown(
          data['no_hp_snapshot']!,
          _noHpSnapshotMeta,
        ),
      );
    }
    if (data.containsKey('kelas_id')) {
      context.handle(
        _kelasIdMeta,
        kelasId.isAcceptableOrUnknown(data['kelas_id']!, _kelasIdMeta),
      );
    } else if (isInserting) {
      context.missing(_kelasIdMeta);
    }
    if (data.containsKey('kelas_nama_snapshot')) {
      context.handle(
        _kelasNamaSnapshotMeta,
        kelasNamaSnapshot.isAcceptableOrUnknown(
          data['kelas_nama_snapshot']!,
          _kelasNamaSnapshotMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_kelasNamaSnapshotMeta);
    }
    if (data.containsKey('prioritas_snapshot')) {
      context.handle(
        _prioritasSnapshotMeta,
        prioritasSnapshot.isAcceptableOrUnknown(
          data['prioritas_snapshot']!,
          _prioritasSnapshotMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_prioritasSnapshotMeta);
    }
    if (data.containsKey('boleh_menyalip_snapshot')) {
      context.handle(
        _bolehMenyalipSnapshotMeta,
        bolehMenyalipSnapshot.isAcceptableOrUnknown(
          data['boleh_menyalip_snapshot']!,
          _bolehMenyalipSnapshotMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_bolehMenyalipSnapshotMeta);
    }
    if (data.containsKey('janji_minimum_jam_snapshot')) {
      context.handle(
        _janjiMinimumJamSnapshotMeta,
        janjiMinimumJamSnapshot.isAcceptableOrUnknown(
          data['janji_minimum_jam_snapshot']!,
          _janjiMinimumJamSnapshotMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_janjiMinimumJamSnapshotMeta);
    }
    if (data.containsKey('pasca_cuci_menit_snapshot')) {
      context.handle(
        _pascaCuciMenitSnapshotMeta,
        pascaCuciMenitSnapshot.isAcceptableOrUnknown(
          data['pasca_cuci_menit_snapshot']!,
          _pascaCuciMenitSnapshotMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_pascaCuciMenitSnapshotMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('berat_mesin_g')) {
      context.handle(
        _beratMesinGMeta,
        beratMesinG.isAcceptableOrUnknown(
          data['berat_mesin_g']!,
          _beratMesinGMeta,
        ),
      );
    }
    if (data.containsKey('jumlah_potong')) {
      context.handle(
        _jumlahPotongMeta,
        jumlahPotong.isAcceptableOrUnknown(
          data['jumlah_potong']!,
          _jumlahPotongMeta,
        ),
      );
    }
    if (data.containsKey('kondisi')) {
      context.handle(
        _kondisiMeta,
        kondisi.isAcceptableOrUnknown(data['kondisi']!, _kondisiMeta),
      );
    }
    if (data.containsKey('catatan_kondisi')) {
      context.handle(
        _catatanKondisiMeta,
        catatanKondisi.isAcceptableOrUnknown(
          data['catatan_kondisi']!,
          _catatanKondisiMeta,
        ),
      );
    }
    if (data.containsKey('subtotal_rp')) {
      context.handle(
        _subtotalRpMeta,
        subtotalRp.isAcceptableOrUnknown(data['subtotal_rp']!, _subtotalRpMeta),
      );
    } else if (isInserting) {
      context.missing(_subtotalRpMeta);
    }
    if (data.containsKey('biaya_kelas_rp')) {
      context.handle(
        _biayaKelasRpMeta,
        biayaKelasRp.isAcceptableOrUnknown(
          data['biaya_kelas_rp']!,
          _biayaKelasRpMeta,
        ),
      );
    }
    if (data.containsKey('diskon_rp')) {
      context.handle(
        _diskonRpMeta,
        diskonRp.isAcceptableOrUnknown(data['diskon_rp']!, _diskonRpMeta),
      );
    }
    if (data.containsKey('diskon_jenis')) {
      context.handle(
        _diskonJenisMeta,
        diskonJenis.isAcceptableOrUnknown(
          data['diskon_jenis']!,
          _diskonJenisMeta,
        ),
      );
    }
    if (data.containsKey('diskon_nilai')) {
      context.handle(
        _diskonNilaiMeta,
        diskonNilai.isAcceptableOrUnknown(
          data['diskon_nilai']!,
          _diskonNilaiMeta,
        ),
      );
    }
    if (data.containsKey('total_rp')) {
      context.handle(
        _totalRpMeta,
        totalRp.isAcceptableOrUnknown(data['total_rp']!, _totalRpMeta),
      );
    } else if (isInserting) {
      context.missing(_totalRpMeta);
    }
    if (data.containsKey('estimasi_nota_pada')) {
      context.handle(
        _estimasiNotaPadaMeta,
        estimasiNotaPada.isAcceptableOrUnknown(
          data['estimasi_nota_pada']!,
          _estimasiNotaPadaMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_estimasiNotaPadaMeta);
    }
    if (data.containsKey('estimasi_manual')) {
      context.handle(
        _estimasiManualMeta,
        estimasiManual.isAcceptableOrUnknown(
          data['estimasi_manual']!,
          _estimasiManualMeta,
        ),
      );
    }
    if (data.containsKey('estimasi_terkini_pada')) {
      context.handle(
        _estimasiTerkiniPadaMeta,
        estimasiTerkiniPada.isAcceptableOrUnknown(
          data['estimasi_terkini_pada']!,
          _estimasiTerkiniPadaMeta,
        ),
      );
    }
    if (data.containsKey('berisiko_terlambat')) {
      context.handle(
        _berisikoTerlambatMeta,
        berisikoTerlambat.isAcceptableOrUnknown(
          data['berisiko_terlambat']!,
          _berisikoTerlambatMeta,
        ),
      );
    }
    if (data.containsKey('urut_manual')) {
      context.handle(
        _urutManualMeta,
        urutManual.isAcceptableOrUnknown(data['urut_manual']!, _urutManualMeta),
      );
    }
    if (data.containsKey('kunci_mesin_id')) {
      context.handle(
        _kunciMesinIdMeta,
        kunciMesinId.isAcceptableOrUnknown(
          data['kunci_mesin_id']!,
          _kunciMesinIdMeta,
        ),
      );
    }
    if (data.containsKey('siap_diambil_pada')) {
      context.handle(
        _siapDiambilPadaMeta,
        siapDiambilPada.isAcceptableOrUnknown(
          data['siap_diambil_pada']!,
          _siapDiambilPadaMeta,
        ),
      );
    }
    if (data.containsKey('diambil_pada')) {
      context.handle(
        _diambilPadaMeta,
        diambilPada.isAcceptableOrUnknown(
          data['diambil_pada']!,
          _diambilPadaMeta,
        ),
      );
    }
    if (data.containsKey('nama_pengambil')) {
      context.handle(
        _namaPengambilMeta,
        namaPengambil.isAcceptableOrUnknown(
          data['nama_pengambil']!,
          _namaPengambilMeta,
        ),
      );
    }
    if (data.containsKey('dibatalkan_pada')) {
      context.handle(
        _dibatalkanPadaMeta,
        dibatalkanPada.isAcceptableOrUnknown(
          data['dibatalkan_pada']!,
          _dibatalkanPadaMeta,
        ),
      );
    }
    if (data.containsKey('alasan_batal')) {
      context.handle(
        _alasanBatalMeta,
        alasanBatal.isAcceptableOrUnknown(
          data['alasan_batal']!,
          _alasanBatalMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PesananRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PesananRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      dibuatPada: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}dibuat_pada'],
      )!,
      diubahPada: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}diubah_pada'],
      )!,
      noNota: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}no_nota'],
      )!,
      pelangganId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pelanggan_id'],
      ),
      namaPelangganSnapshot: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nama_pelanggan_snapshot'],
      )!,
      noHpSnapshot: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}no_hp_snapshot'],
      ),
      kelasId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kelas_id'],
      )!,
      kelasNamaSnapshot: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kelas_nama_snapshot'],
      )!,
      prioritasSnapshot: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}prioritas_snapshot'],
      )!,
      bolehMenyalipSnapshot: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}boleh_menyalip_snapshot'],
      )!,
      janjiMinimumJamSnapshot: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}janji_minimum_jam_snapshot'],
      )!,
      pascaCuciMenitSnapshot: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pasca_cuci_menit_snapshot'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      beratMesinG: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}berat_mesin_g'],
      )!,
      jumlahPotong: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}jumlah_potong'],
      ),
      kondisi: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kondisi'],
      ),
      catatanKondisi: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}catatan_kondisi'],
      ),
      subtotalRp: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}subtotal_rp'],
      )!,
      biayaKelasRp: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}biaya_kelas_rp'],
      )!,
      diskonRp: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}diskon_rp'],
      )!,
      diskonJenis: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}diskon_jenis'],
      ),
      diskonNilai: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}diskon_nilai'],
      ),
      totalRp: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total_rp'],
      )!,
      estimasiNotaPada: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}estimasi_nota_pada'],
      )!,
      estimasiManual: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}estimasi_manual'],
      )!,
      estimasiTerkiniPada: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}estimasi_terkini_pada'],
      ),
      berisikoTerlambat: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}berisiko_terlambat'],
      )!,
      urutManual: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}urut_manual'],
      ),
      kunciMesinId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kunci_mesin_id'],
      ),
      siapDiambilPada: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}siap_diambil_pada'],
      ),
      diambilPada: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}diambil_pada'],
      ),
      namaPengambil: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nama_pengambil'],
      ),
      dibatalkanPada: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}dibatalkan_pada'],
      ),
      alasanBatal: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}alasan_batal'],
      ),
    );
  }

  @override
  $PesananTable createAlias(String alias) {
    return $PesananTable(attachedDatabase, alias);
  }
}

class PesananRow extends DataClass implements Insertable<PesananRow> {
  final String id;
  final int dibuatPada;
  final int diubahPada;
  final String noNota;
  final String? pelangganId;
  final String namaPelangganSnapshot;
  final String? noHpSnapshot;
  final String kelasId;
  final String kelasNamaSnapshot;
  final int prioritasSnapshot;
  final bool bolehMenyalipSnapshot;
  final int janjiMinimumJamSnapshot;
  final int pascaCuciMenitSnapshot;

  /// `diterima` / `antri` / `dicuci` / `diproses` / `siap_diambil` /
  /// `selesai` / `dibatalkan`.
  final String status;
  final int beratMesinG;
  final int? jumlahPotong;

  /// JSON daftar pilihan cepat kondisi cucian.
  final String? kondisi;
  final String? catatanKondisi;
  final int subtotalRp;
  final int biayaKelasRp;
  final int diskonRp;

  /// Skema v2: isian diskon owner (`nominal` / `persen`) agar bisa diubah.
  final String? diskonJenis;
  final int? diskonNilai;
  final int totalRp;
  final int estimasiNotaPada;
  final bool estimasiManual;
  final int? estimasiTerkiniPada;
  final bool berisikoTerlambat;
  final int? urutManual;
  final String? kunciMesinId;
  final int? siapDiambilPada;
  final int? diambilPada;
  final String? namaPengambil;
  final int? dibatalkanPada;
  final String? alasanBatal;
  const PesananRow({
    required this.id,
    required this.dibuatPada,
    required this.diubahPada,
    required this.noNota,
    this.pelangganId,
    required this.namaPelangganSnapshot,
    this.noHpSnapshot,
    required this.kelasId,
    required this.kelasNamaSnapshot,
    required this.prioritasSnapshot,
    required this.bolehMenyalipSnapshot,
    required this.janjiMinimumJamSnapshot,
    required this.pascaCuciMenitSnapshot,
    required this.status,
    required this.beratMesinG,
    this.jumlahPotong,
    this.kondisi,
    this.catatanKondisi,
    required this.subtotalRp,
    required this.biayaKelasRp,
    required this.diskonRp,
    this.diskonJenis,
    this.diskonNilai,
    required this.totalRp,
    required this.estimasiNotaPada,
    required this.estimasiManual,
    this.estimasiTerkiniPada,
    required this.berisikoTerlambat,
    this.urutManual,
    this.kunciMesinId,
    this.siapDiambilPada,
    this.diambilPada,
    this.namaPengambil,
    this.dibatalkanPada,
    this.alasanBatal,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['dibuat_pada'] = Variable<int>(dibuatPada);
    map['diubah_pada'] = Variable<int>(diubahPada);
    map['no_nota'] = Variable<String>(noNota);
    if (!nullToAbsent || pelangganId != null) {
      map['pelanggan_id'] = Variable<String>(pelangganId);
    }
    map['nama_pelanggan_snapshot'] = Variable<String>(namaPelangganSnapshot);
    if (!nullToAbsent || noHpSnapshot != null) {
      map['no_hp_snapshot'] = Variable<String>(noHpSnapshot);
    }
    map['kelas_id'] = Variable<String>(kelasId);
    map['kelas_nama_snapshot'] = Variable<String>(kelasNamaSnapshot);
    map['prioritas_snapshot'] = Variable<int>(prioritasSnapshot);
    map['boleh_menyalip_snapshot'] = Variable<bool>(bolehMenyalipSnapshot);
    map['janji_minimum_jam_snapshot'] = Variable<int>(janjiMinimumJamSnapshot);
    map['pasca_cuci_menit_snapshot'] = Variable<int>(pascaCuciMenitSnapshot);
    map['status'] = Variable<String>(status);
    map['berat_mesin_g'] = Variable<int>(beratMesinG);
    if (!nullToAbsent || jumlahPotong != null) {
      map['jumlah_potong'] = Variable<int>(jumlahPotong);
    }
    if (!nullToAbsent || kondisi != null) {
      map['kondisi'] = Variable<String>(kondisi);
    }
    if (!nullToAbsent || catatanKondisi != null) {
      map['catatan_kondisi'] = Variable<String>(catatanKondisi);
    }
    map['subtotal_rp'] = Variable<int>(subtotalRp);
    map['biaya_kelas_rp'] = Variable<int>(biayaKelasRp);
    map['diskon_rp'] = Variable<int>(diskonRp);
    if (!nullToAbsent || diskonJenis != null) {
      map['diskon_jenis'] = Variable<String>(diskonJenis);
    }
    if (!nullToAbsent || diskonNilai != null) {
      map['diskon_nilai'] = Variable<int>(diskonNilai);
    }
    map['total_rp'] = Variable<int>(totalRp);
    map['estimasi_nota_pada'] = Variable<int>(estimasiNotaPada);
    map['estimasi_manual'] = Variable<bool>(estimasiManual);
    if (!nullToAbsent || estimasiTerkiniPada != null) {
      map['estimasi_terkini_pada'] = Variable<int>(estimasiTerkiniPada);
    }
    map['berisiko_terlambat'] = Variable<bool>(berisikoTerlambat);
    if (!nullToAbsent || urutManual != null) {
      map['urut_manual'] = Variable<int>(urutManual);
    }
    if (!nullToAbsent || kunciMesinId != null) {
      map['kunci_mesin_id'] = Variable<String>(kunciMesinId);
    }
    if (!nullToAbsent || siapDiambilPada != null) {
      map['siap_diambil_pada'] = Variable<int>(siapDiambilPada);
    }
    if (!nullToAbsent || diambilPada != null) {
      map['diambil_pada'] = Variable<int>(diambilPada);
    }
    if (!nullToAbsent || namaPengambil != null) {
      map['nama_pengambil'] = Variable<String>(namaPengambil);
    }
    if (!nullToAbsent || dibatalkanPada != null) {
      map['dibatalkan_pada'] = Variable<int>(dibatalkanPada);
    }
    if (!nullToAbsent || alasanBatal != null) {
      map['alasan_batal'] = Variable<String>(alasanBatal);
    }
    return map;
  }

  PesananCompanion toCompanion(bool nullToAbsent) {
    return PesananCompanion(
      id: Value(id),
      dibuatPada: Value(dibuatPada),
      diubahPada: Value(diubahPada),
      noNota: Value(noNota),
      pelangganId: pelangganId == null && nullToAbsent
          ? const Value.absent()
          : Value(pelangganId),
      namaPelangganSnapshot: Value(namaPelangganSnapshot),
      noHpSnapshot: noHpSnapshot == null && nullToAbsent
          ? const Value.absent()
          : Value(noHpSnapshot),
      kelasId: Value(kelasId),
      kelasNamaSnapshot: Value(kelasNamaSnapshot),
      prioritasSnapshot: Value(prioritasSnapshot),
      bolehMenyalipSnapshot: Value(bolehMenyalipSnapshot),
      janjiMinimumJamSnapshot: Value(janjiMinimumJamSnapshot),
      pascaCuciMenitSnapshot: Value(pascaCuciMenitSnapshot),
      status: Value(status),
      beratMesinG: Value(beratMesinG),
      jumlahPotong: jumlahPotong == null && nullToAbsent
          ? const Value.absent()
          : Value(jumlahPotong),
      kondisi: kondisi == null && nullToAbsent
          ? const Value.absent()
          : Value(kondisi),
      catatanKondisi: catatanKondisi == null && nullToAbsent
          ? const Value.absent()
          : Value(catatanKondisi),
      subtotalRp: Value(subtotalRp),
      biayaKelasRp: Value(biayaKelasRp),
      diskonRp: Value(diskonRp),
      diskonJenis: diskonJenis == null && nullToAbsent
          ? const Value.absent()
          : Value(diskonJenis),
      diskonNilai: diskonNilai == null && nullToAbsent
          ? const Value.absent()
          : Value(diskonNilai),
      totalRp: Value(totalRp),
      estimasiNotaPada: Value(estimasiNotaPada),
      estimasiManual: Value(estimasiManual),
      estimasiTerkiniPada: estimasiTerkiniPada == null && nullToAbsent
          ? const Value.absent()
          : Value(estimasiTerkiniPada),
      berisikoTerlambat: Value(berisikoTerlambat),
      urutManual: urutManual == null && nullToAbsent
          ? const Value.absent()
          : Value(urutManual),
      kunciMesinId: kunciMesinId == null && nullToAbsent
          ? const Value.absent()
          : Value(kunciMesinId),
      siapDiambilPada: siapDiambilPada == null && nullToAbsent
          ? const Value.absent()
          : Value(siapDiambilPada),
      diambilPada: diambilPada == null && nullToAbsent
          ? const Value.absent()
          : Value(diambilPada),
      namaPengambil: namaPengambil == null && nullToAbsent
          ? const Value.absent()
          : Value(namaPengambil),
      dibatalkanPada: dibatalkanPada == null && nullToAbsent
          ? const Value.absent()
          : Value(dibatalkanPada),
      alasanBatal: alasanBatal == null && nullToAbsent
          ? const Value.absent()
          : Value(alasanBatal),
    );
  }

  factory PesananRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PesananRow(
      id: serializer.fromJson<String>(json['id']),
      dibuatPada: serializer.fromJson<int>(json['dibuatPada']),
      diubahPada: serializer.fromJson<int>(json['diubahPada']),
      noNota: serializer.fromJson<String>(json['noNota']),
      pelangganId: serializer.fromJson<String?>(json['pelangganId']),
      namaPelangganSnapshot: serializer.fromJson<String>(
        json['namaPelangganSnapshot'],
      ),
      noHpSnapshot: serializer.fromJson<String?>(json['noHpSnapshot']),
      kelasId: serializer.fromJson<String>(json['kelasId']),
      kelasNamaSnapshot: serializer.fromJson<String>(json['kelasNamaSnapshot']),
      prioritasSnapshot: serializer.fromJson<int>(json['prioritasSnapshot']),
      bolehMenyalipSnapshot: serializer.fromJson<bool>(
        json['bolehMenyalipSnapshot'],
      ),
      janjiMinimumJamSnapshot: serializer.fromJson<int>(
        json['janjiMinimumJamSnapshot'],
      ),
      pascaCuciMenitSnapshot: serializer.fromJson<int>(
        json['pascaCuciMenitSnapshot'],
      ),
      status: serializer.fromJson<String>(json['status']),
      beratMesinG: serializer.fromJson<int>(json['beratMesinG']),
      jumlahPotong: serializer.fromJson<int?>(json['jumlahPotong']),
      kondisi: serializer.fromJson<String?>(json['kondisi']),
      catatanKondisi: serializer.fromJson<String?>(json['catatanKondisi']),
      subtotalRp: serializer.fromJson<int>(json['subtotalRp']),
      biayaKelasRp: serializer.fromJson<int>(json['biayaKelasRp']),
      diskonRp: serializer.fromJson<int>(json['diskonRp']),
      diskonJenis: serializer.fromJson<String?>(json['diskonJenis']),
      diskonNilai: serializer.fromJson<int?>(json['diskonNilai']),
      totalRp: serializer.fromJson<int>(json['totalRp']),
      estimasiNotaPada: serializer.fromJson<int>(json['estimasiNotaPada']),
      estimasiManual: serializer.fromJson<bool>(json['estimasiManual']),
      estimasiTerkiniPada: serializer.fromJson<int?>(
        json['estimasiTerkiniPada'],
      ),
      berisikoTerlambat: serializer.fromJson<bool>(json['berisikoTerlambat']),
      urutManual: serializer.fromJson<int?>(json['urutManual']),
      kunciMesinId: serializer.fromJson<String?>(json['kunciMesinId']),
      siapDiambilPada: serializer.fromJson<int?>(json['siapDiambilPada']),
      diambilPada: serializer.fromJson<int?>(json['diambilPada']),
      namaPengambil: serializer.fromJson<String?>(json['namaPengambil']),
      dibatalkanPada: serializer.fromJson<int?>(json['dibatalkanPada']),
      alasanBatal: serializer.fromJson<String?>(json['alasanBatal']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'dibuatPada': serializer.toJson<int>(dibuatPada),
      'diubahPada': serializer.toJson<int>(diubahPada),
      'noNota': serializer.toJson<String>(noNota),
      'pelangganId': serializer.toJson<String?>(pelangganId),
      'namaPelangganSnapshot': serializer.toJson<String>(namaPelangganSnapshot),
      'noHpSnapshot': serializer.toJson<String?>(noHpSnapshot),
      'kelasId': serializer.toJson<String>(kelasId),
      'kelasNamaSnapshot': serializer.toJson<String>(kelasNamaSnapshot),
      'prioritasSnapshot': serializer.toJson<int>(prioritasSnapshot),
      'bolehMenyalipSnapshot': serializer.toJson<bool>(bolehMenyalipSnapshot),
      'janjiMinimumJamSnapshot': serializer.toJson<int>(
        janjiMinimumJamSnapshot,
      ),
      'pascaCuciMenitSnapshot': serializer.toJson<int>(pascaCuciMenitSnapshot),
      'status': serializer.toJson<String>(status),
      'beratMesinG': serializer.toJson<int>(beratMesinG),
      'jumlahPotong': serializer.toJson<int?>(jumlahPotong),
      'kondisi': serializer.toJson<String?>(kondisi),
      'catatanKondisi': serializer.toJson<String?>(catatanKondisi),
      'subtotalRp': serializer.toJson<int>(subtotalRp),
      'biayaKelasRp': serializer.toJson<int>(biayaKelasRp),
      'diskonRp': serializer.toJson<int>(diskonRp),
      'diskonJenis': serializer.toJson<String?>(diskonJenis),
      'diskonNilai': serializer.toJson<int?>(diskonNilai),
      'totalRp': serializer.toJson<int>(totalRp),
      'estimasiNotaPada': serializer.toJson<int>(estimasiNotaPada),
      'estimasiManual': serializer.toJson<bool>(estimasiManual),
      'estimasiTerkiniPada': serializer.toJson<int?>(estimasiTerkiniPada),
      'berisikoTerlambat': serializer.toJson<bool>(berisikoTerlambat),
      'urutManual': serializer.toJson<int?>(urutManual),
      'kunciMesinId': serializer.toJson<String?>(kunciMesinId),
      'siapDiambilPada': serializer.toJson<int?>(siapDiambilPada),
      'diambilPada': serializer.toJson<int?>(diambilPada),
      'namaPengambil': serializer.toJson<String?>(namaPengambil),
      'dibatalkanPada': serializer.toJson<int?>(dibatalkanPada),
      'alasanBatal': serializer.toJson<String?>(alasanBatal),
    };
  }

  PesananRow copyWith({
    String? id,
    int? dibuatPada,
    int? diubahPada,
    String? noNota,
    Value<String?> pelangganId = const Value.absent(),
    String? namaPelangganSnapshot,
    Value<String?> noHpSnapshot = const Value.absent(),
    String? kelasId,
    String? kelasNamaSnapshot,
    int? prioritasSnapshot,
    bool? bolehMenyalipSnapshot,
    int? janjiMinimumJamSnapshot,
    int? pascaCuciMenitSnapshot,
    String? status,
    int? beratMesinG,
    Value<int?> jumlahPotong = const Value.absent(),
    Value<String?> kondisi = const Value.absent(),
    Value<String?> catatanKondisi = const Value.absent(),
    int? subtotalRp,
    int? biayaKelasRp,
    int? diskonRp,
    Value<String?> diskonJenis = const Value.absent(),
    Value<int?> diskonNilai = const Value.absent(),
    int? totalRp,
    int? estimasiNotaPada,
    bool? estimasiManual,
    Value<int?> estimasiTerkiniPada = const Value.absent(),
    bool? berisikoTerlambat,
    Value<int?> urutManual = const Value.absent(),
    Value<String?> kunciMesinId = const Value.absent(),
    Value<int?> siapDiambilPada = const Value.absent(),
    Value<int?> diambilPada = const Value.absent(),
    Value<String?> namaPengambil = const Value.absent(),
    Value<int?> dibatalkanPada = const Value.absent(),
    Value<String?> alasanBatal = const Value.absent(),
  }) => PesananRow(
    id: id ?? this.id,
    dibuatPada: dibuatPada ?? this.dibuatPada,
    diubahPada: diubahPada ?? this.diubahPada,
    noNota: noNota ?? this.noNota,
    pelangganId: pelangganId.present ? pelangganId.value : this.pelangganId,
    namaPelangganSnapshot: namaPelangganSnapshot ?? this.namaPelangganSnapshot,
    noHpSnapshot: noHpSnapshot.present ? noHpSnapshot.value : this.noHpSnapshot,
    kelasId: kelasId ?? this.kelasId,
    kelasNamaSnapshot: kelasNamaSnapshot ?? this.kelasNamaSnapshot,
    prioritasSnapshot: prioritasSnapshot ?? this.prioritasSnapshot,
    bolehMenyalipSnapshot: bolehMenyalipSnapshot ?? this.bolehMenyalipSnapshot,
    janjiMinimumJamSnapshot:
        janjiMinimumJamSnapshot ?? this.janjiMinimumJamSnapshot,
    pascaCuciMenitSnapshot:
        pascaCuciMenitSnapshot ?? this.pascaCuciMenitSnapshot,
    status: status ?? this.status,
    beratMesinG: beratMesinG ?? this.beratMesinG,
    jumlahPotong: jumlahPotong.present ? jumlahPotong.value : this.jumlahPotong,
    kondisi: kondisi.present ? kondisi.value : this.kondisi,
    catatanKondisi: catatanKondisi.present
        ? catatanKondisi.value
        : this.catatanKondisi,
    subtotalRp: subtotalRp ?? this.subtotalRp,
    biayaKelasRp: biayaKelasRp ?? this.biayaKelasRp,
    diskonRp: diskonRp ?? this.diskonRp,
    diskonJenis: diskonJenis.present ? diskonJenis.value : this.diskonJenis,
    diskonNilai: diskonNilai.present ? diskonNilai.value : this.diskonNilai,
    totalRp: totalRp ?? this.totalRp,
    estimasiNotaPada: estimasiNotaPada ?? this.estimasiNotaPada,
    estimasiManual: estimasiManual ?? this.estimasiManual,
    estimasiTerkiniPada: estimasiTerkiniPada.present
        ? estimasiTerkiniPada.value
        : this.estimasiTerkiniPada,
    berisikoTerlambat: berisikoTerlambat ?? this.berisikoTerlambat,
    urutManual: urutManual.present ? urutManual.value : this.urutManual,
    kunciMesinId: kunciMesinId.present ? kunciMesinId.value : this.kunciMesinId,
    siapDiambilPada: siapDiambilPada.present
        ? siapDiambilPada.value
        : this.siapDiambilPada,
    diambilPada: diambilPada.present ? diambilPada.value : this.diambilPada,
    namaPengambil: namaPengambil.present
        ? namaPengambil.value
        : this.namaPengambil,
    dibatalkanPada: dibatalkanPada.present
        ? dibatalkanPada.value
        : this.dibatalkanPada,
    alasanBatal: alasanBatal.present ? alasanBatal.value : this.alasanBatal,
  );
  PesananRow copyWithCompanion(PesananCompanion data) {
    return PesananRow(
      id: data.id.present ? data.id.value : this.id,
      dibuatPada: data.dibuatPada.present
          ? data.dibuatPada.value
          : this.dibuatPada,
      diubahPada: data.diubahPada.present
          ? data.diubahPada.value
          : this.diubahPada,
      noNota: data.noNota.present ? data.noNota.value : this.noNota,
      pelangganId: data.pelangganId.present
          ? data.pelangganId.value
          : this.pelangganId,
      namaPelangganSnapshot: data.namaPelangganSnapshot.present
          ? data.namaPelangganSnapshot.value
          : this.namaPelangganSnapshot,
      noHpSnapshot: data.noHpSnapshot.present
          ? data.noHpSnapshot.value
          : this.noHpSnapshot,
      kelasId: data.kelasId.present ? data.kelasId.value : this.kelasId,
      kelasNamaSnapshot: data.kelasNamaSnapshot.present
          ? data.kelasNamaSnapshot.value
          : this.kelasNamaSnapshot,
      prioritasSnapshot: data.prioritasSnapshot.present
          ? data.prioritasSnapshot.value
          : this.prioritasSnapshot,
      bolehMenyalipSnapshot: data.bolehMenyalipSnapshot.present
          ? data.bolehMenyalipSnapshot.value
          : this.bolehMenyalipSnapshot,
      janjiMinimumJamSnapshot: data.janjiMinimumJamSnapshot.present
          ? data.janjiMinimumJamSnapshot.value
          : this.janjiMinimumJamSnapshot,
      pascaCuciMenitSnapshot: data.pascaCuciMenitSnapshot.present
          ? data.pascaCuciMenitSnapshot.value
          : this.pascaCuciMenitSnapshot,
      status: data.status.present ? data.status.value : this.status,
      beratMesinG: data.beratMesinG.present
          ? data.beratMesinG.value
          : this.beratMesinG,
      jumlahPotong: data.jumlahPotong.present
          ? data.jumlahPotong.value
          : this.jumlahPotong,
      kondisi: data.kondisi.present ? data.kondisi.value : this.kondisi,
      catatanKondisi: data.catatanKondisi.present
          ? data.catatanKondisi.value
          : this.catatanKondisi,
      subtotalRp: data.subtotalRp.present
          ? data.subtotalRp.value
          : this.subtotalRp,
      biayaKelasRp: data.biayaKelasRp.present
          ? data.biayaKelasRp.value
          : this.biayaKelasRp,
      diskonRp: data.diskonRp.present ? data.diskonRp.value : this.diskonRp,
      diskonJenis: data.diskonJenis.present
          ? data.diskonJenis.value
          : this.diskonJenis,
      diskonNilai: data.diskonNilai.present
          ? data.diskonNilai.value
          : this.diskonNilai,
      totalRp: data.totalRp.present ? data.totalRp.value : this.totalRp,
      estimasiNotaPada: data.estimasiNotaPada.present
          ? data.estimasiNotaPada.value
          : this.estimasiNotaPada,
      estimasiManual: data.estimasiManual.present
          ? data.estimasiManual.value
          : this.estimasiManual,
      estimasiTerkiniPada: data.estimasiTerkiniPada.present
          ? data.estimasiTerkiniPada.value
          : this.estimasiTerkiniPada,
      berisikoTerlambat: data.berisikoTerlambat.present
          ? data.berisikoTerlambat.value
          : this.berisikoTerlambat,
      urutManual: data.urutManual.present
          ? data.urutManual.value
          : this.urutManual,
      kunciMesinId: data.kunciMesinId.present
          ? data.kunciMesinId.value
          : this.kunciMesinId,
      siapDiambilPada: data.siapDiambilPada.present
          ? data.siapDiambilPada.value
          : this.siapDiambilPada,
      diambilPada: data.diambilPada.present
          ? data.diambilPada.value
          : this.diambilPada,
      namaPengambil: data.namaPengambil.present
          ? data.namaPengambil.value
          : this.namaPengambil,
      dibatalkanPada: data.dibatalkanPada.present
          ? data.dibatalkanPada.value
          : this.dibatalkanPada,
      alasanBatal: data.alasanBatal.present
          ? data.alasanBatal.value
          : this.alasanBatal,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PesananRow(')
          ..write('id: $id, ')
          ..write('dibuatPada: $dibuatPada, ')
          ..write('diubahPada: $diubahPada, ')
          ..write('noNota: $noNota, ')
          ..write('pelangganId: $pelangganId, ')
          ..write('namaPelangganSnapshot: $namaPelangganSnapshot, ')
          ..write('noHpSnapshot: $noHpSnapshot, ')
          ..write('kelasId: $kelasId, ')
          ..write('kelasNamaSnapshot: $kelasNamaSnapshot, ')
          ..write('prioritasSnapshot: $prioritasSnapshot, ')
          ..write('bolehMenyalipSnapshot: $bolehMenyalipSnapshot, ')
          ..write('janjiMinimumJamSnapshot: $janjiMinimumJamSnapshot, ')
          ..write('pascaCuciMenitSnapshot: $pascaCuciMenitSnapshot, ')
          ..write('status: $status, ')
          ..write('beratMesinG: $beratMesinG, ')
          ..write('jumlahPotong: $jumlahPotong, ')
          ..write('kondisi: $kondisi, ')
          ..write('catatanKondisi: $catatanKondisi, ')
          ..write('subtotalRp: $subtotalRp, ')
          ..write('biayaKelasRp: $biayaKelasRp, ')
          ..write('diskonRp: $diskonRp, ')
          ..write('diskonJenis: $diskonJenis, ')
          ..write('diskonNilai: $diskonNilai, ')
          ..write('totalRp: $totalRp, ')
          ..write('estimasiNotaPada: $estimasiNotaPada, ')
          ..write('estimasiManual: $estimasiManual, ')
          ..write('estimasiTerkiniPada: $estimasiTerkiniPada, ')
          ..write('berisikoTerlambat: $berisikoTerlambat, ')
          ..write('urutManual: $urutManual, ')
          ..write('kunciMesinId: $kunciMesinId, ')
          ..write('siapDiambilPada: $siapDiambilPada, ')
          ..write('diambilPada: $diambilPada, ')
          ..write('namaPengambil: $namaPengambil, ')
          ..write('dibatalkanPada: $dibatalkanPada, ')
          ..write('alasanBatal: $alasanBatal')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    dibuatPada,
    diubahPada,
    noNota,
    pelangganId,
    namaPelangganSnapshot,
    noHpSnapshot,
    kelasId,
    kelasNamaSnapshot,
    prioritasSnapshot,
    bolehMenyalipSnapshot,
    janjiMinimumJamSnapshot,
    pascaCuciMenitSnapshot,
    status,
    beratMesinG,
    jumlahPotong,
    kondisi,
    catatanKondisi,
    subtotalRp,
    biayaKelasRp,
    diskonRp,
    diskonJenis,
    diskonNilai,
    totalRp,
    estimasiNotaPada,
    estimasiManual,
    estimasiTerkiniPada,
    berisikoTerlambat,
    urutManual,
    kunciMesinId,
    siapDiambilPada,
    diambilPada,
    namaPengambil,
    dibatalkanPada,
    alasanBatal,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PesananRow &&
          other.id == this.id &&
          other.dibuatPada == this.dibuatPada &&
          other.diubahPada == this.diubahPada &&
          other.noNota == this.noNota &&
          other.pelangganId == this.pelangganId &&
          other.namaPelangganSnapshot == this.namaPelangganSnapshot &&
          other.noHpSnapshot == this.noHpSnapshot &&
          other.kelasId == this.kelasId &&
          other.kelasNamaSnapshot == this.kelasNamaSnapshot &&
          other.prioritasSnapshot == this.prioritasSnapshot &&
          other.bolehMenyalipSnapshot == this.bolehMenyalipSnapshot &&
          other.janjiMinimumJamSnapshot == this.janjiMinimumJamSnapshot &&
          other.pascaCuciMenitSnapshot == this.pascaCuciMenitSnapshot &&
          other.status == this.status &&
          other.beratMesinG == this.beratMesinG &&
          other.jumlahPotong == this.jumlahPotong &&
          other.kondisi == this.kondisi &&
          other.catatanKondisi == this.catatanKondisi &&
          other.subtotalRp == this.subtotalRp &&
          other.biayaKelasRp == this.biayaKelasRp &&
          other.diskonRp == this.diskonRp &&
          other.diskonJenis == this.diskonJenis &&
          other.diskonNilai == this.diskonNilai &&
          other.totalRp == this.totalRp &&
          other.estimasiNotaPada == this.estimasiNotaPada &&
          other.estimasiManual == this.estimasiManual &&
          other.estimasiTerkiniPada == this.estimasiTerkiniPada &&
          other.berisikoTerlambat == this.berisikoTerlambat &&
          other.urutManual == this.urutManual &&
          other.kunciMesinId == this.kunciMesinId &&
          other.siapDiambilPada == this.siapDiambilPada &&
          other.diambilPada == this.diambilPada &&
          other.namaPengambil == this.namaPengambil &&
          other.dibatalkanPada == this.dibatalkanPada &&
          other.alasanBatal == this.alasanBatal);
}

class PesananCompanion extends UpdateCompanion<PesananRow> {
  final Value<String> id;
  final Value<int> dibuatPada;
  final Value<int> diubahPada;
  final Value<String> noNota;
  final Value<String?> pelangganId;
  final Value<String> namaPelangganSnapshot;
  final Value<String?> noHpSnapshot;
  final Value<String> kelasId;
  final Value<String> kelasNamaSnapshot;
  final Value<int> prioritasSnapshot;
  final Value<bool> bolehMenyalipSnapshot;
  final Value<int> janjiMinimumJamSnapshot;
  final Value<int> pascaCuciMenitSnapshot;
  final Value<String> status;
  final Value<int> beratMesinG;
  final Value<int?> jumlahPotong;
  final Value<String?> kondisi;
  final Value<String?> catatanKondisi;
  final Value<int> subtotalRp;
  final Value<int> biayaKelasRp;
  final Value<int> diskonRp;
  final Value<String?> diskonJenis;
  final Value<int?> diskonNilai;
  final Value<int> totalRp;
  final Value<int> estimasiNotaPada;
  final Value<bool> estimasiManual;
  final Value<int?> estimasiTerkiniPada;
  final Value<bool> berisikoTerlambat;
  final Value<int?> urutManual;
  final Value<String?> kunciMesinId;
  final Value<int?> siapDiambilPada;
  final Value<int?> diambilPada;
  final Value<String?> namaPengambil;
  final Value<int?> dibatalkanPada;
  final Value<String?> alasanBatal;
  final Value<int> rowid;
  const PesananCompanion({
    this.id = const Value.absent(),
    this.dibuatPada = const Value.absent(),
    this.diubahPada = const Value.absent(),
    this.noNota = const Value.absent(),
    this.pelangganId = const Value.absent(),
    this.namaPelangganSnapshot = const Value.absent(),
    this.noHpSnapshot = const Value.absent(),
    this.kelasId = const Value.absent(),
    this.kelasNamaSnapshot = const Value.absent(),
    this.prioritasSnapshot = const Value.absent(),
    this.bolehMenyalipSnapshot = const Value.absent(),
    this.janjiMinimumJamSnapshot = const Value.absent(),
    this.pascaCuciMenitSnapshot = const Value.absent(),
    this.status = const Value.absent(),
    this.beratMesinG = const Value.absent(),
    this.jumlahPotong = const Value.absent(),
    this.kondisi = const Value.absent(),
    this.catatanKondisi = const Value.absent(),
    this.subtotalRp = const Value.absent(),
    this.biayaKelasRp = const Value.absent(),
    this.diskonRp = const Value.absent(),
    this.diskonJenis = const Value.absent(),
    this.diskonNilai = const Value.absent(),
    this.totalRp = const Value.absent(),
    this.estimasiNotaPada = const Value.absent(),
    this.estimasiManual = const Value.absent(),
    this.estimasiTerkiniPada = const Value.absent(),
    this.berisikoTerlambat = const Value.absent(),
    this.urutManual = const Value.absent(),
    this.kunciMesinId = const Value.absent(),
    this.siapDiambilPada = const Value.absent(),
    this.diambilPada = const Value.absent(),
    this.namaPengambil = const Value.absent(),
    this.dibatalkanPada = const Value.absent(),
    this.alasanBatal = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PesananCompanion.insert({
    this.id = const Value.absent(),
    this.dibuatPada = const Value.absent(),
    this.diubahPada = const Value.absent(),
    required String noNota,
    this.pelangganId = const Value.absent(),
    required String namaPelangganSnapshot,
    this.noHpSnapshot = const Value.absent(),
    required String kelasId,
    required String kelasNamaSnapshot,
    required int prioritasSnapshot,
    required bool bolehMenyalipSnapshot,
    required int janjiMinimumJamSnapshot,
    required int pascaCuciMenitSnapshot,
    required String status,
    this.beratMesinG = const Value.absent(),
    this.jumlahPotong = const Value.absent(),
    this.kondisi = const Value.absent(),
    this.catatanKondisi = const Value.absent(),
    required int subtotalRp,
    this.biayaKelasRp = const Value.absent(),
    this.diskonRp = const Value.absent(),
    this.diskonJenis = const Value.absent(),
    this.diskonNilai = const Value.absent(),
    required int totalRp,
    required int estimasiNotaPada,
    this.estimasiManual = const Value.absent(),
    this.estimasiTerkiniPada = const Value.absent(),
    this.berisikoTerlambat = const Value.absent(),
    this.urutManual = const Value.absent(),
    this.kunciMesinId = const Value.absent(),
    this.siapDiambilPada = const Value.absent(),
    this.diambilPada = const Value.absent(),
    this.namaPengambil = const Value.absent(),
    this.dibatalkanPada = const Value.absent(),
    this.alasanBatal = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : noNota = Value(noNota),
       namaPelangganSnapshot = Value(namaPelangganSnapshot),
       kelasId = Value(kelasId),
       kelasNamaSnapshot = Value(kelasNamaSnapshot),
       prioritasSnapshot = Value(prioritasSnapshot),
       bolehMenyalipSnapshot = Value(bolehMenyalipSnapshot),
       janjiMinimumJamSnapshot = Value(janjiMinimumJamSnapshot),
       pascaCuciMenitSnapshot = Value(pascaCuciMenitSnapshot),
       status = Value(status),
       subtotalRp = Value(subtotalRp),
       totalRp = Value(totalRp),
       estimasiNotaPada = Value(estimasiNotaPada);
  static Insertable<PesananRow> custom({
    Expression<String>? id,
    Expression<int>? dibuatPada,
    Expression<int>? diubahPada,
    Expression<String>? noNota,
    Expression<String>? pelangganId,
    Expression<String>? namaPelangganSnapshot,
    Expression<String>? noHpSnapshot,
    Expression<String>? kelasId,
    Expression<String>? kelasNamaSnapshot,
    Expression<int>? prioritasSnapshot,
    Expression<bool>? bolehMenyalipSnapshot,
    Expression<int>? janjiMinimumJamSnapshot,
    Expression<int>? pascaCuciMenitSnapshot,
    Expression<String>? status,
    Expression<int>? beratMesinG,
    Expression<int>? jumlahPotong,
    Expression<String>? kondisi,
    Expression<String>? catatanKondisi,
    Expression<int>? subtotalRp,
    Expression<int>? biayaKelasRp,
    Expression<int>? diskonRp,
    Expression<String>? diskonJenis,
    Expression<int>? diskonNilai,
    Expression<int>? totalRp,
    Expression<int>? estimasiNotaPada,
    Expression<bool>? estimasiManual,
    Expression<int>? estimasiTerkiniPada,
    Expression<bool>? berisikoTerlambat,
    Expression<int>? urutManual,
    Expression<String>? kunciMesinId,
    Expression<int>? siapDiambilPada,
    Expression<int>? diambilPada,
    Expression<String>? namaPengambil,
    Expression<int>? dibatalkanPada,
    Expression<String>? alasanBatal,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (dibuatPada != null) 'dibuat_pada': dibuatPada,
      if (diubahPada != null) 'diubah_pada': diubahPada,
      if (noNota != null) 'no_nota': noNota,
      if (pelangganId != null) 'pelanggan_id': pelangganId,
      if (namaPelangganSnapshot != null)
        'nama_pelanggan_snapshot': namaPelangganSnapshot,
      if (noHpSnapshot != null) 'no_hp_snapshot': noHpSnapshot,
      if (kelasId != null) 'kelas_id': kelasId,
      if (kelasNamaSnapshot != null) 'kelas_nama_snapshot': kelasNamaSnapshot,
      if (prioritasSnapshot != null) 'prioritas_snapshot': prioritasSnapshot,
      if (bolehMenyalipSnapshot != null)
        'boleh_menyalip_snapshot': bolehMenyalipSnapshot,
      if (janjiMinimumJamSnapshot != null)
        'janji_minimum_jam_snapshot': janjiMinimumJamSnapshot,
      if (pascaCuciMenitSnapshot != null)
        'pasca_cuci_menit_snapshot': pascaCuciMenitSnapshot,
      if (status != null) 'status': status,
      if (beratMesinG != null) 'berat_mesin_g': beratMesinG,
      if (jumlahPotong != null) 'jumlah_potong': jumlahPotong,
      if (kondisi != null) 'kondisi': kondisi,
      if (catatanKondisi != null) 'catatan_kondisi': catatanKondisi,
      if (subtotalRp != null) 'subtotal_rp': subtotalRp,
      if (biayaKelasRp != null) 'biaya_kelas_rp': biayaKelasRp,
      if (diskonRp != null) 'diskon_rp': diskonRp,
      if (diskonJenis != null) 'diskon_jenis': diskonJenis,
      if (diskonNilai != null) 'diskon_nilai': diskonNilai,
      if (totalRp != null) 'total_rp': totalRp,
      if (estimasiNotaPada != null) 'estimasi_nota_pada': estimasiNotaPada,
      if (estimasiManual != null) 'estimasi_manual': estimasiManual,
      if (estimasiTerkiniPada != null)
        'estimasi_terkini_pada': estimasiTerkiniPada,
      if (berisikoTerlambat != null) 'berisiko_terlambat': berisikoTerlambat,
      if (urutManual != null) 'urut_manual': urutManual,
      if (kunciMesinId != null) 'kunci_mesin_id': kunciMesinId,
      if (siapDiambilPada != null) 'siap_diambil_pada': siapDiambilPada,
      if (diambilPada != null) 'diambil_pada': diambilPada,
      if (namaPengambil != null) 'nama_pengambil': namaPengambil,
      if (dibatalkanPada != null) 'dibatalkan_pada': dibatalkanPada,
      if (alasanBatal != null) 'alasan_batal': alasanBatal,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PesananCompanion copyWith({
    Value<String>? id,
    Value<int>? dibuatPada,
    Value<int>? diubahPada,
    Value<String>? noNota,
    Value<String?>? pelangganId,
    Value<String>? namaPelangganSnapshot,
    Value<String?>? noHpSnapshot,
    Value<String>? kelasId,
    Value<String>? kelasNamaSnapshot,
    Value<int>? prioritasSnapshot,
    Value<bool>? bolehMenyalipSnapshot,
    Value<int>? janjiMinimumJamSnapshot,
    Value<int>? pascaCuciMenitSnapshot,
    Value<String>? status,
    Value<int>? beratMesinG,
    Value<int?>? jumlahPotong,
    Value<String?>? kondisi,
    Value<String?>? catatanKondisi,
    Value<int>? subtotalRp,
    Value<int>? biayaKelasRp,
    Value<int>? diskonRp,
    Value<String?>? diskonJenis,
    Value<int?>? diskonNilai,
    Value<int>? totalRp,
    Value<int>? estimasiNotaPada,
    Value<bool>? estimasiManual,
    Value<int?>? estimasiTerkiniPada,
    Value<bool>? berisikoTerlambat,
    Value<int?>? urutManual,
    Value<String?>? kunciMesinId,
    Value<int?>? siapDiambilPada,
    Value<int?>? diambilPada,
    Value<String?>? namaPengambil,
    Value<int?>? dibatalkanPada,
    Value<String?>? alasanBatal,
    Value<int>? rowid,
  }) {
    return PesananCompanion(
      id: id ?? this.id,
      dibuatPada: dibuatPada ?? this.dibuatPada,
      diubahPada: diubahPada ?? this.diubahPada,
      noNota: noNota ?? this.noNota,
      pelangganId: pelangganId ?? this.pelangganId,
      namaPelangganSnapshot:
          namaPelangganSnapshot ?? this.namaPelangganSnapshot,
      noHpSnapshot: noHpSnapshot ?? this.noHpSnapshot,
      kelasId: kelasId ?? this.kelasId,
      kelasNamaSnapshot: kelasNamaSnapshot ?? this.kelasNamaSnapshot,
      prioritasSnapshot: prioritasSnapshot ?? this.prioritasSnapshot,
      bolehMenyalipSnapshot:
          bolehMenyalipSnapshot ?? this.bolehMenyalipSnapshot,
      janjiMinimumJamSnapshot:
          janjiMinimumJamSnapshot ?? this.janjiMinimumJamSnapshot,
      pascaCuciMenitSnapshot:
          pascaCuciMenitSnapshot ?? this.pascaCuciMenitSnapshot,
      status: status ?? this.status,
      beratMesinG: beratMesinG ?? this.beratMesinG,
      jumlahPotong: jumlahPotong ?? this.jumlahPotong,
      kondisi: kondisi ?? this.kondisi,
      catatanKondisi: catatanKondisi ?? this.catatanKondisi,
      subtotalRp: subtotalRp ?? this.subtotalRp,
      biayaKelasRp: biayaKelasRp ?? this.biayaKelasRp,
      diskonRp: diskonRp ?? this.diskonRp,
      diskonJenis: diskonJenis ?? this.diskonJenis,
      diskonNilai: diskonNilai ?? this.diskonNilai,
      totalRp: totalRp ?? this.totalRp,
      estimasiNotaPada: estimasiNotaPada ?? this.estimasiNotaPada,
      estimasiManual: estimasiManual ?? this.estimasiManual,
      estimasiTerkiniPada: estimasiTerkiniPada ?? this.estimasiTerkiniPada,
      berisikoTerlambat: berisikoTerlambat ?? this.berisikoTerlambat,
      urutManual: urutManual ?? this.urutManual,
      kunciMesinId: kunciMesinId ?? this.kunciMesinId,
      siapDiambilPada: siapDiambilPada ?? this.siapDiambilPada,
      diambilPada: diambilPada ?? this.diambilPada,
      namaPengambil: namaPengambil ?? this.namaPengambil,
      dibatalkanPada: dibatalkanPada ?? this.dibatalkanPada,
      alasanBatal: alasanBatal ?? this.alasanBatal,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (dibuatPada.present) {
      map['dibuat_pada'] = Variable<int>(dibuatPada.value);
    }
    if (diubahPada.present) {
      map['diubah_pada'] = Variable<int>(diubahPada.value);
    }
    if (noNota.present) {
      map['no_nota'] = Variable<String>(noNota.value);
    }
    if (pelangganId.present) {
      map['pelanggan_id'] = Variable<String>(pelangganId.value);
    }
    if (namaPelangganSnapshot.present) {
      map['nama_pelanggan_snapshot'] = Variable<String>(
        namaPelangganSnapshot.value,
      );
    }
    if (noHpSnapshot.present) {
      map['no_hp_snapshot'] = Variable<String>(noHpSnapshot.value);
    }
    if (kelasId.present) {
      map['kelas_id'] = Variable<String>(kelasId.value);
    }
    if (kelasNamaSnapshot.present) {
      map['kelas_nama_snapshot'] = Variable<String>(kelasNamaSnapshot.value);
    }
    if (prioritasSnapshot.present) {
      map['prioritas_snapshot'] = Variable<int>(prioritasSnapshot.value);
    }
    if (bolehMenyalipSnapshot.present) {
      map['boleh_menyalip_snapshot'] = Variable<bool>(
        bolehMenyalipSnapshot.value,
      );
    }
    if (janjiMinimumJamSnapshot.present) {
      map['janji_minimum_jam_snapshot'] = Variable<int>(
        janjiMinimumJamSnapshot.value,
      );
    }
    if (pascaCuciMenitSnapshot.present) {
      map['pasca_cuci_menit_snapshot'] = Variable<int>(
        pascaCuciMenitSnapshot.value,
      );
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (beratMesinG.present) {
      map['berat_mesin_g'] = Variable<int>(beratMesinG.value);
    }
    if (jumlahPotong.present) {
      map['jumlah_potong'] = Variable<int>(jumlahPotong.value);
    }
    if (kondisi.present) {
      map['kondisi'] = Variable<String>(kondisi.value);
    }
    if (catatanKondisi.present) {
      map['catatan_kondisi'] = Variable<String>(catatanKondisi.value);
    }
    if (subtotalRp.present) {
      map['subtotal_rp'] = Variable<int>(subtotalRp.value);
    }
    if (biayaKelasRp.present) {
      map['biaya_kelas_rp'] = Variable<int>(biayaKelasRp.value);
    }
    if (diskonRp.present) {
      map['diskon_rp'] = Variable<int>(diskonRp.value);
    }
    if (diskonJenis.present) {
      map['diskon_jenis'] = Variable<String>(diskonJenis.value);
    }
    if (diskonNilai.present) {
      map['diskon_nilai'] = Variable<int>(diskonNilai.value);
    }
    if (totalRp.present) {
      map['total_rp'] = Variable<int>(totalRp.value);
    }
    if (estimasiNotaPada.present) {
      map['estimasi_nota_pada'] = Variable<int>(estimasiNotaPada.value);
    }
    if (estimasiManual.present) {
      map['estimasi_manual'] = Variable<bool>(estimasiManual.value);
    }
    if (estimasiTerkiniPada.present) {
      map['estimasi_terkini_pada'] = Variable<int>(estimasiTerkiniPada.value);
    }
    if (berisikoTerlambat.present) {
      map['berisiko_terlambat'] = Variable<bool>(berisikoTerlambat.value);
    }
    if (urutManual.present) {
      map['urut_manual'] = Variable<int>(urutManual.value);
    }
    if (kunciMesinId.present) {
      map['kunci_mesin_id'] = Variable<String>(kunciMesinId.value);
    }
    if (siapDiambilPada.present) {
      map['siap_diambil_pada'] = Variable<int>(siapDiambilPada.value);
    }
    if (diambilPada.present) {
      map['diambil_pada'] = Variable<int>(diambilPada.value);
    }
    if (namaPengambil.present) {
      map['nama_pengambil'] = Variable<String>(namaPengambil.value);
    }
    if (dibatalkanPada.present) {
      map['dibatalkan_pada'] = Variable<int>(dibatalkanPada.value);
    }
    if (alasanBatal.present) {
      map['alasan_batal'] = Variable<String>(alasanBatal.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PesananCompanion(')
          ..write('id: $id, ')
          ..write('dibuatPada: $dibuatPada, ')
          ..write('diubahPada: $diubahPada, ')
          ..write('noNota: $noNota, ')
          ..write('pelangganId: $pelangganId, ')
          ..write('namaPelangganSnapshot: $namaPelangganSnapshot, ')
          ..write('noHpSnapshot: $noHpSnapshot, ')
          ..write('kelasId: $kelasId, ')
          ..write('kelasNamaSnapshot: $kelasNamaSnapshot, ')
          ..write('prioritasSnapshot: $prioritasSnapshot, ')
          ..write('bolehMenyalipSnapshot: $bolehMenyalipSnapshot, ')
          ..write('janjiMinimumJamSnapshot: $janjiMinimumJamSnapshot, ')
          ..write('pascaCuciMenitSnapshot: $pascaCuciMenitSnapshot, ')
          ..write('status: $status, ')
          ..write('beratMesinG: $beratMesinG, ')
          ..write('jumlahPotong: $jumlahPotong, ')
          ..write('kondisi: $kondisi, ')
          ..write('catatanKondisi: $catatanKondisi, ')
          ..write('subtotalRp: $subtotalRp, ')
          ..write('biayaKelasRp: $biayaKelasRp, ')
          ..write('diskonRp: $diskonRp, ')
          ..write('diskonJenis: $diskonJenis, ')
          ..write('diskonNilai: $diskonNilai, ')
          ..write('totalRp: $totalRp, ')
          ..write('estimasiNotaPada: $estimasiNotaPada, ')
          ..write('estimasiManual: $estimasiManual, ')
          ..write('estimasiTerkiniPada: $estimasiTerkiniPada, ')
          ..write('berisikoTerlambat: $berisikoTerlambat, ')
          ..write('urutManual: $urutManual, ')
          ..write('kunciMesinId: $kunciMesinId, ')
          ..write('siapDiambilPada: $siapDiambilPada, ')
          ..write('diambilPada: $diambilPada, ')
          ..write('namaPengambil: $namaPengambil, ')
          ..write('dibatalkanPada: $dibatalkanPada, ')
          ..write('alasanBatal: $alasanBatal, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ItemPesananTable extends ItemPesanan
    with TableInfo<$ItemPesananTable, ItemPesananRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ItemPesananTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: uuidBaru,
  );
  static const VerificationMeta _dibuatPadaMeta = const VerificationMeta(
    'dibuatPada',
  );
  @override
  late final GeneratedColumn<int> dibuatPada = GeneratedColumn<int>(
    'dibuat_pada',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: sekarangMs,
  );
  static const VerificationMeta _diubahPadaMeta = const VerificationMeta(
    'diubahPada',
  );
  @override
  late final GeneratedColumn<int> diubahPada = GeneratedColumn<int>(
    'diubah_pada',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: sekarangMs,
  );
  static const VerificationMeta _pesananIdMeta = const VerificationMeta(
    'pesananId',
  );
  @override
  late final GeneratedColumn<String> pesananId = GeneratedColumn<String>(
    'pesanan_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES pesanan (id)',
    ),
  );
  static const VerificationMeta _layananIdMeta = const VerificationMeta(
    'layananId',
  );
  @override
  late final GeneratedColumn<String> layananId = GeneratedColumn<String>(
    'layanan_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES layanan (id)',
    ),
  );
  static const VerificationMeta _namaSnapshotMeta = const VerificationMeta(
    'namaSnapshot',
  );
  @override
  late final GeneratedColumn<String> namaSnapshot = GeneratedColumn<String>(
    'nama_snapshot',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tipeSnapshotMeta = const VerificationMeta(
    'tipeSnapshot',
  );
  @override
  late final GeneratedColumn<String> tipeSnapshot = GeneratedColumn<String>(
    'tipe_snapshot',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _satuanSnapshotMeta = const VerificationMeta(
    'satuanSnapshot',
  );
  @override
  late final GeneratedColumn<String> satuanSnapshot = GeneratedColumn<String>(
    'satuan_snapshot',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _beratGMeta = const VerificationMeta('beratG');
  @override
  late final GeneratedColumn<int> beratG = GeneratedColumn<int>(
    'berat_g',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _beratInputGMeta = const VerificationMeta(
    'beratInputG',
  );
  @override
  late final GeneratedColumn<int> beratInputG = GeneratedColumn<int>(
    'berat_input_g',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _jumlahMilliMeta = const VerificationMeta(
    'jumlahMilli',
  );
  @override
  late final GeneratedColumn<int> jumlahMilli = GeneratedColumn<int>(
    'jumlah_milli',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _hargaRpSnapshotMeta = const VerificationMeta(
    'hargaRpSnapshot',
  );
  @override
  late final GeneratedColumn<int> hargaRpSnapshot = GeneratedColumn<int>(
    'harga_rp_snapshot',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _pakaiMesinSnapshotMeta =
      const VerificationMeta('pakaiMesinSnapshot');
  @override
  late final GeneratedColumn<bool> pakaiMesinSnapshot = GeneratedColumn<bool>(
    'pakai_mesin_snapshot',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("pakai_mesin_snapshot" IN (0, 1))',
    ),
  );
  static const VerificationMeta _bobotSetaraGSnapshotMeta =
      const VerificationMeta('bobotSetaraGSnapshot');
  @override
  late final GeneratedColumn<int> bobotSetaraGSnapshot = GeneratedColumn<int>(
    'bobot_setara_g_snapshot',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _izinkanDesimalSnapshotMeta =
      const VerificationMeta('izinkanDesimalSnapshot');
  @override
  late final GeneratedColumn<bool> izinkanDesimalSnapshot =
      GeneratedColumn<bool>(
        'izinkan_desimal_snapshot',
        aliasedName,
        false,
        type: DriftSqlType.bool,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("izinkan_desimal_snapshot" IN (0, 1))',
        ),
        defaultValue: const Constant(false),
      );
  static const VerificationMeta _subtotalRpMeta = const VerificationMeta(
    'subtotalRp',
  );
  @override
  late final GeneratedColumn<int> subtotalRp = GeneratedColumn<int>(
    'subtotal_rp',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _biayaKelasRpMeta = const VerificationMeta(
    'biayaKelasRp',
  );
  @override
  late final GeneratedColumn<int> biayaKelasRp = GeneratedColumn<int>(
    'biaya_kelas_rp',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _biayaJenisSnapshotMeta =
      const VerificationMeta('biayaJenisSnapshot');
  @override
  late final GeneratedColumn<String> biayaJenisSnapshot =
      GeneratedColumn<String>(
        'biaya_jenis_snapshot',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('nominal'),
      );
  static const VerificationMeta _biayaNilaiSnapshotMeta =
      const VerificationMeta('biayaNilaiSnapshot');
  @override
  late final GeneratedColumn<int> biayaNilaiSnapshot = GeneratedColumn<int>(
    'biaya_nilai_snapshot',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _beratMinimalGSnapshotMeta =
      const VerificationMeta('beratMinimalGSnapshot');
  @override
  late final GeneratedColumn<int> beratMinimalGSnapshot = GeneratedColumn<int>(
    'berat_minimal_g_snapshot',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _pembulatanGSnapshotMeta =
      const VerificationMeta('pembulatanGSnapshot');
  @override
  late final GeneratedColumn<int> pembulatanGSnapshot = GeneratedColumn<int>(
    'pembulatan_g_snapshot',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(100),
  );
  static const VerificationMeta _urutanMeta = const VerificationMeta('urutan');
  @override
  late final GeneratedColumn<int> urutan = GeneratedColumn<int>(
    'urutan',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    dibuatPada,
    diubahPada,
    pesananId,
    layananId,
    namaSnapshot,
    tipeSnapshot,
    satuanSnapshot,
    beratG,
    beratInputG,
    jumlahMilli,
    hargaRpSnapshot,
    pakaiMesinSnapshot,
    bobotSetaraGSnapshot,
    izinkanDesimalSnapshot,
    subtotalRp,
    biayaKelasRp,
    biayaJenisSnapshot,
    biayaNilaiSnapshot,
    beratMinimalGSnapshot,
    pembulatanGSnapshot,
    urutan,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'item_pesanan';
  @override
  VerificationContext validateIntegrity(
    Insertable<ItemPesananRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('dibuat_pada')) {
      context.handle(
        _dibuatPadaMeta,
        dibuatPada.isAcceptableOrUnknown(data['dibuat_pada']!, _dibuatPadaMeta),
      );
    }
    if (data.containsKey('diubah_pada')) {
      context.handle(
        _diubahPadaMeta,
        diubahPada.isAcceptableOrUnknown(data['diubah_pada']!, _diubahPadaMeta),
      );
    }
    if (data.containsKey('pesanan_id')) {
      context.handle(
        _pesananIdMeta,
        pesananId.isAcceptableOrUnknown(data['pesanan_id']!, _pesananIdMeta),
      );
    } else if (isInserting) {
      context.missing(_pesananIdMeta);
    }
    if (data.containsKey('layanan_id')) {
      context.handle(
        _layananIdMeta,
        layananId.isAcceptableOrUnknown(data['layanan_id']!, _layananIdMeta),
      );
    } else if (isInserting) {
      context.missing(_layananIdMeta);
    }
    if (data.containsKey('nama_snapshot')) {
      context.handle(
        _namaSnapshotMeta,
        namaSnapshot.isAcceptableOrUnknown(
          data['nama_snapshot']!,
          _namaSnapshotMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_namaSnapshotMeta);
    }
    if (data.containsKey('tipe_snapshot')) {
      context.handle(
        _tipeSnapshotMeta,
        tipeSnapshot.isAcceptableOrUnknown(
          data['tipe_snapshot']!,
          _tipeSnapshotMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_tipeSnapshotMeta);
    }
    if (data.containsKey('satuan_snapshot')) {
      context.handle(
        _satuanSnapshotMeta,
        satuanSnapshot.isAcceptableOrUnknown(
          data['satuan_snapshot']!,
          _satuanSnapshotMeta,
        ),
      );
    }
    if (data.containsKey('berat_g')) {
      context.handle(
        _beratGMeta,
        beratG.isAcceptableOrUnknown(data['berat_g']!, _beratGMeta),
      );
    }
    if (data.containsKey('berat_input_g')) {
      context.handle(
        _beratInputGMeta,
        beratInputG.isAcceptableOrUnknown(
          data['berat_input_g']!,
          _beratInputGMeta,
        ),
      );
    }
    if (data.containsKey('jumlah_milli')) {
      context.handle(
        _jumlahMilliMeta,
        jumlahMilli.isAcceptableOrUnknown(
          data['jumlah_milli']!,
          _jumlahMilliMeta,
        ),
      );
    }
    if (data.containsKey('harga_rp_snapshot')) {
      context.handle(
        _hargaRpSnapshotMeta,
        hargaRpSnapshot.isAcceptableOrUnknown(
          data['harga_rp_snapshot']!,
          _hargaRpSnapshotMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_hargaRpSnapshotMeta);
    }
    if (data.containsKey('pakai_mesin_snapshot')) {
      context.handle(
        _pakaiMesinSnapshotMeta,
        pakaiMesinSnapshot.isAcceptableOrUnknown(
          data['pakai_mesin_snapshot']!,
          _pakaiMesinSnapshotMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_pakaiMesinSnapshotMeta);
    }
    if (data.containsKey('bobot_setara_g_snapshot')) {
      context.handle(
        _bobotSetaraGSnapshotMeta,
        bobotSetaraGSnapshot.isAcceptableOrUnknown(
          data['bobot_setara_g_snapshot']!,
          _bobotSetaraGSnapshotMeta,
        ),
      );
    }
    if (data.containsKey('izinkan_desimal_snapshot')) {
      context.handle(
        _izinkanDesimalSnapshotMeta,
        izinkanDesimalSnapshot.isAcceptableOrUnknown(
          data['izinkan_desimal_snapshot']!,
          _izinkanDesimalSnapshotMeta,
        ),
      );
    }
    if (data.containsKey('subtotal_rp')) {
      context.handle(
        _subtotalRpMeta,
        subtotalRp.isAcceptableOrUnknown(data['subtotal_rp']!, _subtotalRpMeta),
      );
    } else if (isInserting) {
      context.missing(_subtotalRpMeta);
    }
    if (data.containsKey('biaya_kelas_rp')) {
      context.handle(
        _biayaKelasRpMeta,
        biayaKelasRp.isAcceptableOrUnknown(
          data['biaya_kelas_rp']!,
          _biayaKelasRpMeta,
        ),
      );
    }
    if (data.containsKey('biaya_jenis_snapshot')) {
      context.handle(
        _biayaJenisSnapshotMeta,
        biayaJenisSnapshot.isAcceptableOrUnknown(
          data['biaya_jenis_snapshot']!,
          _biayaJenisSnapshotMeta,
        ),
      );
    }
    if (data.containsKey('biaya_nilai_snapshot')) {
      context.handle(
        _biayaNilaiSnapshotMeta,
        biayaNilaiSnapshot.isAcceptableOrUnknown(
          data['biaya_nilai_snapshot']!,
          _biayaNilaiSnapshotMeta,
        ),
      );
    }
    if (data.containsKey('berat_minimal_g_snapshot')) {
      context.handle(
        _beratMinimalGSnapshotMeta,
        beratMinimalGSnapshot.isAcceptableOrUnknown(
          data['berat_minimal_g_snapshot']!,
          _beratMinimalGSnapshotMeta,
        ),
      );
    }
    if (data.containsKey('pembulatan_g_snapshot')) {
      context.handle(
        _pembulatanGSnapshotMeta,
        pembulatanGSnapshot.isAcceptableOrUnknown(
          data['pembulatan_g_snapshot']!,
          _pembulatanGSnapshotMeta,
        ),
      );
    }
    if (data.containsKey('urutan')) {
      context.handle(
        _urutanMeta,
        urutan.isAcceptableOrUnknown(data['urutan']!, _urutanMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ItemPesananRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ItemPesananRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      dibuatPada: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}dibuat_pada'],
      )!,
      diubahPada: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}diubah_pada'],
      )!,
      pesananId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pesanan_id'],
      )!,
      layananId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}layanan_id'],
      )!,
      namaSnapshot: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nama_snapshot'],
      )!,
      tipeSnapshot: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tipe_snapshot'],
      )!,
      satuanSnapshot: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}satuan_snapshot'],
      ),
      beratG: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}berat_g'],
      ),
      beratInputG: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}berat_input_g'],
      ),
      jumlahMilli: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}jumlah_milli'],
      ),
      hargaRpSnapshot: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}harga_rp_snapshot'],
      )!,
      pakaiMesinSnapshot: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}pakai_mesin_snapshot'],
      )!,
      bobotSetaraGSnapshot: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}bobot_setara_g_snapshot'],
      ),
      izinkanDesimalSnapshot: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}izinkan_desimal_snapshot'],
      )!,
      subtotalRp: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}subtotal_rp'],
      )!,
      biayaKelasRp: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}biaya_kelas_rp'],
      )!,
      biayaJenisSnapshot: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}biaya_jenis_snapshot'],
      )!,
      biayaNilaiSnapshot: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}biaya_nilai_snapshot'],
      )!,
      beratMinimalGSnapshot: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}berat_minimal_g_snapshot'],
      )!,
      pembulatanGSnapshot: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pembulatan_g_snapshot'],
      )!,
      urutan: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}urutan'],
      )!,
    );
  }

  @override
  $ItemPesananTable createAlias(String alias) {
    return $ItemPesananTable(attachedDatabase, alias);
  }
}

class ItemPesananRow extends DataClass implements Insertable<ItemPesananRow> {
  final String id;
  final int dibuatPada;
  final int diubahPada;
  final String pesananId;
  final String layananId;
  final String namaSnapshot;
  final String tipeSnapshot;
  final String? satuanSnapshot;
  final int? beratG;
  final int? beratInputG;
  final int? jumlahMilli;
  final int hargaRpSnapshot;
  final bool pakaiMesinSnapshot;
  final int? bobotSetaraGSnapshot;
  final bool izinkanDesimalSnapshot;

  /// Harga normal (jumlah tertagih × harga), tanpa biaya kelas.
  final int subtotalRp;
  final int biayaKelasRp;
  final String biayaJenisSnapshot;
  final int biayaNilaiSnapshot;
  final int beratMinimalGSnapshot;
  final int pembulatanGSnapshot;
  final int urutan;
  const ItemPesananRow({
    required this.id,
    required this.dibuatPada,
    required this.diubahPada,
    required this.pesananId,
    required this.layananId,
    required this.namaSnapshot,
    required this.tipeSnapshot,
    this.satuanSnapshot,
    this.beratG,
    this.beratInputG,
    this.jumlahMilli,
    required this.hargaRpSnapshot,
    required this.pakaiMesinSnapshot,
    this.bobotSetaraGSnapshot,
    required this.izinkanDesimalSnapshot,
    required this.subtotalRp,
    required this.biayaKelasRp,
    required this.biayaJenisSnapshot,
    required this.biayaNilaiSnapshot,
    required this.beratMinimalGSnapshot,
    required this.pembulatanGSnapshot,
    required this.urutan,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['dibuat_pada'] = Variable<int>(dibuatPada);
    map['diubah_pada'] = Variable<int>(diubahPada);
    map['pesanan_id'] = Variable<String>(pesananId);
    map['layanan_id'] = Variable<String>(layananId);
    map['nama_snapshot'] = Variable<String>(namaSnapshot);
    map['tipe_snapshot'] = Variable<String>(tipeSnapshot);
    if (!nullToAbsent || satuanSnapshot != null) {
      map['satuan_snapshot'] = Variable<String>(satuanSnapshot);
    }
    if (!nullToAbsent || beratG != null) {
      map['berat_g'] = Variable<int>(beratG);
    }
    if (!nullToAbsent || beratInputG != null) {
      map['berat_input_g'] = Variable<int>(beratInputG);
    }
    if (!nullToAbsent || jumlahMilli != null) {
      map['jumlah_milli'] = Variable<int>(jumlahMilli);
    }
    map['harga_rp_snapshot'] = Variable<int>(hargaRpSnapshot);
    map['pakai_mesin_snapshot'] = Variable<bool>(pakaiMesinSnapshot);
    if (!nullToAbsent || bobotSetaraGSnapshot != null) {
      map['bobot_setara_g_snapshot'] = Variable<int>(bobotSetaraGSnapshot);
    }
    map['izinkan_desimal_snapshot'] = Variable<bool>(izinkanDesimalSnapshot);
    map['subtotal_rp'] = Variable<int>(subtotalRp);
    map['biaya_kelas_rp'] = Variable<int>(biayaKelasRp);
    map['biaya_jenis_snapshot'] = Variable<String>(biayaJenisSnapshot);
    map['biaya_nilai_snapshot'] = Variable<int>(biayaNilaiSnapshot);
    map['berat_minimal_g_snapshot'] = Variable<int>(beratMinimalGSnapshot);
    map['pembulatan_g_snapshot'] = Variable<int>(pembulatanGSnapshot);
    map['urutan'] = Variable<int>(urutan);
    return map;
  }

  ItemPesananCompanion toCompanion(bool nullToAbsent) {
    return ItemPesananCompanion(
      id: Value(id),
      dibuatPada: Value(dibuatPada),
      diubahPada: Value(diubahPada),
      pesananId: Value(pesananId),
      layananId: Value(layananId),
      namaSnapshot: Value(namaSnapshot),
      tipeSnapshot: Value(tipeSnapshot),
      satuanSnapshot: satuanSnapshot == null && nullToAbsent
          ? const Value.absent()
          : Value(satuanSnapshot),
      beratG: beratG == null && nullToAbsent
          ? const Value.absent()
          : Value(beratG),
      beratInputG: beratInputG == null && nullToAbsent
          ? const Value.absent()
          : Value(beratInputG),
      jumlahMilli: jumlahMilli == null && nullToAbsent
          ? const Value.absent()
          : Value(jumlahMilli),
      hargaRpSnapshot: Value(hargaRpSnapshot),
      pakaiMesinSnapshot: Value(pakaiMesinSnapshot),
      bobotSetaraGSnapshot: bobotSetaraGSnapshot == null && nullToAbsent
          ? const Value.absent()
          : Value(bobotSetaraGSnapshot),
      izinkanDesimalSnapshot: Value(izinkanDesimalSnapshot),
      subtotalRp: Value(subtotalRp),
      biayaKelasRp: Value(biayaKelasRp),
      biayaJenisSnapshot: Value(biayaJenisSnapshot),
      biayaNilaiSnapshot: Value(biayaNilaiSnapshot),
      beratMinimalGSnapshot: Value(beratMinimalGSnapshot),
      pembulatanGSnapshot: Value(pembulatanGSnapshot),
      urutan: Value(urutan),
    );
  }

  factory ItemPesananRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ItemPesananRow(
      id: serializer.fromJson<String>(json['id']),
      dibuatPada: serializer.fromJson<int>(json['dibuatPada']),
      diubahPada: serializer.fromJson<int>(json['diubahPada']),
      pesananId: serializer.fromJson<String>(json['pesananId']),
      layananId: serializer.fromJson<String>(json['layananId']),
      namaSnapshot: serializer.fromJson<String>(json['namaSnapshot']),
      tipeSnapshot: serializer.fromJson<String>(json['tipeSnapshot']),
      satuanSnapshot: serializer.fromJson<String?>(json['satuanSnapshot']),
      beratG: serializer.fromJson<int?>(json['beratG']),
      beratInputG: serializer.fromJson<int?>(json['beratInputG']),
      jumlahMilli: serializer.fromJson<int?>(json['jumlahMilli']),
      hargaRpSnapshot: serializer.fromJson<int>(json['hargaRpSnapshot']),
      pakaiMesinSnapshot: serializer.fromJson<bool>(json['pakaiMesinSnapshot']),
      bobotSetaraGSnapshot: serializer.fromJson<int?>(
        json['bobotSetaraGSnapshot'],
      ),
      izinkanDesimalSnapshot: serializer.fromJson<bool>(
        json['izinkanDesimalSnapshot'],
      ),
      subtotalRp: serializer.fromJson<int>(json['subtotalRp']),
      biayaKelasRp: serializer.fromJson<int>(json['biayaKelasRp']),
      biayaJenisSnapshot: serializer.fromJson<String>(
        json['biayaJenisSnapshot'],
      ),
      biayaNilaiSnapshot: serializer.fromJson<int>(json['biayaNilaiSnapshot']),
      beratMinimalGSnapshot: serializer.fromJson<int>(
        json['beratMinimalGSnapshot'],
      ),
      pembulatanGSnapshot: serializer.fromJson<int>(
        json['pembulatanGSnapshot'],
      ),
      urutan: serializer.fromJson<int>(json['urutan']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'dibuatPada': serializer.toJson<int>(dibuatPada),
      'diubahPada': serializer.toJson<int>(diubahPada),
      'pesananId': serializer.toJson<String>(pesananId),
      'layananId': serializer.toJson<String>(layananId),
      'namaSnapshot': serializer.toJson<String>(namaSnapshot),
      'tipeSnapshot': serializer.toJson<String>(tipeSnapshot),
      'satuanSnapshot': serializer.toJson<String?>(satuanSnapshot),
      'beratG': serializer.toJson<int?>(beratG),
      'beratInputG': serializer.toJson<int?>(beratInputG),
      'jumlahMilli': serializer.toJson<int?>(jumlahMilli),
      'hargaRpSnapshot': serializer.toJson<int>(hargaRpSnapshot),
      'pakaiMesinSnapshot': serializer.toJson<bool>(pakaiMesinSnapshot),
      'bobotSetaraGSnapshot': serializer.toJson<int?>(bobotSetaraGSnapshot),
      'izinkanDesimalSnapshot': serializer.toJson<bool>(izinkanDesimalSnapshot),
      'subtotalRp': serializer.toJson<int>(subtotalRp),
      'biayaKelasRp': serializer.toJson<int>(biayaKelasRp),
      'biayaJenisSnapshot': serializer.toJson<String>(biayaJenisSnapshot),
      'biayaNilaiSnapshot': serializer.toJson<int>(biayaNilaiSnapshot),
      'beratMinimalGSnapshot': serializer.toJson<int>(beratMinimalGSnapshot),
      'pembulatanGSnapshot': serializer.toJson<int>(pembulatanGSnapshot),
      'urutan': serializer.toJson<int>(urutan),
    };
  }

  ItemPesananRow copyWith({
    String? id,
    int? dibuatPada,
    int? diubahPada,
    String? pesananId,
    String? layananId,
    String? namaSnapshot,
    String? tipeSnapshot,
    Value<String?> satuanSnapshot = const Value.absent(),
    Value<int?> beratG = const Value.absent(),
    Value<int?> beratInputG = const Value.absent(),
    Value<int?> jumlahMilli = const Value.absent(),
    int? hargaRpSnapshot,
    bool? pakaiMesinSnapshot,
    Value<int?> bobotSetaraGSnapshot = const Value.absent(),
    bool? izinkanDesimalSnapshot,
    int? subtotalRp,
    int? biayaKelasRp,
    String? biayaJenisSnapshot,
    int? biayaNilaiSnapshot,
    int? beratMinimalGSnapshot,
    int? pembulatanGSnapshot,
    int? urutan,
  }) => ItemPesananRow(
    id: id ?? this.id,
    dibuatPada: dibuatPada ?? this.dibuatPada,
    diubahPada: diubahPada ?? this.diubahPada,
    pesananId: pesananId ?? this.pesananId,
    layananId: layananId ?? this.layananId,
    namaSnapshot: namaSnapshot ?? this.namaSnapshot,
    tipeSnapshot: tipeSnapshot ?? this.tipeSnapshot,
    satuanSnapshot: satuanSnapshot.present
        ? satuanSnapshot.value
        : this.satuanSnapshot,
    beratG: beratG.present ? beratG.value : this.beratG,
    beratInputG: beratInputG.present ? beratInputG.value : this.beratInputG,
    jumlahMilli: jumlahMilli.present ? jumlahMilli.value : this.jumlahMilli,
    hargaRpSnapshot: hargaRpSnapshot ?? this.hargaRpSnapshot,
    pakaiMesinSnapshot: pakaiMesinSnapshot ?? this.pakaiMesinSnapshot,
    bobotSetaraGSnapshot: bobotSetaraGSnapshot.present
        ? bobotSetaraGSnapshot.value
        : this.bobotSetaraGSnapshot,
    izinkanDesimalSnapshot:
        izinkanDesimalSnapshot ?? this.izinkanDesimalSnapshot,
    subtotalRp: subtotalRp ?? this.subtotalRp,
    biayaKelasRp: biayaKelasRp ?? this.biayaKelasRp,
    biayaJenisSnapshot: biayaJenisSnapshot ?? this.biayaJenisSnapshot,
    biayaNilaiSnapshot: biayaNilaiSnapshot ?? this.biayaNilaiSnapshot,
    beratMinimalGSnapshot: beratMinimalGSnapshot ?? this.beratMinimalGSnapshot,
    pembulatanGSnapshot: pembulatanGSnapshot ?? this.pembulatanGSnapshot,
    urutan: urutan ?? this.urutan,
  );
  ItemPesananRow copyWithCompanion(ItemPesananCompanion data) {
    return ItemPesananRow(
      id: data.id.present ? data.id.value : this.id,
      dibuatPada: data.dibuatPada.present
          ? data.dibuatPada.value
          : this.dibuatPada,
      diubahPada: data.diubahPada.present
          ? data.diubahPada.value
          : this.diubahPada,
      pesananId: data.pesananId.present ? data.pesananId.value : this.pesananId,
      layananId: data.layananId.present ? data.layananId.value : this.layananId,
      namaSnapshot: data.namaSnapshot.present
          ? data.namaSnapshot.value
          : this.namaSnapshot,
      tipeSnapshot: data.tipeSnapshot.present
          ? data.tipeSnapshot.value
          : this.tipeSnapshot,
      satuanSnapshot: data.satuanSnapshot.present
          ? data.satuanSnapshot.value
          : this.satuanSnapshot,
      beratG: data.beratG.present ? data.beratG.value : this.beratG,
      beratInputG: data.beratInputG.present
          ? data.beratInputG.value
          : this.beratInputG,
      jumlahMilli: data.jumlahMilli.present
          ? data.jumlahMilli.value
          : this.jumlahMilli,
      hargaRpSnapshot: data.hargaRpSnapshot.present
          ? data.hargaRpSnapshot.value
          : this.hargaRpSnapshot,
      pakaiMesinSnapshot: data.pakaiMesinSnapshot.present
          ? data.pakaiMesinSnapshot.value
          : this.pakaiMesinSnapshot,
      bobotSetaraGSnapshot: data.bobotSetaraGSnapshot.present
          ? data.bobotSetaraGSnapshot.value
          : this.bobotSetaraGSnapshot,
      izinkanDesimalSnapshot: data.izinkanDesimalSnapshot.present
          ? data.izinkanDesimalSnapshot.value
          : this.izinkanDesimalSnapshot,
      subtotalRp: data.subtotalRp.present
          ? data.subtotalRp.value
          : this.subtotalRp,
      biayaKelasRp: data.biayaKelasRp.present
          ? data.biayaKelasRp.value
          : this.biayaKelasRp,
      biayaJenisSnapshot: data.biayaJenisSnapshot.present
          ? data.biayaJenisSnapshot.value
          : this.biayaJenisSnapshot,
      biayaNilaiSnapshot: data.biayaNilaiSnapshot.present
          ? data.biayaNilaiSnapshot.value
          : this.biayaNilaiSnapshot,
      beratMinimalGSnapshot: data.beratMinimalGSnapshot.present
          ? data.beratMinimalGSnapshot.value
          : this.beratMinimalGSnapshot,
      pembulatanGSnapshot: data.pembulatanGSnapshot.present
          ? data.pembulatanGSnapshot.value
          : this.pembulatanGSnapshot,
      urutan: data.urutan.present ? data.urutan.value : this.urutan,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ItemPesananRow(')
          ..write('id: $id, ')
          ..write('dibuatPada: $dibuatPada, ')
          ..write('diubahPada: $diubahPada, ')
          ..write('pesananId: $pesananId, ')
          ..write('layananId: $layananId, ')
          ..write('namaSnapshot: $namaSnapshot, ')
          ..write('tipeSnapshot: $tipeSnapshot, ')
          ..write('satuanSnapshot: $satuanSnapshot, ')
          ..write('beratG: $beratG, ')
          ..write('beratInputG: $beratInputG, ')
          ..write('jumlahMilli: $jumlahMilli, ')
          ..write('hargaRpSnapshot: $hargaRpSnapshot, ')
          ..write('pakaiMesinSnapshot: $pakaiMesinSnapshot, ')
          ..write('bobotSetaraGSnapshot: $bobotSetaraGSnapshot, ')
          ..write('izinkanDesimalSnapshot: $izinkanDesimalSnapshot, ')
          ..write('subtotalRp: $subtotalRp, ')
          ..write('biayaKelasRp: $biayaKelasRp, ')
          ..write('biayaJenisSnapshot: $biayaJenisSnapshot, ')
          ..write('biayaNilaiSnapshot: $biayaNilaiSnapshot, ')
          ..write('beratMinimalGSnapshot: $beratMinimalGSnapshot, ')
          ..write('pembulatanGSnapshot: $pembulatanGSnapshot, ')
          ..write('urutan: $urutan')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    dibuatPada,
    diubahPada,
    pesananId,
    layananId,
    namaSnapshot,
    tipeSnapshot,
    satuanSnapshot,
    beratG,
    beratInputG,
    jumlahMilli,
    hargaRpSnapshot,
    pakaiMesinSnapshot,
    bobotSetaraGSnapshot,
    izinkanDesimalSnapshot,
    subtotalRp,
    biayaKelasRp,
    biayaJenisSnapshot,
    biayaNilaiSnapshot,
    beratMinimalGSnapshot,
    pembulatanGSnapshot,
    urutan,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ItemPesananRow &&
          other.id == this.id &&
          other.dibuatPada == this.dibuatPada &&
          other.diubahPada == this.diubahPada &&
          other.pesananId == this.pesananId &&
          other.layananId == this.layananId &&
          other.namaSnapshot == this.namaSnapshot &&
          other.tipeSnapshot == this.tipeSnapshot &&
          other.satuanSnapshot == this.satuanSnapshot &&
          other.beratG == this.beratG &&
          other.beratInputG == this.beratInputG &&
          other.jumlahMilli == this.jumlahMilli &&
          other.hargaRpSnapshot == this.hargaRpSnapshot &&
          other.pakaiMesinSnapshot == this.pakaiMesinSnapshot &&
          other.bobotSetaraGSnapshot == this.bobotSetaraGSnapshot &&
          other.izinkanDesimalSnapshot == this.izinkanDesimalSnapshot &&
          other.subtotalRp == this.subtotalRp &&
          other.biayaKelasRp == this.biayaKelasRp &&
          other.biayaJenisSnapshot == this.biayaJenisSnapshot &&
          other.biayaNilaiSnapshot == this.biayaNilaiSnapshot &&
          other.beratMinimalGSnapshot == this.beratMinimalGSnapshot &&
          other.pembulatanGSnapshot == this.pembulatanGSnapshot &&
          other.urutan == this.urutan);
}

class ItemPesananCompanion extends UpdateCompanion<ItemPesananRow> {
  final Value<String> id;
  final Value<int> dibuatPada;
  final Value<int> diubahPada;
  final Value<String> pesananId;
  final Value<String> layananId;
  final Value<String> namaSnapshot;
  final Value<String> tipeSnapshot;
  final Value<String?> satuanSnapshot;
  final Value<int?> beratG;
  final Value<int?> beratInputG;
  final Value<int?> jumlahMilli;
  final Value<int> hargaRpSnapshot;
  final Value<bool> pakaiMesinSnapshot;
  final Value<int?> bobotSetaraGSnapshot;
  final Value<bool> izinkanDesimalSnapshot;
  final Value<int> subtotalRp;
  final Value<int> biayaKelasRp;
  final Value<String> biayaJenisSnapshot;
  final Value<int> biayaNilaiSnapshot;
  final Value<int> beratMinimalGSnapshot;
  final Value<int> pembulatanGSnapshot;
  final Value<int> urutan;
  final Value<int> rowid;
  const ItemPesananCompanion({
    this.id = const Value.absent(),
    this.dibuatPada = const Value.absent(),
    this.diubahPada = const Value.absent(),
    this.pesananId = const Value.absent(),
    this.layananId = const Value.absent(),
    this.namaSnapshot = const Value.absent(),
    this.tipeSnapshot = const Value.absent(),
    this.satuanSnapshot = const Value.absent(),
    this.beratG = const Value.absent(),
    this.beratInputG = const Value.absent(),
    this.jumlahMilli = const Value.absent(),
    this.hargaRpSnapshot = const Value.absent(),
    this.pakaiMesinSnapshot = const Value.absent(),
    this.bobotSetaraGSnapshot = const Value.absent(),
    this.izinkanDesimalSnapshot = const Value.absent(),
    this.subtotalRp = const Value.absent(),
    this.biayaKelasRp = const Value.absent(),
    this.biayaJenisSnapshot = const Value.absent(),
    this.biayaNilaiSnapshot = const Value.absent(),
    this.beratMinimalGSnapshot = const Value.absent(),
    this.pembulatanGSnapshot = const Value.absent(),
    this.urutan = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ItemPesananCompanion.insert({
    this.id = const Value.absent(),
    this.dibuatPada = const Value.absent(),
    this.diubahPada = const Value.absent(),
    required String pesananId,
    required String layananId,
    required String namaSnapshot,
    required String tipeSnapshot,
    this.satuanSnapshot = const Value.absent(),
    this.beratG = const Value.absent(),
    this.beratInputG = const Value.absent(),
    this.jumlahMilli = const Value.absent(),
    required int hargaRpSnapshot,
    required bool pakaiMesinSnapshot,
    this.bobotSetaraGSnapshot = const Value.absent(),
    this.izinkanDesimalSnapshot = const Value.absent(),
    required int subtotalRp,
    this.biayaKelasRp = const Value.absent(),
    this.biayaJenisSnapshot = const Value.absent(),
    this.biayaNilaiSnapshot = const Value.absent(),
    this.beratMinimalGSnapshot = const Value.absent(),
    this.pembulatanGSnapshot = const Value.absent(),
    this.urutan = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : pesananId = Value(pesananId),
       layananId = Value(layananId),
       namaSnapshot = Value(namaSnapshot),
       tipeSnapshot = Value(tipeSnapshot),
       hargaRpSnapshot = Value(hargaRpSnapshot),
       pakaiMesinSnapshot = Value(pakaiMesinSnapshot),
       subtotalRp = Value(subtotalRp);
  static Insertable<ItemPesananRow> custom({
    Expression<String>? id,
    Expression<int>? dibuatPada,
    Expression<int>? diubahPada,
    Expression<String>? pesananId,
    Expression<String>? layananId,
    Expression<String>? namaSnapshot,
    Expression<String>? tipeSnapshot,
    Expression<String>? satuanSnapshot,
    Expression<int>? beratG,
    Expression<int>? beratInputG,
    Expression<int>? jumlahMilli,
    Expression<int>? hargaRpSnapshot,
    Expression<bool>? pakaiMesinSnapshot,
    Expression<int>? bobotSetaraGSnapshot,
    Expression<bool>? izinkanDesimalSnapshot,
    Expression<int>? subtotalRp,
    Expression<int>? biayaKelasRp,
    Expression<String>? biayaJenisSnapshot,
    Expression<int>? biayaNilaiSnapshot,
    Expression<int>? beratMinimalGSnapshot,
    Expression<int>? pembulatanGSnapshot,
    Expression<int>? urutan,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (dibuatPada != null) 'dibuat_pada': dibuatPada,
      if (diubahPada != null) 'diubah_pada': diubahPada,
      if (pesananId != null) 'pesanan_id': pesananId,
      if (layananId != null) 'layanan_id': layananId,
      if (namaSnapshot != null) 'nama_snapshot': namaSnapshot,
      if (tipeSnapshot != null) 'tipe_snapshot': tipeSnapshot,
      if (satuanSnapshot != null) 'satuan_snapshot': satuanSnapshot,
      if (beratG != null) 'berat_g': beratG,
      if (beratInputG != null) 'berat_input_g': beratInputG,
      if (jumlahMilli != null) 'jumlah_milli': jumlahMilli,
      if (hargaRpSnapshot != null) 'harga_rp_snapshot': hargaRpSnapshot,
      if (pakaiMesinSnapshot != null)
        'pakai_mesin_snapshot': pakaiMesinSnapshot,
      if (bobotSetaraGSnapshot != null)
        'bobot_setara_g_snapshot': bobotSetaraGSnapshot,
      if (izinkanDesimalSnapshot != null)
        'izinkan_desimal_snapshot': izinkanDesimalSnapshot,
      if (subtotalRp != null) 'subtotal_rp': subtotalRp,
      if (biayaKelasRp != null) 'biaya_kelas_rp': biayaKelasRp,
      if (biayaJenisSnapshot != null)
        'biaya_jenis_snapshot': biayaJenisSnapshot,
      if (biayaNilaiSnapshot != null)
        'biaya_nilai_snapshot': biayaNilaiSnapshot,
      if (beratMinimalGSnapshot != null)
        'berat_minimal_g_snapshot': beratMinimalGSnapshot,
      if (pembulatanGSnapshot != null)
        'pembulatan_g_snapshot': pembulatanGSnapshot,
      if (urutan != null) 'urutan': urutan,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ItemPesananCompanion copyWith({
    Value<String>? id,
    Value<int>? dibuatPada,
    Value<int>? diubahPada,
    Value<String>? pesananId,
    Value<String>? layananId,
    Value<String>? namaSnapshot,
    Value<String>? tipeSnapshot,
    Value<String?>? satuanSnapshot,
    Value<int?>? beratG,
    Value<int?>? beratInputG,
    Value<int?>? jumlahMilli,
    Value<int>? hargaRpSnapshot,
    Value<bool>? pakaiMesinSnapshot,
    Value<int?>? bobotSetaraGSnapshot,
    Value<bool>? izinkanDesimalSnapshot,
    Value<int>? subtotalRp,
    Value<int>? biayaKelasRp,
    Value<String>? biayaJenisSnapshot,
    Value<int>? biayaNilaiSnapshot,
    Value<int>? beratMinimalGSnapshot,
    Value<int>? pembulatanGSnapshot,
    Value<int>? urutan,
    Value<int>? rowid,
  }) {
    return ItemPesananCompanion(
      id: id ?? this.id,
      dibuatPada: dibuatPada ?? this.dibuatPada,
      diubahPada: diubahPada ?? this.diubahPada,
      pesananId: pesananId ?? this.pesananId,
      layananId: layananId ?? this.layananId,
      namaSnapshot: namaSnapshot ?? this.namaSnapshot,
      tipeSnapshot: tipeSnapshot ?? this.tipeSnapshot,
      satuanSnapshot: satuanSnapshot ?? this.satuanSnapshot,
      beratG: beratG ?? this.beratG,
      beratInputG: beratInputG ?? this.beratInputG,
      jumlahMilli: jumlahMilli ?? this.jumlahMilli,
      hargaRpSnapshot: hargaRpSnapshot ?? this.hargaRpSnapshot,
      pakaiMesinSnapshot: pakaiMesinSnapshot ?? this.pakaiMesinSnapshot,
      bobotSetaraGSnapshot: bobotSetaraGSnapshot ?? this.bobotSetaraGSnapshot,
      izinkanDesimalSnapshot:
          izinkanDesimalSnapshot ?? this.izinkanDesimalSnapshot,
      subtotalRp: subtotalRp ?? this.subtotalRp,
      biayaKelasRp: biayaKelasRp ?? this.biayaKelasRp,
      biayaJenisSnapshot: biayaJenisSnapshot ?? this.biayaJenisSnapshot,
      biayaNilaiSnapshot: biayaNilaiSnapshot ?? this.biayaNilaiSnapshot,
      beratMinimalGSnapshot:
          beratMinimalGSnapshot ?? this.beratMinimalGSnapshot,
      pembulatanGSnapshot: pembulatanGSnapshot ?? this.pembulatanGSnapshot,
      urutan: urutan ?? this.urutan,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (dibuatPada.present) {
      map['dibuat_pada'] = Variable<int>(dibuatPada.value);
    }
    if (diubahPada.present) {
      map['diubah_pada'] = Variable<int>(diubahPada.value);
    }
    if (pesananId.present) {
      map['pesanan_id'] = Variable<String>(pesananId.value);
    }
    if (layananId.present) {
      map['layanan_id'] = Variable<String>(layananId.value);
    }
    if (namaSnapshot.present) {
      map['nama_snapshot'] = Variable<String>(namaSnapshot.value);
    }
    if (tipeSnapshot.present) {
      map['tipe_snapshot'] = Variable<String>(tipeSnapshot.value);
    }
    if (satuanSnapshot.present) {
      map['satuan_snapshot'] = Variable<String>(satuanSnapshot.value);
    }
    if (beratG.present) {
      map['berat_g'] = Variable<int>(beratG.value);
    }
    if (beratInputG.present) {
      map['berat_input_g'] = Variable<int>(beratInputG.value);
    }
    if (jumlahMilli.present) {
      map['jumlah_milli'] = Variable<int>(jumlahMilli.value);
    }
    if (hargaRpSnapshot.present) {
      map['harga_rp_snapshot'] = Variable<int>(hargaRpSnapshot.value);
    }
    if (pakaiMesinSnapshot.present) {
      map['pakai_mesin_snapshot'] = Variable<bool>(pakaiMesinSnapshot.value);
    }
    if (bobotSetaraGSnapshot.present) {
      map['bobot_setara_g_snapshot'] = Variable<int>(
        bobotSetaraGSnapshot.value,
      );
    }
    if (izinkanDesimalSnapshot.present) {
      map['izinkan_desimal_snapshot'] = Variable<bool>(
        izinkanDesimalSnapshot.value,
      );
    }
    if (subtotalRp.present) {
      map['subtotal_rp'] = Variable<int>(subtotalRp.value);
    }
    if (biayaKelasRp.present) {
      map['biaya_kelas_rp'] = Variable<int>(biayaKelasRp.value);
    }
    if (biayaJenisSnapshot.present) {
      map['biaya_jenis_snapshot'] = Variable<String>(biayaJenisSnapshot.value);
    }
    if (biayaNilaiSnapshot.present) {
      map['biaya_nilai_snapshot'] = Variable<int>(biayaNilaiSnapshot.value);
    }
    if (beratMinimalGSnapshot.present) {
      map['berat_minimal_g_snapshot'] = Variable<int>(
        beratMinimalGSnapshot.value,
      );
    }
    if (pembulatanGSnapshot.present) {
      map['pembulatan_g_snapshot'] = Variable<int>(pembulatanGSnapshot.value);
    }
    if (urutan.present) {
      map['urutan'] = Variable<int>(urutan.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ItemPesananCompanion(')
          ..write('id: $id, ')
          ..write('dibuatPada: $dibuatPada, ')
          ..write('diubahPada: $diubahPada, ')
          ..write('pesananId: $pesananId, ')
          ..write('layananId: $layananId, ')
          ..write('namaSnapshot: $namaSnapshot, ')
          ..write('tipeSnapshot: $tipeSnapshot, ')
          ..write('satuanSnapshot: $satuanSnapshot, ')
          ..write('beratG: $beratG, ')
          ..write('beratInputG: $beratInputG, ')
          ..write('jumlahMilli: $jumlahMilli, ')
          ..write('hargaRpSnapshot: $hargaRpSnapshot, ')
          ..write('pakaiMesinSnapshot: $pakaiMesinSnapshot, ')
          ..write('bobotSetaraGSnapshot: $bobotSetaraGSnapshot, ')
          ..write('izinkanDesimalSnapshot: $izinkanDesimalSnapshot, ')
          ..write('subtotalRp: $subtotalRp, ')
          ..write('biayaKelasRp: $biayaKelasRp, ')
          ..write('biayaJenisSnapshot: $biayaJenisSnapshot, ')
          ..write('biayaNilaiSnapshot: $biayaNilaiSnapshot, ')
          ..write('beratMinimalGSnapshot: $beratMinimalGSnapshot, ')
          ..write('pembulatanGSnapshot: $pembulatanGSnapshot, ')
          ..write('urutan: $urutan, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SiklusTable extends Siklus with TableInfo<$SiklusTable, SiklusRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SiklusTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: uuidBaru,
  );
  static const VerificationMeta _dibuatPadaMeta = const VerificationMeta(
    'dibuatPada',
  );
  @override
  late final GeneratedColumn<int> dibuatPada = GeneratedColumn<int>(
    'dibuat_pada',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: sekarangMs,
  );
  static const VerificationMeta _diubahPadaMeta = const VerificationMeta(
    'diubahPada',
  );
  @override
  late final GeneratedColumn<int> diubahPada = GeneratedColumn<int>(
    'diubah_pada',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: sekarangMs,
  );
  static const VerificationMeta _pesananIdMeta = const VerificationMeta(
    'pesananId',
  );
  @override
  late final GeneratedColumn<String> pesananId = GeneratedColumn<String>(
    'pesanan_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES pesanan (id)',
    ),
  );
  static const VerificationMeta _mesinIdMeta = const VerificationMeta(
    'mesinId',
  );
  @override
  late final GeneratedColumn<String> mesinId = GeneratedColumn<String>(
    'mesin_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES mesin (id)',
    ),
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _beratGMeta = const VerificationMeta('beratG');
  @override
  late final GeneratedColumn<int> beratG = GeneratedColumn<int>(
    'berat_g',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isiMeta = const VerificationMeta('isi');
  @override
  late final GeneratedColumn<String> isi = GeneratedColumn<String>(
    'isi',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _urutanAntrianMeta = const VerificationMeta(
    'urutanAntrian',
  );
  @override
  late final GeneratedColumn<int> urutanAntrian = GeneratedColumn<int>(
    'urutan_antrian',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _mulaiRencanaPadaMeta = const VerificationMeta(
    'mulaiRencanaPada',
  );
  @override
  late final GeneratedColumn<int> mulaiRencanaPada = GeneratedColumn<int>(
    'mulai_rencana_pada',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _selesaiRencanaPadaMeta =
      const VerificationMeta('selesaiRencanaPada');
  @override
  late final GeneratedColumn<int> selesaiRencanaPada = GeneratedColumn<int>(
    'selesai_rencana_pada',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _mulaiAktualPadaMeta = const VerificationMeta(
    'mulaiAktualPada',
  );
  @override
  late final GeneratedColumn<int> mulaiAktualPada = GeneratedColumn<int>(
    'mulai_aktual_pada',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _selesaiAktualPadaMeta = const VerificationMeta(
    'selesaiAktualPada',
  );
  @override
  late final GeneratedColumn<int> selesaiAktualPada = GeneratedColumn<int>(
    'selesai_aktual_pada',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _posisiDaruratMeta = const VerificationMeta(
    'posisiDarurat',
  );
  @override
  late final GeneratedColumn<bool> posisiDarurat = GeneratedColumn<bool>(
    'posisi_darurat',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("posisi_darurat" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _idNotifSelesaiMeta = const VerificationMeta(
    'idNotifSelesai',
  );
  @override
  late final GeneratedColumn<int> idNotifSelesai = GeneratedColumn<int>(
    'id_notif_selesai',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _idNotifPengingatMeta = const VerificationMeta(
    'idNotifPengingat',
  );
  @override
  late final GeneratedColumn<int> idNotifPengingat = GeneratedColumn<int>(
    'id_notif_pengingat',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    dibuatPada,
    diubahPada,
    pesananId,
    mesinId,
    status,
    beratG,
    isi,
    urutanAntrian,
    mulaiRencanaPada,
    selesaiRencanaPada,
    mulaiAktualPada,
    selesaiAktualPada,
    posisiDarurat,
    idNotifSelesai,
    idNotifPengingat,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'siklus';
  @override
  VerificationContext validateIntegrity(
    Insertable<SiklusRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('dibuat_pada')) {
      context.handle(
        _dibuatPadaMeta,
        dibuatPada.isAcceptableOrUnknown(data['dibuat_pada']!, _dibuatPadaMeta),
      );
    }
    if (data.containsKey('diubah_pada')) {
      context.handle(
        _diubahPadaMeta,
        diubahPada.isAcceptableOrUnknown(data['diubah_pada']!, _diubahPadaMeta),
      );
    }
    if (data.containsKey('pesanan_id')) {
      context.handle(
        _pesananIdMeta,
        pesananId.isAcceptableOrUnknown(data['pesanan_id']!, _pesananIdMeta),
      );
    } else if (isInserting) {
      context.missing(_pesananIdMeta);
    }
    if (data.containsKey('mesin_id')) {
      context.handle(
        _mesinIdMeta,
        mesinId.isAcceptableOrUnknown(data['mesin_id']!, _mesinIdMeta),
      );
    } else if (isInserting) {
      context.missing(_mesinIdMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('berat_g')) {
      context.handle(
        _beratGMeta,
        beratG.isAcceptableOrUnknown(data['berat_g']!, _beratGMeta),
      );
    } else if (isInserting) {
      context.missing(_beratGMeta);
    }
    if (data.containsKey('isi')) {
      context.handle(
        _isiMeta,
        isi.isAcceptableOrUnknown(data['isi']!, _isiMeta),
      );
    } else if (isInserting) {
      context.missing(_isiMeta);
    }
    if (data.containsKey('urutan_antrian')) {
      context.handle(
        _urutanAntrianMeta,
        urutanAntrian.isAcceptableOrUnknown(
          data['urutan_antrian']!,
          _urutanAntrianMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_urutanAntrianMeta);
    }
    if (data.containsKey('mulai_rencana_pada')) {
      context.handle(
        _mulaiRencanaPadaMeta,
        mulaiRencanaPada.isAcceptableOrUnknown(
          data['mulai_rencana_pada']!,
          _mulaiRencanaPadaMeta,
        ),
      );
    }
    if (data.containsKey('selesai_rencana_pada')) {
      context.handle(
        _selesaiRencanaPadaMeta,
        selesaiRencanaPada.isAcceptableOrUnknown(
          data['selesai_rencana_pada']!,
          _selesaiRencanaPadaMeta,
        ),
      );
    }
    if (data.containsKey('mulai_aktual_pada')) {
      context.handle(
        _mulaiAktualPadaMeta,
        mulaiAktualPada.isAcceptableOrUnknown(
          data['mulai_aktual_pada']!,
          _mulaiAktualPadaMeta,
        ),
      );
    }
    if (data.containsKey('selesai_aktual_pada')) {
      context.handle(
        _selesaiAktualPadaMeta,
        selesaiAktualPada.isAcceptableOrUnknown(
          data['selesai_aktual_pada']!,
          _selesaiAktualPadaMeta,
        ),
      );
    }
    if (data.containsKey('posisi_darurat')) {
      context.handle(
        _posisiDaruratMeta,
        posisiDarurat.isAcceptableOrUnknown(
          data['posisi_darurat']!,
          _posisiDaruratMeta,
        ),
      );
    }
    if (data.containsKey('id_notif_selesai')) {
      context.handle(
        _idNotifSelesaiMeta,
        idNotifSelesai.isAcceptableOrUnknown(
          data['id_notif_selesai']!,
          _idNotifSelesaiMeta,
        ),
      );
    }
    if (data.containsKey('id_notif_pengingat')) {
      context.handle(
        _idNotifPengingatMeta,
        idNotifPengingat.isAcceptableOrUnknown(
          data['id_notif_pengingat']!,
          _idNotifPengingatMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SiklusRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SiklusRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      dibuatPada: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}dibuat_pada'],
      )!,
      diubahPada: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}diubah_pada'],
      )!,
      pesananId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pesanan_id'],
      )!,
      mesinId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mesin_id'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      beratG: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}berat_g'],
      )!,
      isi: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}isi'],
      )!,
      urutanAntrian: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}urutan_antrian'],
      )!,
      mulaiRencanaPada: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}mulai_rencana_pada'],
      ),
      selesaiRencanaPada: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}selesai_rencana_pada'],
      ),
      mulaiAktualPada: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}mulai_aktual_pada'],
      ),
      selesaiAktualPada: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}selesai_aktual_pada'],
      ),
      posisiDarurat: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}posisi_darurat'],
      )!,
      idNotifSelesai: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id_notif_selesai'],
      ),
      idNotifPengingat: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id_notif_pengingat'],
      ),
    );
  }

  @override
  $SiklusTable createAlias(String alias) {
    return $SiklusTable(attachedDatabase, alias);
  }
}

class SiklusRow extends DataClass implements Insertable<SiklusRow> {
  final String id;
  final int dibuatPada;
  final int diubahPada;
  final String pesananId;
  final String mesinId;

  /// `rencana` / `berjalan` / `selesai` / `dibatalkan`.
  final String status;
  final int beratG;

  /// JSON potongan: `[{"item_id":"…","berat_g":5000,"utuh":true}]`.
  final String isi;
  final int urutanAntrian;
  final int? mulaiRencanaPada;
  final int? selesaiRencanaPada;
  final int? mulaiAktualPada;
  final int? selesaiAktualPada;
  final bool posisiDarurat;
  final int? idNotifSelesai;
  final int? idNotifPengingat;
  const SiklusRow({
    required this.id,
    required this.dibuatPada,
    required this.diubahPada,
    required this.pesananId,
    required this.mesinId,
    required this.status,
    required this.beratG,
    required this.isi,
    required this.urutanAntrian,
    this.mulaiRencanaPada,
    this.selesaiRencanaPada,
    this.mulaiAktualPada,
    this.selesaiAktualPada,
    required this.posisiDarurat,
    this.idNotifSelesai,
    this.idNotifPengingat,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['dibuat_pada'] = Variable<int>(dibuatPada);
    map['diubah_pada'] = Variable<int>(diubahPada);
    map['pesanan_id'] = Variable<String>(pesananId);
    map['mesin_id'] = Variable<String>(mesinId);
    map['status'] = Variable<String>(status);
    map['berat_g'] = Variable<int>(beratG);
    map['isi'] = Variable<String>(isi);
    map['urutan_antrian'] = Variable<int>(urutanAntrian);
    if (!nullToAbsent || mulaiRencanaPada != null) {
      map['mulai_rencana_pada'] = Variable<int>(mulaiRencanaPada);
    }
    if (!nullToAbsent || selesaiRencanaPada != null) {
      map['selesai_rencana_pada'] = Variable<int>(selesaiRencanaPada);
    }
    if (!nullToAbsent || mulaiAktualPada != null) {
      map['mulai_aktual_pada'] = Variable<int>(mulaiAktualPada);
    }
    if (!nullToAbsent || selesaiAktualPada != null) {
      map['selesai_aktual_pada'] = Variable<int>(selesaiAktualPada);
    }
    map['posisi_darurat'] = Variable<bool>(posisiDarurat);
    if (!nullToAbsent || idNotifSelesai != null) {
      map['id_notif_selesai'] = Variable<int>(idNotifSelesai);
    }
    if (!nullToAbsent || idNotifPengingat != null) {
      map['id_notif_pengingat'] = Variable<int>(idNotifPengingat);
    }
    return map;
  }

  SiklusCompanion toCompanion(bool nullToAbsent) {
    return SiklusCompanion(
      id: Value(id),
      dibuatPada: Value(dibuatPada),
      diubahPada: Value(diubahPada),
      pesananId: Value(pesananId),
      mesinId: Value(mesinId),
      status: Value(status),
      beratG: Value(beratG),
      isi: Value(isi),
      urutanAntrian: Value(urutanAntrian),
      mulaiRencanaPada: mulaiRencanaPada == null && nullToAbsent
          ? const Value.absent()
          : Value(mulaiRencanaPada),
      selesaiRencanaPada: selesaiRencanaPada == null && nullToAbsent
          ? const Value.absent()
          : Value(selesaiRencanaPada),
      mulaiAktualPada: mulaiAktualPada == null && nullToAbsent
          ? const Value.absent()
          : Value(mulaiAktualPada),
      selesaiAktualPada: selesaiAktualPada == null && nullToAbsent
          ? const Value.absent()
          : Value(selesaiAktualPada),
      posisiDarurat: Value(posisiDarurat),
      idNotifSelesai: idNotifSelesai == null && nullToAbsent
          ? const Value.absent()
          : Value(idNotifSelesai),
      idNotifPengingat: idNotifPengingat == null && nullToAbsent
          ? const Value.absent()
          : Value(idNotifPengingat),
    );
  }

  factory SiklusRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SiklusRow(
      id: serializer.fromJson<String>(json['id']),
      dibuatPada: serializer.fromJson<int>(json['dibuatPada']),
      diubahPada: serializer.fromJson<int>(json['diubahPada']),
      pesananId: serializer.fromJson<String>(json['pesananId']),
      mesinId: serializer.fromJson<String>(json['mesinId']),
      status: serializer.fromJson<String>(json['status']),
      beratG: serializer.fromJson<int>(json['beratG']),
      isi: serializer.fromJson<String>(json['isi']),
      urutanAntrian: serializer.fromJson<int>(json['urutanAntrian']),
      mulaiRencanaPada: serializer.fromJson<int?>(json['mulaiRencanaPada']),
      selesaiRencanaPada: serializer.fromJson<int?>(json['selesaiRencanaPada']),
      mulaiAktualPada: serializer.fromJson<int?>(json['mulaiAktualPada']),
      selesaiAktualPada: serializer.fromJson<int?>(json['selesaiAktualPada']),
      posisiDarurat: serializer.fromJson<bool>(json['posisiDarurat']),
      idNotifSelesai: serializer.fromJson<int?>(json['idNotifSelesai']),
      idNotifPengingat: serializer.fromJson<int?>(json['idNotifPengingat']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'dibuatPada': serializer.toJson<int>(dibuatPada),
      'diubahPada': serializer.toJson<int>(diubahPada),
      'pesananId': serializer.toJson<String>(pesananId),
      'mesinId': serializer.toJson<String>(mesinId),
      'status': serializer.toJson<String>(status),
      'beratG': serializer.toJson<int>(beratG),
      'isi': serializer.toJson<String>(isi),
      'urutanAntrian': serializer.toJson<int>(urutanAntrian),
      'mulaiRencanaPada': serializer.toJson<int?>(mulaiRencanaPada),
      'selesaiRencanaPada': serializer.toJson<int?>(selesaiRencanaPada),
      'mulaiAktualPada': serializer.toJson<int?>(mulaiAktualPada),
      'selesaiAktualPada': serializer.toJson<int?>(selesaiAktualPada),
      'posisiDarurat': serializer.toJson<bool>(posisiDarurat),
      'idNotifSelesai': serializer.toJson<int?>(idNotifSelesai),
      'idNotifPengingat': serializer.toJson<int?>(idNotifPengingat),
    };
  }

  SiklusRow copyWith({
    String? id,
    int? dibuatPada,
    int? diubahPada,
    String? pesananId,
    String? mesinId,
    String? status,
    int? beratG,
    String? isi,
    int? urutanAntrian,
    Value<int?> mulaiRencanaPada = const Value.absent(),
    Value<int?> selesaiRencanaPada = const Value.absent(),
    Value<int?> mulaiAktualPada = const Value.absent(),
    Value<int?> selesaiAktualPada = const Value.absent(),
    bool? posisiDarurat,
    Value<int?> idNotifSelesai = const Value.absent(),
    Value<int?> idNotifPengingat = const Value.absent(),
  }) => SiklusRow(
    id: id ?? this.id,
    dibuatPada: dibuatPada ?? this.dibuatPada,
    diubahPada: diubahPada ?? this.diubahPada,
    pesananId: pesananId ?? this.pesananId,
    mesinId: mesinId ?? this.mesinId,
    status: status ?? this.status,
    beratG: beratG ?? this.beratG,
    isi: isi ?? this.isi,
    urutanAntrian: urutanAntrian ?? this.urutanAntrian,
    mulaiRencanaPada: mulaiRencanaPada.present
        ? mulaiRencanaPada.value
        : this.mulaiRencanaPada,
    selesaiRencanaPada: selesaiRencanaPada.present
        ? selesaiRencanaPada.value
        : this.selesaiRencanaPada,
    mulaiAktualPada: mulaiAktualPada.present
        ? mulaiAktualPada.value
        : this.mulaiAktualPada,
    selesaiAktualPada: selesaiAktualPada.present
        ? selesaiAktualPada.value
        : this.selesaiAktualPada,
    posisiDarurat: posisiDarurat ?? this.posisiDarurat,
    idNotifSelesai: idNotifSelesai.present
        ? idNotifSelesai.value
        : this.idNotifSelesai,
    idNotifPengingat: idNotifPengingat.present
        ? idNotifPengingat.value
        : this.idNotifPengingat,
  );
  SiklusRow copyWithCompanion(SiklusCompanion data) {
    return SiklusRow(
      id: data.id.present ? data.id.value : this.id,
      dibuatPada: data.dibuatPada.present
          ? data.dibuatPada.value
          : this.dibuatPada,
      diubahPada: data.diubahPada.present
          ? data.diubahPada.value
          : this.diubahPada,
      pesananId: data.pesananId.present ? data.pesananId.value : this.pesananId,
      mesinId: data.mesinId.present ? data.mesinId.value : this.mesinId,
      status: data.status.present ? data.status.value : this.status,
      beratG: data.beratG.present ? data.beratG.value : this.beratG,
      isi: data.isi.present ? data.isi.value : this.isi,
      urutanAntrian: data.urutanAntrian.present
          ? data.urutanAntrian.value
          : this.urutanAntrian,
      mulaiRencanaPada: data.mulaiRencanaPada.present
          ? data.mulaiRencanaPada.value
          : this.mulaiRencanaPada,
      selesaiRencanaPada: data.selesaiRencanaPada.present
          ? data.selesaiRencanaPada.value
          : this.selesaiRencanaPada,
      mulaiAktualPada: data.mulaiAktualPada.present
          ? data.mulaiAktualPada.value
          : this.mulaiAktualPada,
      selesaiAktualPada: data.selesaiAktualPada.present
          ? data.selesaiAktualPada.value
          : this.selesaiAktualPada,
      posisiDarurat: data.posisiDarurat.present
          ? data.posisiDarurat.value
          : this.posisiDarurat,
      idNotifSelesai: data.idNotifSelesai.present
          ? data.idNotifSelesai.value
          : this.idNotifSelesai,
      idNotifPengingat: data.idNotifPengingat.present
          ? data.idNotifPengingat.value
          : this.idNotifPengingat,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SiklusRow(')
          ..write('id: $id, ')
          ..write('dibuatPada: $dibuatPada, ')
          ..write('diubahPada: $diubahPada, ')
          ..write('pesananId: $pesananId, ')
          ..write('mesinId: $mesinId, ')
          ..write('status: $status, ')
          ..write('beratG: $beratG, ')
          ..write('isi: $isi, ')
          ..write('urutanAntrian: $urutanAntrian, ')
          ..write('mulaiRencanaPada: $mulaiRencanaPada, ')
          ..write('selesaiRencanaPada: $selesaiRencanaPada, ')
          ..write('mulaiAktualPada: $mulaiAktualPada, ')
          ..write('selesaiAktualPada: $selesaiAktualPada, ')
          ..write('posisiDarurat: $posisiDarurat, ')
          ..write('idNotifSelesai: $idNotifSelesai, ')
          ..write('idNotifPengingat: $idNotifPengingat')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    dibuatPada,
    diubahPada,
    pesananId,
    mesinId,
    status,
    beratG,
    isi,
    urutanAntrian,
    mulaiRencanaPada,
    selesaiRencanaPada,
    mulaiAktualPada,
    selesaiAktualPada,
    posisiDarurat,
    idNotifSelesai,
    idNotifPengingat,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SiklusRow &&
          other.id == this.id &&
          other.dibuatPada == this.dibuatPada &&
          other.diubahPada == this.diubahPada &&
          other.pesananId == this.pesananId &&
          other.mesinId == this.mesinId &&
          other.status == this.status &&
          other.beratG == this.beratG &&
          other.isi == this.isi &&
          other.urutanAntrian == this.urutanAntrian &&
          other.mulaiRencanaPada == this.mulaiRencanaPada &&
          other.selesaiRencanaPada == this.selesaiRencanaPada &&
          other.mulaiAktualPada == this.mulaiAktualPada &&
          other.selesaiAktualPada == this.selesaiAktualPada &&
          other.posisiDarurat == this.posisiDarurat &&
          other.idNotifSelesai == this.idNotifSelesai &&
          other.idNotifPengingat == this.idNotifPengingat);
}

class SiklusCompanion extends UpdateCompanion<SiklusRow> {
  final Value<String> id;
  final Value<int> dibuatPada;
  final Value<int> diubahPada;
  final Value<String> pesananId;
  final Value<String> mesinId;
  final Value<String> status;
  final Value<int> beratG;
  final Value<String> isi;
  final Value<int> urutanAntrian;
  final Value<int?> mulaiRencanaPada;
  final Value<int?> selesaiRencanaPada;
  final Value<int?> mulaiAktualPada;
  final Value<int?> selesaiAktualPada;
  final Value<bool> posisiDarurat;
  final Value<int?> idNotifSelesai;
  final Value<int?> idNotifPengingat;
  final Value<int> rowid;
  const SiklusCompanion({
    this.id = const Value.absent(),
    this.dibuatPada = const Value.absent(),
    this.diubahPada = const Value.absent(),
    this.pesananId = const Value.absent(),
    this.mesinId = const Value.absent(),
    this.status = const Value.absent(),
    this.beratG = const Value.absent(),
    this.isi = const Value.absent(),
    this.urutanAntrian = const Value.absent(),
    this.mulaiRencanaPada = const Value.absent(),
    this.selesaiRencanaPada = const Value.absent(),
    this.mulaiAktualPada = const Value.absent(),
    this.selesaiAktualPada = const Value.absent(),
    this.posisiDarurat = const Value.absent(),
    this.idNotifSelesai = const Value.absent(),
    this.idNotifPengingat = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SiklusCompanion.insert({
    this.id = const Value.absent(),
    this.dibuatPada = const Value.absent(),
    this.diubahPada = const Value.absent(),
    required String pesananId,
    required String mesinId,
    required String status,
    required int beratG,
    required String isi,
    required int urutanAntrian,
    this.mulaiRencanaPada = const Value.absent(),
    this.selesaiRencanaPada = const Value.absent(),
    this.mulaiAktualPada = const Value.absent(),
    this.selesaiAktualPada = const Value.absent(),
    this.posisiDarurat = const Value.absent(),
    this.idNotifSelesai = const Value.absent(),
    this.idNotifPengingat = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : pesananId = Value(pesananId),
       mesinId = Value(mesinId),
       status = Value(status),
       beratG = Value(beratG),
       isi = Value(isi),
       urutanAntrian = Value(urutanAntrian);
  static Insertable<SiklusRow> custom({
    Expression<String>? id,
    Expression<int>? dibuatPada,
    Expression<int>? diubahPada,
    Expression<String>? pesananId,
    Expression<String>? mesinId,
    Expression<String>? status,
    Expression<int>? beratG,
    Expression<String>? isi,
    Expression<int>? urutanAntrian,
    Expression<int>? mulaiRencanaPada,
    Expression<int>? selesaiRencanaPada,
    Expression<int>? mulaiAktualPada,
    Expression<int>? selesaiAktualPada,
    Expression<bool>? posisiDarurat,
    Expression<int>? idNotifSelesai,
    Expression<int>? idNotifPengingat,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (dibuatPada != null) 'dibuat_pada': dibuatPada,
      if (diubahPada != null) 'diubah_pada': diubahPada,
      if (pesananId != null) 'pesanan_id': pesananId,
      if (mesinId != null) 'mesin_id': mesinId,
      if (status != null) 'status': status,
      if (beratG != null) 'berat_g': beratG,
      if (isi != null) 'isi': isi,
      if (urutanAntrian != null) 'urutan_antrian': urutanAntrian,
      if (mulaiRencanaPada != null) 'mulai_rencana_pada': mulaiRencanaPada,
      if (selesaiRencanaPada != null)
        'selesai_rencana_pada': selesaiRencanaPada,
      if (mulaiAktualPada != null) 'mulai_aktual_pada': mulaiAktualPada,
      if (selesaiAktualPada != null) 'selesai_aktual_pada': selesaiAktualPada,
      if (posisiDarurat != null) 'posisi_darurat': posisiDarurat,
      if (idNotifSelesai != null) 'id_notif_selesai': idNotifSelesai,
      if (idNotifPengingat != null) 'id_notif_pengingat': idNotifPengingat,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SiklusCompanion copyWith({
    Value<String>? id,
    Value<int>? dibuatPada,
    Value<int>? diubahPada,
    Value<String>? pesananId,
    Value<String>? mesinId,
    Value<String>? status,
    Value<int>? beratG,
    Value<String>? isi,
    Value<int>? urutanAntrian,
    Value<int?>? mulaiRencanaPada,
    Value<int?>? selesaiRencanaPada,
    Value<int?>? mulaiAktualPada,
    Value<int?>? selesaiAktualPada,
    Value<bool>? posisiDarurat,
    Value<int?>? idNotifSelesai,
    Value<int?>? idNotifPengingat,
    Value<int>? rowid,
  }) {
    return SiklusCompanion(
      id: id ?? this.id,
      dibuatPada: dibuatPada ?? this.dibuatPada,
      diubahPada: diubahPada ?? this.diubahPada,
      pesananId: pesananId ?? this.pesananId,
      mesinId: mesinId ?? this.mesinId,
      status: status ?? this.status,
      beratG: beratG ?? this.beratG,
      isi: isi ?? this.isi,
      urutanAntrian: urutanAntrian ?? this.urutanAntrian,
      mulaiRencanaPada: mulaiRencanaPada ?? this.mulaiRencanaPada,
      selesaiRencanaPada: selesaiRencanaPada ?? this.selesaiRencanaPada,
      mulaiAktualPada: mulaiAktualPada ?? this.mulaiAktualPada,
      selesaiAktualPada: selesaiAktualPada ?? this.selesaiAktualPada,
      posisiDarurat: posisiDarurat ?? this.posisiDarurat,
      idNotifSelesai: idNotifSelesai ?? this.idNotifSelesai,
      idNotifPengingat: idNotifPengingat ?? this.idNotifPengingat,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (dibuatPada.present) {
      map['dibuat_pada'] = Variable<int>(dibuatPada.value);
    }
    if (diubahPada.present) {
      map['diubah_pada'] = Variable<int>(diubahPada.value);
    }
    if (pesananId.present) {
      map['pesanan_id'] = Variable<String>(pesananId.value);
    }
    if (mesinId.present) {
      map['mesin_id'] = Variable<String>(mesinId.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (beratG.present) {
      map['berat_g'] = Variable<int>(beratG.value);
    }
    if (isi.present) {
      map['isi'] = Variable<String>(isi.value);
    }
    if (urutanAntrian.present) {
      map['urutan_antrian'] = Variable<int>(urutanAntrian.value);
    }
    if (mulaiRencanaPada.present) {
      map['mulai_rencana_pada'] = Variable<int>(mulaiRencanaPada.value);
    }
    if (selesaiRencanaPada.present) {
      map['selesai_rencana_pada'] = Variable<int>(selesaiRencanaPada.value);
    }
    if (mulaiAktualPada.present) {
      map['mulai_aktual_pada'] = Variable<int>(mulaiAktualPada.value);
    }
    if (selesaiAktualPada.present) {
      map['selesai_aktual_pada'] = Variable<int>(selesaiAktualPada.value);
    }
    if (posisiDarurat.present) {
      map['posisi_darurat'] = Variable<bool>(posisiDarurat.value);
    }
    if (idNotifSelesai.present) {
      map['id_notif_selesai'] = Variable<int>(idNotifSelesai.value);
    }
    if (idNotifPengingat.present) {
      map['id_notif_pengingat'] = Variable<int>(idNotifPengingat.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SiklusCompanion(')
          ..write('id: $id, ')
          ..write('dibuatPada: $dibuatPada, ')
          ..write('diubahPada: $diubahPada, ')
          ..write('pesananId: $pesananId, ')
          ..write('mesinId: $mesinId, ')
          ..write('status: $status, ')
          ..write('beratG: $beratG, ')
          ..write('isi: $isi, ')
          ..write('urutanAntrian: $urutanAntrian, ')
          ..write('mulaiRencanaPada: $mulaiRencanaPada, ')
          ..write('selesaiRencanaPada: $selesaiRencanaPada, ')
          ..write('mulaiAktualPada: $mulaiAktualPada, ')
          ..write('selesaiAktualPada: $selesaiAktualPada, ')
          ..write('posisiDarurat: $posisiDarurat, ')
          ..write('idNotifSelesai: $idNotifSelesai, ')
          ..write('idNotifPengingat: $idNotifPengingat, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PembayaranTable extends Pembayaran
    with TableInfo<$PembayaranTable, PembayaranRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PembayaranTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: uuidBaru,
  );
  static const VerificationMeta _dibuatPadaMeta = const VerificationMeta(
    'dibuatPada',
  );
  @override
  late final GeneratedColumn<int> dibuatPada = GeneratedColumn<int>(
    'dibuat_pada',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: sekarangMs,
  );
  static const VerificationMeta _diubahPadaMeta = const VerificationMeta(
    'diubahPada',
  );
  @override
  late final GeneratedColumn<int> diubahPada = GeneratedColumn<int>(
    'diubah_pada',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: sekarangMs,
  );
  static const VerificationMeta _pesananIdMeta = const VerificationMeta(
    'pesananId',
  );
  @override
  late final GeneratedColumn<String> pesananId = GeneratedColumn<String>(
    'pesanan_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES pesanan (id)',
    ),
  );
  static const VerificationMeta _jenisMeta = const VerificationMeta('jenis');
  @override
  late final GeneratedColumn<String> jenis = GeneratedColumn<String>(
    'jenis',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _metodeMeta = const VerificationMeta('metode');
  @override
  late final GeneratedColumn<String> metode = GeneratedColumn<String>(
    'metode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nominalRpMeta = const VerificationMeta(
    'nominalRp',
  );
  @override
  late final GeneratedColumn<int> nominalRp = GeneratedColumn<int>(
    'nominal_rp',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _diterimaRpMeta = const VerificationMeta(
    'diterimaRp',
  );
  @override
  late final GeneratedColumn<int> diterimaRp = GeneratedColumn<int>(
    'diterima_rp',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _kembalianRpMeta = const VerificationMeta(
    'kembalianRp',
  );
  @override
  late final GeneratedColumn<int> kembalianRp = GeneratedColumn<int>(
    'kembalian_rp',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dibayarPadaMeta = const VerificationMeta(
    'dibayarPada',
  );
  @override
  late final GeneratedColumn<int> dibayarPada = GeneratedColumn<int>(
    'dibayar_pada',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dibatalkanPadaMeta = const VerificationMeta(
    'dibatalkanPada',
  );
  @override
  late final GeneratedColumn<int> dibatalkanPada = GeneratedColumn<int>(
    'dibatalkan_pada',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _alasanBatalMeta = const VerificationMeta(
    'alasanBatal',
  );
  @override
  late final GeneratedColumn<String> alasanBatal = GeneratedColumn<String>(
    'alasan_batal',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    dibuatPada,
    diubahPada,
    pesananId,
    jenis,
    metode,
    nominalRp,
    diterimaRp,
    kembalianRp,
    dibayarPada,
    dibatalkanPada,
    alasanBatal,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pembayaran';
  @override
  VerificationContext validateIntegrity(
    Insertable<PembayaranRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('dibuat_pada')) {
      context.handle(
        _dibuatPadaMeta,
        dibuatPada.isAcceptableOrUnknown(data['dibuat_pada']!, _dibuatPadaMeta),
      );
    }
    if (data.containsKey('diubah_pada')) {
      context.handle(
        _diubahPadaMeta,
        diubahPada.isAcceptableOrUnknown(data['diubah_pada']!, _diubahPadaMeta),
      );
    }
    if (data.containsKey('pesanan_id')) {
      context.handle(
        _pesananIdMeta,
        pesananId.isAcceptableOrUnknown(data['pesanan_id']!, _pesananIdMeta),
      );
    } else if (isInserting) {
      context.missing(_pesananIdMeta);
    }
    if (data.containsKey('jenis')) {
      context.handle(
        _jenisMeta,
        jenis.isAcceptableOrUnknown(data['jenis']!, _jenisMeta),
      );
    } else if (isInserting) {
      context.missing(_jenisMeta);
    }
    if (data.containsKey('metode')) {
      context.handle(
        _metodeMeta,
        metode.isAcceptableOrUnknown(data['metode']!, _metodeMeta),
      );
    } else if (isInserting) {
      context.missing(_metodeMeta);
    }
    if (data.containsKey('nominal_rp')) {
      context.handle(
        _nominalRpMeta,
        nominalRp.isAcceptableOrUnknown(data['nominal_rp']!, _nominalRpMeta),
      );
    } else if (isInserting) {
      context.missing(_nominalRpMeta);
    }
    if (data.containsKey('diterima_rp')) {
      context.handle(
        _diterimaRpMeta,
        diterimaRp.isAcceptableOrUnknown(data['diterima_rp']!, _diterimaRpMeta),
      );
    }
    if (data.containsKey('kembalian_rp')) {
      context.handle(
        _kembalianRpMeta,
        kembalianRp.isAcceptableOrUnknown(
          data['kembalian_rp']!,
          _kembalianRpMeta,
        ),
      );
    }
    if (data.containsKey('dibayar_pada')) {
      context.handle(
        _dibayarPadaMeta,
        dibayarPada.isAcceptableOrUnknown(
          data['dibayar_pada']!,
          _dibayarPadaMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_dibayarPadaMeta);
    }
    if (data.containsKey('dibatalkan_pada')) {
      context.handle(
        _dibatalkanPadaMeta,
        dibatalkanPada.isAcceptableOrUnknown(
          data['dibatalkan_pada']!,
          _dibatalkanPadaMeta,
        ),
      );
    }
    if (data.containsKey('alasan_batal')) {
      context.handle(
        _alasanBatalMeta,
        alasanBatal.isAcceptableOrUnknown(
          data['alasan_batal']!,
          _alasanBatalMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PembayaranRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PembayaranRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      dibuatPada: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}dibuat_pada'],
      )!,
      diubahPada: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}diubah_pada'],
      )!,
      pesananId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pesanan_id'],
      )!,
      jenis: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}jenis'],
      )!,
      metode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}metode'],
      )!,
      nominalRp: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}nominal_rp'],
      )!,
      diterimaRp: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}diterima_rp'],
      ),
      kembalianRp: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}kembalian_rp'],
      ),
      dibayarPada: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}dibayar_pada'],
      )!,
      dibatalkanPada: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}dibatalkan_pada'],
      ),
      alasanBatal: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}alasan_batal'],
      ),
    );
  }

  @override
  $PembayaranTable createAlias(String alias) {
    return $PembayaranTable(attachedDatabase, alias);
  }
}

class PembayaranRow extends DataClass implements Insertable<PembayaranRow> {
  final String id;
  final int dibuatPada;
  final int diubahPada;
  final String pesananId;

  /// `dp` / `lunas` / `pelunasan` / `tambahan` / `pengembalian`.
  final String jenis;

  /// `tunai` / `transfer` / `qris` / `ewallet`.
  final String metode;
  final int nominalRp;
  final int? diterimaRp;
  final int? kembalianRp;
  final int dibayarPada;
  final int? dibatalkanPada;
  final String? alasanBatal;
  const PembayaranRow({
    required this.id,
    required this.dibuatPada,
    required this.diubahPada,
    required this.pesananId,
    required this.jenis,
    required this.metode,
    required this.nominalRp,
    this.diterimaRp,
    this.kembalianRp,
    required this.dibayarPada,
    this.dibatalkanPada,
    this.alasanBatal,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['dibuat_pada'] = Variable<int>(dibuatPada);
    map['diubah_pada'] = Variable<int>(diubahPada);
    map['pesanan_id'] = Variable<String>(pesananId);
    map['jenis'] = Variable<String>(jenis);
    map['metode'] = Variable<String>(metode);
    map['nominal_rp'] = Variable<int>(nominalRp);
    if (!nullToAbsent || diterimaRp != null) {
      map['diterima_rp'] = Variable<int>(diterimaRp);
    }
    if (!nullToAbsent || kembalianRp != null) {
      map['kembalian_rp'] = Variable<int>(kembalianRp);
    }
    map['dibayar_pada'] = Variable<int>(dibayarPada);
    if (!nullToAbsent || dibatalkanPada != null) {
      map['dibatalkan_pada'] = Variable<int>(dibatalkanPada);
    }
    if (!nullToAbsent || alasanBatal != null) {
      map['alasan_batal'] = Variable<String>(alasanBatal);
    }
    return map;
  }

  PembayaranCompanion toCompanion(bool nullToAbsent) {
    return PembayaranCompanion(
      id: Value(id),
      dibuatPada: Value(dibuatPada),
      diubahPada: Value(diubahPada),
      pesananId: Value(pesananId),
      jenis: Value(jenis),
      metode: Value(metode),
      nominalRp: Value(nominalRp),
      diterimaRp: diterimaRp == null && nullToAbsent
          ? const Value.absent()
          : Value(diterimaRp),
      kembalianRp: kembalianRp == null && nullToAbsent
          ? const Value.absent()
          : Value(kembalianRp),
      dibayarPada: Value(dibayarPada),
      dibatalkanPada: dibatalkanPada == null && nullToAbsent
          ? const Value.absent()
          : Value(dibatalkanPada),
      alasanBatal: alasanBatal == null && nullToAbsent
          ? const Value.absent()
          : Value(alasanBatal),
    );
  }

  factory PembayaranRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PembayaranRow(
      id: serializer.fromJson<String>(json['id']),
      dibuatPada: serializer.fromJson<int>(json['dibuatPada']),
      diubahPada: serializer.fromJson<int>(json['diubahPada']),
      pesananId: serializer.fromJson<String>(json['pesananId']),
      jenis: serializer.fromJson<String>(json['jenis']),
      metode: serializer.fromJson<String>(json['metode']),
      nominalRp: serializer.fromJson<int>(json['nominalRp']),
      diterimaRp: serializer.fromJson<int?>(json['diterimaRp']),
      kembalianRp: serializer.fromJson<int?>(json['kembalianRp']),
      dibayarPada: serializer.fromJson<int>(json['dibayarPada']),
      dibatalkanPada: serializer.fromJson<int?>(json['dibatalkanPada']),
      alasanBatal: serializer.fromJson<String?>(json['alasanBatal']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'dibuatPada': serializer.toJson<int>(dibuatPada),
      'diubahPada': serializer.toJson<int>(diubahPada),
      'pesananId': serializer.toJson<String>(pesananId),
      'jenis': serializer.toJson<String>(jenis),
      'metode': serializer.toJson<String>(metode),
      'nominalRp': serializer.toJson<int>(nominalRp),
      'diterimaRp': serializer.toJson<int?>(diterimaRp),
      'kembalianRp': serializer.toJson<int?>(kembalianRp),
      'dibayarPada': serializer.toJson<int>(dibayarPada),
      'dibatalkanPada': serializer.toJson<int?>(dibatalkanPada),
      'alasanBatal': serializer.toJson<String?>(alasanBatal),
    };
  }

  PembayaranRow copyWith({
    String? id,
    int? dibuatPada,
    int? diubahPada,
    String? pesananId,
    String? jenis,
    String? metode,
    int? nominalRp,
    Value<int?> diterimaRp = const Value.absent(),
    Value<int?> kembalianRp = const Value.absent(),
    int? dibayarPada,
    Value<int?> dibatalkanPada = const Value.absent(),
    Value<String?> alasanBatal = const Value.absent(),
  }) => PembayaranRow(
    id: id ?? this.id,
    dibuatPada: dibuatPada ?? this.dibuatPada,
    diubahPada: diubahPada ?? this.diubahPada,
    pesananId: pesananId ?? this.pesananId,
    jenis: jenis ?? this.jenis,
    metode: metode ?? this.metode,
    nominalRp: nominalRp ?? this.nominalRp,
    diterimaRp: diterimaRp.present ? diterimaRp.value : this.diterimaRp,
    kembalianRp: kembalianRp.present ? kembalianRp.value : this.kembalianRp,
    dibayarPada: dibayarPada ?? this.dibayarPada,
    dibatalkanPada: dibatalkanPada.present
        ? dibatalkanPada.value
        : this.dibatalkanPada,
    alasanBatal: alasanBatal.present ? alasanBatal.value : this.alasanBatal,
  );
  PembayaranRow copyWithCompanion(PembayaranCompanion data) {
    return PembayaranRow(
      id: data.id.present ? data.id.value : this.id,
      dibuatPada: data.dibuatPada.present
          ? data.dibuatPada.value
          : this.dibuatPada,
      diubahPada: data.diubahPada.present
          ? data.diubahPada.value
          : this.diubahPada,
      pesananId: data.pesananId.present ? data.pesananId.value : this.pesananId,
      jenis: data.jenis.present ? data.jenis.value : this.jenis,
      metode: data.metode.present ? data.metode.value : this.metode,
      nominalRp: data.nominalRp.present ? data.nominalRp.value : this.nominalRp,
      diterimaRp: data.diterimaRp.present
          ? data.diterimaRp.value
          : this.diterimaRp,
      kembalianRp: data.kembalianRp.present
          ? data.kembalianRp.value
          : this.kembalianRp,
      dibayarPada: data.dibayarPada.present
          ? data.dibayarPada.value
          : this.dibayarPada,
      dibatalkanPada: data.dibatalkanPada.present
          ? data.dibatalkanPada.value
          : this.dibatalkanPada,
      alasanBatal: data.alasanBatal.present
          ? data.alasanBatal.value
          : this.alasanBatal,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PembayaranRow(')
          ..write('id: $id, ')
          ..write('dibuatPada: $dibuatPada, ')
          ..write('diubahPada: $diubahPada, ')
          ..write('pesananId: $pesananId, ')
          ..write('jenis: $jenis, ')
          ..write('metode: $metode, ')
          ..write('nominalRp: $nominalRp, ')
          ..write('diterimaRp: $diterimaRp, ')
          ..write('kembalianRp: $kembalianRp, ')
          ..write('dibayarPada: $dibayarPada, ')
          ..write('dibatalkanPada: $dibatalkanPada, ')
          ..write('alasanBatal: $alasanBatal')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    dibuatPada,
    diubahPada,
    pesananId,
    jenis,
    metode,
    nominalRp,
    diterimaRp,
    kembalianRp,
    dibayarPada,
    dibatalkanPada,
    alasanBatal,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PembayaranRow &&
          other.id == this.id &&
          other.dibuatPada == this.dibuatPada &&
          other.diubahPada == this.diubahPada &&
          other.pesananId == this.pesananId &&
          other.jenis == this.jenis &&
          other.metode == this.metode &&
          other.nominalRp == this.nominalRp &&
          other.diterimaRp == this.diterimaRp &&
          other.kembalianRp == this.kembalianRp &&
          other.dibayarPada == this.dibayarPada &&
          other.dibatalkanPada == this.dibatalkanPada &&
          other.alasanBatal == this.alasanBatal);
}

class PembayaranCompanion extends UpdateCompanion<PembayaranRow> {
  final Value<String> id;
  final Value<int> dibuatPada;
  final Value<int> diubahPada;
  final Value<String> pesananId;
  final Value<String> jenis;
  final Value<String> metode;
  final Value<int> nominalRp;
  final Value<int?> diterimaRp;
  final Value<int?> kembalianRp;
  final Value<int> dibayarPada;
  final Value<int?> dibatalkanPada;
  final Value<String?> alasanBatal;
  final Value<int> rowid;
  const PembayaranCompanion({
    this.id = const Value.absent(),
    this.dibuatPada = const Value.absent(),
    this.diubahPada = const Value.absent(),
    this.pesananId = const Value.absent(),
    this.jenis = const Value.absent(),
    this.metode = const Value.absent(),
    this.nominalRp = const Value.absent(),
    this.diterimaRp = const Value.absent(),
    this.kembalianRp = const Value.absent(),
    this.dibayarPada = const Value.absent(),
    this.dibatalkanPada = const Value.absent(),
    this.alasanBatal = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PembayaranCompanion.insert({
    this.id = const Value.absent(),
    this.dibuatPada = const Value.absent(),
    this.diubahPada = const Value.absent(),
    required String pesananId,
    required String jenis,
    required String metode,
    required int nominalRp,
    this.diterimaRp = const Value.absent(),
    this.kembalianRp = const Value.absent(),
    required int dibayarPada,
    this.dibatalkanPada = const Value.absent(),
    this.alasanBatal = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : pesananId = Value(pesananId),
       jenis = Value(jenis),
       metode = Value(metode),
       nominalRp = Value(nominalRp),
       dibayarPada = Value(dibayarPada);
  static Insertable<PembayaranRow> custom({
    Expression<String>? id,
    Expression<int>? dibuatPada,
    Expression<int>? diubahPada,
    Expression<String>? pesananId,
    Expression<String>? jenis,
    Expression<String>? metode,
    Expression<int>? nominalRp,
    Expression<int>? diterimaRp,
    Expression<int>? kembalianRp,
    Expression<int>? dibayarPada,
    Expression<int>? dibatalkanPada,
    Expression<String>? alasanBatal,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (dibuatPada != null) 'dibuat_pada': dibuatPada,
      if (diubahPada != null) 'diubah_pada': diubahPada,
      if (pesananId != null) 'pesanan_id': pesananId,
      if (jenis != null) 'jenis': jenis,
      if (metode != null) 'metode': metode,
      if (nominalRp != null) 'nominal_rp': nominalRp,
      if (diterimaRp != null) 'diterima_rp': diterimaRp,
      if (kembalianRp != null) 'kembalian_rp': kembalianRp,
      if (dibayarPada != null) 'dibayar_pada': dibayarPada,
      if (dibatalkanPada != null) 'dibatalkan_pada': dibatalkanPada,
      if (alasanBatal != null) 'alasan_batal': alasanBatal,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PembayaranCompanion copyWith({
    Value<String>? id,
    Value<int>? dibuatPada,
    Value<int>? diubahPada,
    Value<String>? pesananId,
    Value<String>? jenis,
    Value<String>? metode,
    Value<int>? nominalRp,
    Value<int?>? diterimaRp,
    Value<int?>? kembalianRp,
    Value<int>? dibayarPada,
    Value<int?>? dibatalkanPada,
    Value<String?>? alasanBatal,
    Value<int>? rowid,
  }) {
    return PembayaranCompanion(
      id: id ?? this.id,
      dibuatPada: dibuatPada ?? this.dibuatPada,
      diubahPada: diubahPada ?? this.diubahPada,
      pesananId: pesananId ?? this.pesananId,
      jenis: jenis ?? this.jenis,
      metode: metode ?? this.metode,
      nominalRp: nominalRp ?? this.nominalRp,
      diterimaRp: diterimaRp ?? this.diterimaRp,
      kembalianRp: kembalianRp ?? this.kembalianRp,
      dibayarPada: dibayarPada ?? this.dibayarPada,
      dibatalkanPada: dibatalkanPada ?? this.dibatalkanPada,
      alasanBatal: alasanBatal ?? this.alasanBatal,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (dibuatPada.present) {
      map['dibuat_pada'] = Variable<int>(dibuatPada.value);
    }
    if (diubahPada.present) {
      map['diubah_pada'] = Variable<int>(diubahPada.value);
    }
    if (pesananId.present) {
      map['pesanan_id'] = Variable<String>(pesananId.value);
    }
    if (jenis.present) {
      map['jenis'] = Variable<String>(jenis.value);
    }
    if (metode.present) {
      map['metode'] = Variable<String>(metode.value);
    }
    if (nominalRp.present) {
      map['nominal_rp'] = Variable<int>(nominalRp.value);
    }
    if (diterimaRp.present) {
      map['diterima_rp'] = Variable<int>(diterimaRp.value);
    }
    if (kembalianRp.present) {
      map['kembalian_rp'] = Variable<int>(kembalianRp.value);
    }
    if (dibayarPada.present) {
      map['dibayar_pada'] = Variable<int>(dibayarPada.value);
    }
    if (dibatalkanPada.present) {
      map['dibatalkan_pada'] = Variable<int>(dibatalkanPada.value);
    }
    if (alasanBatal.present) {
      map['alasan_batal'] = Variable<String>(alasanBatal.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PembayaranCompanion(')
          ..write('id: $id, ')
          ..write('dibuatPada: $dibuatPada, ')
          ..write('diubahPada: $diubahPada, ')
          ..write('pesananId: $pesananId, ')
          ..write('jenis: $jenis, ')
          ..write('metode: $metode, ')
          ..write('nominalRp: $nominalRp, ')
          ..write('diterimaRp: $diterimaRp, ')
          ..write('kembalianRp: $kembalianRp, ')
          ..write('dibayarPada: $dibayarPada, ')
          ..write('dibatalkanPada: $dibatalkanPada, ')
          ..write('alasanBatal: $alasanBatal, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PengeluaranTable extends Pengeluaran
    with TableInfo<$PengeluaranTable, PengeluaranRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PengeluaranTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: uuidBaru,
  );
  static const VerificationMeta _dibuatPadaMeta = const VerificationMeta(
    'dibuatPada',
  );
  @override
  late final GeneratedColumn<int> dibuatPada = GeneratedColumn<int>(
    'dibuat_pada',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: sekarangMs,
  );
  static const VerificationMeta _diubahPadaMeta = const VerificationMeta(
    'diubahPada',
  );
  @override
  late final GeneratedColumn<int> diubahPada = GeneratedColumn<int>(
    'diubah_pada',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: sekarangMs,
  );
  static const VerificationMeta _tanggalMeta = const VerificationMeta(
    'tanggal',
  );
  @override
  late final GeneratedColumn<String> tanggal = GeneratedColumn<String>(
    'tanggal',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kategoriIdMeta = const VerificationMeta(
    'kategoriId',
  );
  @override
  late final GeneratedColumn<String> kategoriId = GeneratedColumn<String>(
    'kategori_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES kategori_pengeluaran (id)',
    ),
  );
  static const VerificationMeta _nominalRpMeta = const VerificationMeta(
    'nominalRp',
  );
  @override
  late final GeneratedColumn<int> nominalRp = GeneratedColumn<int>(
    'nominal_rp',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _catatanMeta = const VerificationMeta(
    'catatan',
  );
  @override
  late final GeneratedColumn<String> catatan = GeneratedColumn<String>(
    'catatan',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dibatalkanPadaMeta = const VerificationMeta(
    'dibatalkanPada',
  );
  @override
  late final GeneratedColumn<int> dibatalkanPada = GeneratedColumn<int>(
    'dibatalkan_pada',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _alasanBatalMeta = const VerificationMeta(
    'alasanBatal',
  );
  @override
  late final GeneratedColumn<String> alasanBatal = GeneratedColumn<String>(
    'alasan_batal',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    dibuatPada,
    diubahPada,
    tanggal,
    kategoriId,
    nominalRp,
    catatan,
    dibatalkanPada,
    alasanBatal,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pengeluaran';
  @override
  VerificationContext validateIntegrity(
    Insertable<PengeluaranRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('dibuat_pada')) {
      context.handle(
        _dibuatPadaMeta,
        dibuatPada.isAcceptableOrUnknown(data['dibuat_pada']!, _dibuatPadaMeta),
      );
    }
    if (data.containsKey('diubah_pada')) {
      context.handle(
        _diubahPadaMeta,
        diubahPada.isAcceptableOrUnknown(data['diubah_pada']!, _diubahPadaMeta),
      );
    }
    if (data.containsKey('tanggal')) {
      context.handle(
        _tanggalMeta,
        tanggal.isAcceptableOrUnknown(data['tanggal']!, _tanggalMeta),
      );
    } else if (isInserting) {
      context.missing(_tanggalMeta);
    }
    if (data.containsKey('kategori_id')) {
      context.handle(
        _kategoriIdMeta,
        kategoriId.isAcceptableOrUnknown(data['kategori_id']!, _kategoriIdMeta),
      );
    } else if (isInserting) {
      context.missing(_kategoriIdMeta);
    }
    if (data.containsKey('nominal_rp')) {
      context.handle(
        _nominalRpMeta,
        nominalRp.isAcceptableOrUnknown(data['nominal_rp']!, _nominalRpMeta),
      );
    } else if (isInserting) {
      context.missing(_nominalRpMeta);
    }
    if (data.containsKey('catatan')) {
      context.handle(
        _catatanMeta,
        catatan.isAcceptableOrUnknown(data['catatan']!, _catatanMeta),
      );
    }
    if (data.containsKey('dibatalkan_pada')) {
      context.handle(
        _dibatalkanPadaMeta,
        dibatalkanPada.isAcceptableOrUnknown(
          data['dibatalkan_pada']!,
          _dibatalkanPadaMeta,
        ),
      );
    }
    if (data.containsKey('alasan_batal')) {
      context.handle(
        _alasanBatalMeta,
        alasanBatal.isAcceptableOrUnknown(
          data['alasan_batal']!,
          _alasanBatalMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PengeluaranRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PengeluaranRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      dibuatPada: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}dibuat_pada'],
      )!,
      diubahPada: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}diubah_pada'],
      )!,
      tanggal: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tanggal'],
      )!,
      kategoriId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kategori_id'],
      )!,
      nominalRp: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}nominal_rp'],
      )!,
      catatan: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}catatan'],
      ),
      dibatalkanPada: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}dibatalkan_pada'],
      ),
      alasanBatal: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}alasan_batal'],
      ),
    );
  }

  @override
  $PengeluaranTable createAlias(String alias) {
    return $PengeluaranTable(attachedDatabase, alias);
  }
}

class PengeluaranRow extends DataClass implements Insertable<PengeluaranRow> {
  final String id;
  final int dibuatPada;
  final int diubahPada;

  /// `YYYY-MM-DD`.
  final String tanggal;
  final String kategoriId;
  final int nominalRp;
  final String? catatan;
  final int? dibatalkanPada;
  final String? alasanBatal;
  const PengeluaranRow({
    required this.id,
    required this.dibuatPada,
    required this.diubahPada,
    required this.tanggal,
    required this.kategoriId,
    required this.nominalRp,
    this.catatan,
    this.dibatalkanPada,
    this.alasanBatal,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['dibuat_pada'] = Variable<int>(dibuatPada);
    map['diubah_pada'] = Variable<int>(diubahPada);
    map['tanggal'] = Variable<String>(tanggal);
    map['kategori_id'] = Variable<String>(kategoriId);
    map['nominal_rp'] = Variable<int>(nominalRp);
    if (!nullToAbsent || catatan != null) {
      map['catatan'] = Variable<String>(catatan);
    }
    if (!nullToAbsent || dibatalkanPada != null) {
      map['dibatalkan_pada'] = Variable<int>(dibatalkanPada);
    }
    if (!nullToAbsent || alasanBatal != null) {
      map['alasan_batal'] = Variable<String>(alasanBatal);
    }
    return map;
  }

  PengeluaranCompanion toCompanion(bool nullToAbsent) {
    return PengeluaranCompanion(
      id: Value(id),
      dibuatPada: Value(dibuatPada),
      diubahPada: Value(diubahPada),
      tanggal: Value(tanggal),
      kategoriId: Value(kategoriId),
      nominalRp: Value(nominalRp),
      catatan: catatan == null && nullToAbsent
          ? const Value.absent()
          : Value(catatan),
      dibatalkanPada: dibatalkanPada == null && nullToAbsent
          ? const Value.absent()
          : Value(dibatalkanPada),
      alasanBatal: alasanBatal == null && nullToAbsent
          ? const Value.absent()
          : Value(alasanBatal),
    );
  }

  factory PengeluaranRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PengeluaranRow(
      id: serializer.fromJson<String>(json['id']),
      dibuatPada: serializer.fromJson<int>(json['dibuatPada']),
      diubahPada: serializer.fromJson<int>(json['diubahPada']),
      tanggal: serializer.fromJson<String>(json['tanggal']),
      kategoriId: serializer.fromJson<String>(json['kategoriId']),
      nominalRp: serializer.fromJson<int>(json['nominalRp']),
      catatan: serializer.fromJson<String?>(json['catatan']),
      dibatalkanPada: serializer.fromJson<int?>(json['dibatalkanPada']),
      alasanBatal: serializer.fromJson<String?>(json['alasanBatal']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'dibuatPada': serializer.toJson<int>(dibuatPada),
      'diubahPada': serializer.toJson<int>(diubahPada),
      'tanggal': serializer.toJson<String>(tanggal),
      'kategoriId': serializer.toJson<String>(kategoriId),
      'nominalRp': serializer.toJson<int>(nominalRp),
      'catatan': serializer.toJson<String?>(catatan),
      'dibatalkanPada': serializer.toJson<int?>(dibatalkanPada),
      'alasanBatal': serializer.toJson<String?>(alasanBatal),
    };
  }

  PengeluaranRow copyWith({
    String? id,
    int? dibuatPada,
    int? diubahPada,
    String? tanggal,
    String? kategoriId,
    int? nominalRp,
    Value<String?> catatan = const Value.absent(),
    Value<int?> dibatalkanPada = const Value.absent(),
    Value<String?> alasanBatal = const Value.absent(),
  }) => PengeluaranRow(
    id: id ?? this.id,
    dibuatPada: dibuatPada ?? this.dibuatPada,
    diubahPada: diubahPada ?? this.diubahPada,
    tanggal: tanggal ?? this.tanggal,
    kategoriId: kategoriId ?? this.kategoriId,
    nominalRp: nominalRp ?? this.nominalRp,
    catatan: catatan.present ? catatan.value : this.catatan,
    dibatalkanPada: dibatalkanPada.present
        ? dibatalkanPada.value
        : this.dibatalkanPada,
    alasanBatal: alasanBatal.present ? alasanBatal.value : this.alasanBatal,
  );
  PengeluaranRow copyWithCompanion(PengeluaranCompanion data) {
    return PengeluaranRow(
      id: data.id.present ? data.id.value : this.id,
      dibuatPada: data.dibuatPada.present
          ? data.dibuatPada.value
          : this.dibuatPada,
      diubahPada: data.diubahPada.present
          ? data.diubahPada.value
          : this.diubahPada,
      tanggal: data.tanggal.present ? data.tanggal.value : this.tanggal,
      kategoriId: data.kategoriId.present
          ? data.kategoriId.value
          : this.kategoriId,
      nominalRp: data.nominalRp.present ? data.nominalRp.value : this.nominalRp,
      catatan: data.catatan.present ? data.catatan.value : this.catatan,
      dibatalkanPada: data.dibatalkanPada.present
          ? data.dibatalkanPada.value
          : this.dibatalkanPada,
      alasanBatal: data.alasanBatal.present
          ? data.alasanBatal.value
          : this.alasanBatal,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PengeluaranRow(')
          ..write('id: $id, ')
          ..write('dibuatPada: $dibuatPada, ')
          ..write('diubahPada: $diubahPada, ')
          ..write('tanggal: $tanggal, ')
          ..write('kategoriId: $kategoriId, ')
          ..write('nominalRp: $nominalRp, ')
          ..write('catatan: $catatan, ')
          ..write('dibatalkanPada: $dibatalkanPada, ')
          ..write('alasanBatal: $alasanBatal')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    dibuatPada,
    diubahPada,
    tanggal,
    kategoriId,
    nominalRp,
    catatan,
    dibatalkanPada,
    alasanBatal,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PengeluaranRow &&
          other.id == this.id &&
          other.dibuatPada == this.dibuatPada &&
          other.diubahPada == this.diubahPada &&
          other.tanggal == this.tanggal &&
          other.kategoriId == this.kategoriId &&
          other.nominalRp == this.nominalRp &&
          other.catatan == this.catatan &&
          other.dibatalkanPada == this.dibatalkanPada &&
          other.alasanBatal == this.alasanBatal);
}

class PengeluaranCompanion extends UpdateCompanion<PengeluaranRow> {
  final Value<String> id;
  final Value<int> dibuatPada;
  final Value<int> diubahPada;
  final Value<String> tanggal;
  final Value<String> kategoriId;
  final Value<int> nominalRp;
  final Value<String?> catatan;
  final Value<int?> dibatalkanPada;
  final Value<String?> alasanBatal;
  final Value<int> rowid;
  const PengeluaranCompanion({
    this.id = const Value.absent(),
    this.dibuatPada = const Value.absent(),
    this.diubahPada = const Value.absent(),
    this.tanggal = const Value.absent(),
    this.kategoriId = const Value.absent(),
    this.nominalRp = const Value.absent(),
    this.catatan = const Value.absent(),
    this.dibatalkanPada = const Value.absent(),
    this.alasanBatal = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PengeluaranCompanion.insert({
    this.id = const Value.absent(),
    this.dibuatPada = const Value.absent(),
    this.diubahPada = const Value.absent(),
    required String tanggal,
    required String kategoriId,
    required int nominalRp,
    this.catatan = const Value.absent(),
    this.dibatalkanPada = const Value.absent(),
    this.alasanBatal = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : tanggal = Value(tanggal),
       kategoriId = Value(kategoriId),
       nominalRp = Value(nominalRp);
  static Insertable<PengeluaranRow> custom({
    Expression<String>? id,
    Expression<int>? dibuatPada,
    Expression<int>? diubahPada,
    Expression<String>? tanggal,
    Expression<String>? kategoriId,
    Expression<int>? nominalRp,
    Expression<String>? catatan,
    Expression<int>? dibatalkanPada,
    Expression<String>? alasanBatal,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (dibuatPada != null) 'dibuat_pada': dibuatPada,
      if (diubahPada != null) 'diubah_pada': diubahPada,
      if (tanggal != null) 'tanggal': tanggal,
      if (kategoriId != null) 'kategori_id': kategoriId,
      if (nominalRp != null) 'nominal_rp': nominalRp,
      if (catatan != null) 'catatan': catatan,
      if (dibatalkanPada != null) 'dibatalkan_pada': dibatalkanPada,
      if (alasanBatal != null) 'alasan_batal': alasanBatal,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PengeluaranCompanion copyWith({
    Value<String>? id,
    Value<int>? dibuatPada,
    Value<int>? diubahPada,
    Value<String>? tanggal,
    Value<String>? kategoriId,
    Value<int>? nominalRp,
    Value<String?>? catatan,
    Value<int?>? dibatalkanPada,
    Value<String?>? alasanBatal,
    Value<int>? rowid,
  }) {
    return PengeluaranCompanion(
      id: id ?? this.id,
      dibuatPada: dibuatPada ?? this.dibuatPada,
      diubahPada: diubahPada ?? this.diubahPada,
      tanggal: tanggal ?? this.tanggal,
      kategoriId: kategoriId ?? this.kategoriId,
      nominalRp: nominalRp ?? this.nominalRp,
      catatan: catatan ?? this.catatan,
      dibatalkanPada: dibatalkanPada ?? this.dibatalkanPada,
      alasanBatal: alasanBatal ?? this.alasanBatal,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (dibuatPada.present) {
      map['dibuat_pada'] = Variable<int>(dibuatPada.value);
    }
    if (diubahPada.present) {
      map['diubah_pada'] = Variable<int>(diubahPada.value);
    }
    if (tanggal.present) {
      map['tanggal'] = Variable<String>(tanggal.value);
    }
    if (kategoriId.present) {
      map['kategori_id'] = Variable<String>(kategoriId.value);
    }
    if (nominalRp.present) {
      map['nominal_rp'] = Variable<int>(nominalRp.value);
    }
    if (catatan.present) {
      map['catatan'] = Variable<String>(catatan.value);
    }
    if (dibatalkanPada.present) {
      map['dibatalkan_pada'] = Variable<int>(dibatalkanPada.value);
    }
    if (alasanBatal.present) {
      map['alasan_batal'] = Variable<String>(alasanBatal.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PengeluaranCompanion(')
          ..write('id: $id, ')
          ..write('dibuatPada: $dibuatPada, ')
          ..write('diubahPada: $diubahPada, ')
          ..write('tanggal: $tanggal, ')
          ..write('kategoriId: $kategoriId, ')
          ..write('nominalRp: $nominalRp, ')
          ..write('catatan: $catatan, ')
          ..write('dibatalkanPada: $dibatalkanPada, ')
          ..write('alasanBatal: $alasanBatal, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TindakLanjutTable extends TindakLanjut
    with TableInfo<$TindakLanjutTable, TindakLanjutRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TindakLanjutTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: uuidBaru,
  );
  static const VerificationMeta _dibuatPadaMeta = const VerificationMeta(
    'dibuatPada',
  );
  @override
  late final GeneratedColumn<int> dibuatPada = GeneratedColumn<int>(
    'dibuat_pada',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: sekarangMs,
  );
  static const VerificationMeta _diubahPadaMeta = const VerificationMeta(
    'diubahPada',
  );
  @override
  late final GeneratedColumn<int> diubahPada = GeneratedColumn<int>(
    'diubah_pada',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: sekarangMs,
  );
  static const VerificationMeta _pesananIdMeta = const VerificationMeta(
    'pesananId',
  );
  @override
  late final GeneratedColumn<String> pesananId = GeneratedColumn<String>(
    'pesanan_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES pesanan (id)',
    ),
  );
  static const VerificationMeta _tanggalPadaMeta = const VerificationMeta(
    'tanggalPada',
  );
  @override
  late final GeneratedColumn<int> tanggalPada = GeneratedColumn<int>(
    'tanggal_pada',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _catatanMeta = const VerificationMeta(
    'catatan',
  );
  @override
  late final GeneratedColumn<String> catatan = GeneratedColumn<String>(
    'catatan',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _janjiAmbilTanggalMeta = const VerificationMeta(
    'janjiAmbilTanggal',
  );
  @override
  late final GeneratedColumn<String> janjiAmbilTanggal =
      GeneratedColumn<String>(
        'janji_ambil_tanggal',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    dibuatPada,
    diubahPada,
    pesananId,
    tanggalPada,
    catatan,
    janjiAmbilTanggal,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'tindak_lanjut';
  @override
  VerificationContext validateIntegrity(
    Insertable<TindakLanjutRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('dibuat_pada')) {
      context.handle(
        _dibuatPadaMeta,
        dibuatPada.isAcceptableOrUnknown(data['dibuat_pada']!, _dibuatPadaMeta),
      );
    }
    if (data.containsKey('diubah_pada')) {
      context.handle(
        _diubahPadaMeta,
        diubahPada.isAcceptableOrUnknown(data['diubah_pada']!, _diubahPadaMeta),
      );
    }
    if (data.containsKey('pesanan_id')) {
      context.handle(
        _pesananIdMeta,
        pesananId.isAcceptableOrUnknown(data['pesanan_id']!, _pesananIdMeta),
      );
    } else if (isInserting) {
      context.missing(_pesananIdMeta);
    }
    if (data.containsKey('tanggal_pada')) {
      context.handle(
        _tanggalPadaMeta,
        tanggalPada.isAcceptableOrUnknown(
          data['tanggal_pada']!,
          _tanggalPadaMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_tanggalPadaMeta);
    }
    if (data.containsKey('catatan')) {
      context.handle(
        _catatanMeta,
        catatan.isAcceptableOrUnknown(data['catatan']!, _catatanMeta),
      );
    }
    if (data.containsKey('janji_ambil_tanggal')) {
      context.handle(
        _janjiAmbilTanggalMeta,
        janjiAmbilTanggal.isAcceptableOrUnknown(
          data['janji_ambil_tanggal']!,
          _janjiAmbilTanggalMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TindakLanjutRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TindakLanjutRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      dibuatPada: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}dibuat_pada'],
      )!,
      diubahPada: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}diubah_pada'],
      )!,
      pesananId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pesanan_id'],
      )!,
      tanggalPada: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}tanggal_pada'],
      )!,
      catatan: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}catatan'],
      ),
      janjiAmbilTanggal: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}janji_ambil_tanggal'],
      ),
    );
  }

  @override
  $TindakLanjutTable createAlias(String alias) {
    return $TindakLanjutTable(attachedDatabase, alias);
  }
}

class TindakLanjutRow extends DataClass implements Insertable<TindakLanjutRow> {
  final String id;
  final int dibuatPada;
  final int diubahPada;
  final String pesananId;
  final int tanggalPada;
  final String? catatan;
  final String? janjiAmbilTanggal;
  const TindakLanjutRow({
    required this.id,
    required this.dibuatPada,
    required this.diubahPada,
    required this.pesananId,
    required this.tanggalPada,
    this.catatan,
    this.janjiAmbilTanggal,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['dibuat_pada'] = Variable<int>(dibuatPada);
    map['diubah_pada'] = Variable<int>(diubahPada);
    map['pesanan_id'] = Variable<String>(pesananId);
    map['tanggal_pada'] = Variable<int>(tanggalPada);
    if (!nullToAbsent || catatan != null) {
      map['catatan'] = Variable<String>(catatan);
    }
    if (!nullToAbsent || janjiAmbilTanggal != null) {
      map['janji_ambil_tanggal'] = Variable<String>(janjiAmbilTanggal);
    }
    return map;
  }

  TindakLanjutCompanion toCompanion(bool nullToAbsent) {
    return TindakLanjutCompanion(
      id: Value(id),
      dibuatPada: Value(dibuatPada),
      diubahPada: Value(diubahPada),
      pesananId: Value(pesananId),
      tanggalPada: Value(tanggalPada),
      catatan: catatan == null && nullToAbsent
          ? const Value.absent()
          : Value(catatan),
      janjiAmbilTanggal: janjiAmbilTanggal == null && nullToAbsent
          ? const Value.absent()
          : Value(janjiAmbilTanggal),
    );
  }

  factory TindakLanjutRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TindakLanjutRow(
      id: serializer.fromJson<String>(json['id']),
      dibuatPada: serializer.fromJson<int>(json['dibuatPada']),
      diubahPada: serializer.fromJson<int>(json['diubahPada']),
      pesananId: serializer.fromJson<String>(json['pesananId']),
      tanggalPada: serializer.fromJson<int>(json['tanggalPada']),
      catatan: serializer.fromJson<String?>(json['catatan']),
      janjiAmbilTanggal: serializer.fromJson<String?>(
        json['janjiAmbilTanggal'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'dibuatPada': serializer.toJson<int>(dibuatPada),
      'diubahPada': serializer.toJson<int>(diubahPada),
      'pesananId': serializer.toJson<String>(pesananId),
      'tanggalPada': serializer.toJson<int>(tanggalPada),
      'catatan': serializer.toJson<String?>(catatan),
      'janjiAmbilTanggal': serializer.toJson<String?>(janjiAmbilTanggal),
    };
  }

  TindakLanjutRow copyWith({
    String? id,
    int? dibuatPada,
    int? diubahPada,
    String? pesananId,
    int? tanggalPada,
    Value<String?> catatan = const Value.absent(),
    Value<String?> janjiAmbilTanggal = const Value.absent(),
  }) => TindakLanjutRow(
    id: id ?? this.id,
    dibuatPada: dibuatPada ?? this.dibuatPada,
    diubahPada: diubahPada ?? this.diubahPada,
    pesananId: pesananId ?? this.pesananId,
    tanggalPada: tanggalPada ?? this.tanggalPada,
    catatan: catatan.present ? catatan.value : this.catatan,
    janjiAmbilTanggal: janjiAmbilTanggal.present
        ? janjiAmbilTanggal.value
        : this.janjiAmbilTanggal,
  );
  TindakLanjutRow copyWithCompanion(TindakLanjutCompanion data) {
    return TindakLanjutRow(
      id: data.id.present ? data.id.value : this.id,
      dibuatPada: data.dibuatPada.present
          ? data.dibuatPada.value
          : this.dibuatPada,
      diubahPada: data.diubahPada.present
          ? data.diubahPada.value
          : this.diubahPada,
      pesananId: data.pesananId.present ? data.pesananId.value : this.pesananId,
      tanggalPada: data.tanggalPada.present
          ? data.tanggalPada.value
          : this.tanggalPada,
      catatan: data.catatan.present ? data.catatan.value : this.catatan,
      janjiAmbilTanggal: data.janjiAmbilTanggal.present
          ? data.janjiAmbilTanggal.value
          : this.janjiAmbilTanggal,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TindakLanjutRow(')
          ..write('id: $id, ')
          ..write('dibuatPada: $dibuatPada, ')
          ..write('diubahPada: $diubahPada, ')
          ..write('pesananId: $pesananId, ')
          ..write('tanggalPada: $tanggalPada, ')
          ..write('catatan: $catatan, ')
          ..write('janjiAmbilTanggal: $janjiAmbilTanggal')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    dibuatPada,
    diubahPada,
    pesananId,
    tanggalPada,
    catatan,
    janjiAmbilTanggal,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TindakLanjutRow &&
          other.id == this.id &&
          other.dibuatPada == this.dibuatPada &&
          other.diubahPada == this.diubahPada &&
          other.pesananId == this.pesananId &&
          other.tanggalPada == this.tanggalPada &&
          other.catatan == this.catatan &&
          other.janjiAmbilTanggal == this.janjiAmbilTanggal);
}

class TindakLanjutCompanion extends UpdateCompanion<TindakLanjutRow> {
  final Value<String> id;
  final Value<int> dibuatPada;
  final Value<int> diubahPada;
  final Value<String> pesananId;
  final Value<int> tanggalPada;
  final Value<String?> catatan;
  final Value<String?> janjiAmbilTanggal;
  final Value<int> rowid;
  const TindakLanjutCompanion({
    this.id = const Value.absent(),
    this.dibuatPada = const Value.absent(),
    this.diubahPada = const Value.absent(),
    this.pesananId = const Value.absent(),
    this.tanggalPada = const Value.absent(),
    this.catatan = const Value.absent(),
    this.janjiAmbilTanggal = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TindakLanjutCompanion.insert({
    this.id = const Value.absent(),
    this.dibuatPada = const Value.absent(),
    this.diubahPada = const Value.absent(),
    required String pesananId,
    required int tanggalPada,
    this.catatan = const Value.absent(),
    this.janjiAmbilTanggal = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : pesananId = Value(pesananId),
       tanggalPada = Value(tanggalPada);
  static Insertable<TindakLanjutRow> custom({
    Expression<String>? id,
    Expression<int>? dibuatPada,
    Expression<int>? diubahPada,
    Expression<String>? pesananId,
    Expression<int>? tanggalPada,
    Expression<String>? catatan,
    Expression<String>? janjiAmbilTanggal,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (dibuatPada != null) 'dibuat_pada': dibuatPada,
      if (diubahPada != null) 'diubah_pada': diubahPada,
      if (pesananId != null) 'pesanan_id': pesananId,
      if (tanggalPada != null) 'tanggal_pada': tanggalPada,
      if (catatan != null) 'catatan': catatan,
      if (janjiAmbilTanggal != null) 'janji_ambil_tanggal': janjiAmbilTanggal,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TindakLanjutCompanion copyWith({
    Value<String>? id,
    Value<int>? dibuatPada,
    Value<int>? diubahPada,
    Value<String>? pesananId,
    Value<int>? tanggalPada,
    Value<String?>? catatan,
    Value<String?>? janjiAmbilTanggal,
    Value<int>? rowid,
  }) {
    return TindakLanjutCompanion(
      id: id ?? this.id,
      dibuatPada: dibuatPada ?? this.dibuatPada,
      diubahPada: diubahPada ?? this.diubahPada,
      pesananId: pesananId ?? this.pesananId,
      tanggalPada: tanggalPada ?? this.tanggalPada,
      catatan: catatan ?? this.catatan,
      janjiAmbilTanggal: janjiAmbilTanggal ?? this.janjiAmbilTanggal,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (dibuatPada.present) {
      map['dibuat_pada'] = Variable<int>(dibuatPada.value);
    }
    if (diubahPada.present) {
      map['diubah_pada'] = Variable<int>(diubahPada.value);
    }
    if (pesananId.present) {
      map['pesanan_id'] = Variable<String>(pesananId.value);
    }
    if (tanggalPada.present) {
      map['tanggal_pada'] = Variable<int>(tanggalPada.value);
    }
    if (catatan.present) {
      map['catatan'] = Variable<String>(catatan.value);
    }
    if (janjiAmbilTanggal.present) {
      map['janji_ambil_tanggal'] = Variable<String>(janjiAmbilTanggal.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TindakLanjutCompanion(')
          ..write('id: $id, ')
          ..write('dibuatPada: $dibuatPada, ')
          ..write('diubahPada: $diubahPada, ')
          ..write('pesananId: $pesananId, ')
          ..write('tanggalPada: $tanggalPada, ')
          ..write('catatan: $catatan, ')
          ..write('janjiAmbilTanggal: $janjiAmbilTanggal, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $RiwayatPesananTable extends RiwayatPesanan
    with TableInfo<$RiwayatPesananTable, RiwayatPesananRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RiwayatPesananTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: uuidBaru,
  );
  static const VerificationMeta _dibuatPadaMeta = const VerificationMeta(
    'dibuatPada',
  );
  @override
  late final GeneratedColumn<int> dibuatPada = GeneratedColumn<int>(
    'dibuat_pada',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: sekarangMs,
  );
  static const VerificationMeta _diubahPadaMeta = const VerificationMeta(
    'diubahPada',
  );
  @override
  late final GeneratedColumn<int> diubahPada = GeneratedColumn<int>(
    'diubah_pada',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: sekarangMs,
  );
  static const VerificationMeta _pesananIdMeta = const VerificationMeta(
    'pesananId',
  );
  @override
  late final GeneratedColumn<String> pesananId = GeneratedColumn<String>(
    'pesanan_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES pesanan (id)',
    ),
  );
  static const VerificationMeta _terjadiPadaMeta = const VerificationMeta(
    'terjadiPada',
  );
  @override
  late final GeneratedColumn<int> terjadiPada = GeneratedColumn<int>(
    'terjadi_pada',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _jenisMeta = const VerificationMeta('jenis');
  @override
  late final GeneratedColumn<String> jenis = GeneratedColumn<String>(
    'jenis',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sebelumMeta = const VerificationMeta(
    'sebelum',
  );
  @override
  late final GeneratedColumn<String> sebelum = GeneratedColumn<String>(
    'sebelum',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sesudahMeta = const VerificationMeta(
    'sesudah',
  );
  @override
  late final GeneratedColumn<String> sesudah = GeneratedColumn<String>(
    'sesudah',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _alasanMeta = const VerificationMeta('alasan');
  @override
  late final GeneratedColumn<String> alasan = GeneratedColumn<String>(
    'alasan',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    dibuatPada,
    diubahPada,
    pesananId,
    terjadiPada,
    jenis,
    sebelum,
    sesudah,
    alasan,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'riwayat_pesanan';
  @override
  VerificationContext validateIntegrity(
    Insertable<RiwayatPesananRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('dibuat_pada')) {
      context.handle(
        _dibuatPadaMeta,
        dibuatPada.isAcceptableOrUnknown(data['dibuat_pada']!, _dibuatPadaMeta),
      );
    }
    if (data.containsKey('diubah_pada')) {
      context.handle(
        _diubahPadaMeta,
        diubahPada.isAcceptableOrUnknown(data['diubah_pada']!, _diubahPadaMeta),
      );
    }
    if (data.containsKey('pesanan_id')) {
      context.handle(
        _pesananIdMeta,
        pesananId.isAcceptableOrUnknown(data['pesanan_id']!, _pesananIdMeta),
      );
    } else if (isInserting) {
      context.missing(_pesananIdMeta);
    }
    if (data.containsKey('terjadi_pada')) {
      context.handle(
        _terjadiPadaMeta,
        terjadiPada.isAcceptableOrUnknown(
          data['terjadi_pada']!,
          _terjadiPadaMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_terjadiPadaMeta);
    }
    if (data.containsKey('jenis')) {
      context.handle(
        _jenisMeta,
        jenis.isAcceptableOrUnknown(data['jenis']!, _jenisMeta),
      );
    } else if (isInserting) {
      context.missing(_jenisMeta);
    }
    if (data.containsKey('sebelum')) {
      context.handle(
        _sebelumMeta,
        sebelum.isAcceptableOrUnknown(data['sebelum']!, _sebelumMeta),
      );
    }
    if (data.containsKey('sesudah')) {
      context.handle(
        _sesudahMeta,
        sesudah.isAcceptableOrUnknown(data['sesudah']!, _sesudahMeta),
      );
    }
    if (data.containsKey('alasan')) {
      context.handle(
        _alasanMeta,
        alasan.isAcceptableOrUnknown(data['alasan']!, _alasanMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RiwayatPesananRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RiwayatPesananRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      dibuatPada: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}dibuat_pada'],
      )!,
      diubahPada: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}diubah_pada'],
      )!,
      pesananId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pesanan_id'],
      )!,
      terjadiPada: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}terjadi_pada'],
      )!,
      jenis: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}jenis'],
      )!,
      sebelum: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sebelum'],
      ),
      sesudah: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sesudah'],
      ),
      alasan: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}alasan'],
      ),
    );
  }

  @override
  $RiwayatPesananTable createAlias(String alias) {
    return $RiwayatPesananTable(attachedDatabase, alias);
  }
}

class RiwayatPesananRow extends DataClass
    implements Insertable<RiwayatPesananRow> {
  final String id;
  final int dibuatPada;
  final int diubahPada;
  final String pesananId;
  final int terjadiPada;
  final String jenis;
  final String? sebelum;
  final String? sesudah;
  final String? alasan;
  const RiwayatPesananRow({
    required this.id,
    required this.dibuatPada,
    required this.diubahPada,
    required this.pesananId,
    required this.terjadiPada,
    required this.jenis,
    this.sebelum,
    this.sesudah,
    this.alasan,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['dibuat_pada'] = Variable<int>(dibuatPada);
    map['diubah_pada'] = Variable<int>(diubahPada);
    map['pesanan_id'] = Variable<String>(pesananId);
    map['terjadi_pada'] = Variable<int>(terjadiPada);
    map['jenis'] = Variable<String>(jenis);
    if (!nullToAbsent || sebelum != null) {
      map['sebelum'] = Variable<String>(sebelum);
    }
    if (!nullToAbsent || sesudah != null) {
      map['sesudah'] = Variable<String>(sesudah);
    }
    if (!nullToAbsent || alasan != null) {
      map['alasan'] = Variable<String>(alasan);
    }
    return map;
  }

  RiwayatPesananCompanion toCompanion(bool nullToAbsent) {
    return RiwayatPesananCompanion(
      id: Value(id),
      dibuatPada: Value(dibuatPada),
      diubahPada: Value(diubahPada),
      pesananId: Value(pesananId),
      terjadiPada: Value(terjadiPada),
      jenis: Value(jenis),
      sebelum: sebelum == null && nullToAbsent
          ? const Value.absent()
          : Value(sebelum),
      sesudah: sesudah == null && nullToAbsent
          ? const Value.absent()
          : Value(sesudah),
      alasan: alasan == null && nullToAbsent
          ? const Value.absent()
          : Value(alasan),
    );
  }

  factory RiwayatPesananRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RiwayatPesananRow(
      id: serializer.fromJson<String>(json['id']),
      dibuatPada: serializer.fromJson<int>(json['dibuatPada']),
      diubahPada: serializer.fromJson<int>(json['diubahPada']),
      pesananId: serializer.fromJson<String>(json['pesananId']),
      terjadiPada: serializer.fromJson<int>(json['terjadiPada']),
      jenis: serializer.fromJson<String>(json['jenis']),
      sebelum: serializer.fromJson<String?>(json['sebelum']),
      sesudah: serializer.fromJson<String?>(json['sesudah']),
      alasan: serializer.fromJson<String?>(json['alasan']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'dibuatPada': serializer.toJson<int>(dibuatPada),
      'diubahPada': serializer.toJson<int>(diubahPada),
      'pesananId': serializer.toJson<String>(pesananId),
      'terjadiPada': serializer.toJson<int>(terjadiPada),
      'jenis': serializer.toJson<String>(jenis),
      'sebelum': serializer.toJson<String?>(sebelum),
      'sesudah': serializer.toJson<String?>(sesudah),
      'alasan': serializer.toJson<String?>(alasan),
    };
  }

  RiwayatPesananRow copyWith({
    String? id,
    int? dibuatPada,
    int? diubahPada,
    String? pesananId,
    int? terjadiPada,
    String? jenis,
    Value<String?> sebelum = const Value.absent(),
    Value<String?> sesudah = const Value.absent(),
    Value<String?> alasan = const Value.absent(),
  }) => RiwayatPesananRow(
    id: id ?? this.id,
    dibuatPada: dibuatPada ?? this.dibuatPada,
    diubahPada: diubahPada ?? this.diubahPada,
    pesananId: pesananId ?? this.pesananId,
    terjadiPada: terjadiPada ?? this.terjadiPada,
    jenis: jenis ?? this.jenis,
    sebelum: sebelum.present ? sebelum.value : this.sebelum,
    sesudah: sesudah.present ? sesudah.value : this.sesudah,
    alasan: alasan.present ? alasan.value : this.alasan,
  );
  RiwayatPesananRow copyWithCompanion(RiwayatPesananCompanion data) {
    return RiwayatPesananRow(
      id: data.id.present ? data.id.value : this.id,
      dibuatPada: data.dibuatPada.present
          ? data.dibuatPada.value
          : this.dibuatPada,
      diubahPada: data.diubahPada.present
          ? data.diubahPada.value
          : this.diubahPada,
      pesananId: data.pesananId.present ? data.pesananId.value : this.pesananId,
      terjadiPada: data.terjadiPada.present
          ? data.terjadiPada.value
          : this.terjadiPada,
      jenis: data.jenis.present ? data.jenis.value : this.jenis,
      sebelum: data.sebelum.present ? data.sebelum.value : this.sebelum,
      sesudah: data.sesudah.present ? data.sesudah.value : this.sesudah,
      alasan: data.alasan.present ? data.alasan.value : this.alasan,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RiwayatPesananRow(')
          ..write('id: $id, ')
          ..write('dibuatPada: $dibuatPada, ')
          ..write('diubahPada: $diubahPada, ')
          ..write('pesananId: $pesananId, ')
          ..write('terjadiPada: $terjadiPada, ')
          ..write('jenis: $jenis, ')
          ..write('sebelum: $sebelum, ')
          ..write('sesudah: $sesudah, ')
          ..write('alasan: $alasan')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    dibuatPada,
    diubahPada,
    pesananId,
    terjadiPada,
    jenis,
    sebelum,
    sesudah,
    alasan,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RiwayatPesananRow &&
          other.id == this.id &&
          other.dibuatPada == this.dibuatPada &&
          other.diubahPada == this.diubahPada &&
          other.pesananId == this.pesananId &&
          other.terjadiPada == this.terjadiPada &&
          other.jenis == this.jenis &&
          other.sebelum == this.sebelum &&
          other.sesudah == this.sesudah &&
          other.alasan == this.alasan);
}

class RiwayatPesananCompanion extends UpdateCompanion<RiwayatPesananRow> {
  final Value<String> id;
  final Value<int> dibuatPada;
  final Value<int> diubahPada;
  final Value<String> pesananId;
  final Value<int> terjadiPada;
  final Value<String> jenis;
  final Value<String?> sebelum;
  final Value<String?> sesudah;
  final Value<String?> alasan;
  final Value<int> rowid;
  const RiwayatPesananCompanion({
    this.id = const Value.absent(),
    this.dibuatPada = const Value.absent(),
    this.diubahPada = const Value.absent(),
    this.pesananId = const Value.absent(),
    this.terjadiPada = const Value.absent(),
    this.jenis = const Value.absent(),
    this.sebelum = const Value.absent(),
    this.sesudah = const Value.absent(),
    this.alasan = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RiwayatPesananCompanion.insert({
    this.id = const Value.absent(),
    this.dibuatPada = const Value.absent(),
    this.diubahPada = const Value.absent(),
    required String pesananId,
    required int terjadiPada,
    required String jenis,
    this.sebelum = const Value.absent(),
    this.sesudah = const Value.absent(),
    this.alasan = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : pesananId = Value(pesananId),
       terjadiPada = Value(terjadiPada),
       jenis = Value(jenis);
  static Insertable<RiwayatPesananRow> custom({
    Expression<String>? id,
    Expression<int>? dibuatPada,
    Expression<int>? diubahPada,
    Expression<String>? pesananId,
    Expression<int>? terjadiPada,
    Expression<String>? jenis,
    Expression<String>? sebelum,
    Expression<String>? sesudah,
    Expression<String>? alasan,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (dibuatPada != null) 'dibuat_pada': dibuatPada,
      if (diubahPada != null) 'diubah_pada': diubahPada,
      if (pesananId != null) 'pesanan_id': pesananId,
      if (terjadiPada != null) 'terjadi_pada': terjadiPada,
      if (jenis != null) 'jenis': jenis,
      if (sebelum != null) 'sebelum': sebelum,
      if (sesudah != null) 'sesudah': sesudah,
      if (alasan != null) 'alasan': alasan,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RiwayatPesananCompanion copyWith({
    Value<String>? id,
    Value<int>? dibuatPada,
    Value<int>? diubahPada,
    Value<String>? pesananId,
    Value<int>? terjadiPada,
    Value<String>? jenis,
    Value<String?>? sebelum,
    Value<String?>? sesudah,
    Value<String?>? alasan,
    Value<int>? rowid,
  }) {
    return RiwayatPesananCompanion(
      id: id ?? this.id,
      dibuatPada: dibuatPada ?? this.dibuatPada,
      diubahPada: diubahPada ?? this.diubahPada,
      pesananId: pesananId ?? this.pesananId,
      terjadiPada: terjadiPada ?? this.terjadiPada,
      jenis: jenis ?? this.jenis,
      sebelum: sebelum ?? this.sebelum,
      sesudah: sesudah ?? this.sesudah,
      alasan: alasan ?? this.alasan,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (dibuatPada.present) {
      map['dibuat_pada'] = Variable<int>(dibuatPada.value);
    }
    if (diubahPada.present) {
      map['diubah_pada'] = Variable<int>(diubahPada.value);
    }
    if (pesananId.present) {
      map['pesanan_id'] = Variable<String>(pesananId.value);
    }
    if (terjadiPada.present) {
      map['terjadi_pada'] = Variable<int>(terjadiPada.value);
    }
    if (jenis.present) {
      map['jenis'] = Variable<String>(jenis.value);
    }
    if (sebelum.present) {
      map['sebelum'] = Variable<String>(sebelum.value);
    }
    if (sesudah.present) {
      map['sesudah'] = Variable<String>(sesudah.value);
    }
    if (alasan.present) {
      map['alasan'] = Variable<String>(alasan.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RiwayatPesananCompanion(')
          ..write('id: $id, ')
          ..write('dibuatPada: $dibuatPada, ')
          ..write('diubahPada: $diubahPada, ')
          ..write('pesananId: $pesananId, ')
          ..write('terjadiPada: $terjadiPada, ')
          ..write('jenis: $jenis, ')
          ..write('sebelum: $sebelum, ')
          ..write('sesudah: $sesudah, ')
          ..write('alasan: $alasan, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $FotoPesananTable extends FotoPesanan
    with TableInfo<$FotoPesananTable, FotoPesananRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FotoPesananTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: uuidBaru,
  );
  static const VerificationMeta _dibuatPadaMeta = const VerificationMeta(
    'dibuatPada',
  );
  @override
  late final GeneratedColumn<int> dibuatPada = GeneratedColumn<int>(
    'dibuat_pada',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: sekarangMs,
  );
  static const VerificationMeta _diubahPadaMeta = const VerificationMeta(
    'diubahPada',
  );
  @override
  late final GeneratedColumn<int> diubahPada = GeneratedColumn<int>(
    'diubah_pada',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: sekarangMs,
  );
  static const VerificationMeta _pesananIdMeta = const VerificationMeta(
    'pesananId',
  );
  @override
  late final GeneratedColumn<String> pesananId = GeneratedColumn<String>(
    'pesanan_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES pesanan (id)',
    ),
  );
  static const VerificationMeta _pathMeta = const VerificationMeta('path');
  @override
  late final GeneratedColumn<String> path = GeneratedColumn<String>(
    'path',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    dibuatPada,
    diubahPada,
    pesananId,
    path,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'foto_pesanan';
  @override
  VerificationContext validateIntegrity(
    Insertable<FotoPesananRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('dibuat_pada')) {
      context.handle(
        _dibuatPadaMeta,
        dibuatPada.isAcceptableOrUnknown(data['dibuat_pada']!, _dibuatPadaMeta),
      );
    }
    if (data.containsKey('diubah_pada')) {
      context.handle(
        _diubahPadaMeta,
        diubahPada.isAcceptableOrUnknown(data['diubah_pada']!, _diubahPadaMeta),
      );
    }
    if (data.containsKey('pesanan_id')) {
      context.handle(
        _pesananIdMeta,
        pesananId.isAcceptableOrUnknown(data['pesanan_id']!, _pesananIdMeta),
      );
    } else if (isInserting) {
      context.missing(_pesananIdMeta);
    }
    if (data.containsKey('path')) {
      context.handle(
        _pathMeta,
        path.isAcceptableOrUnknown(data['path']!, _pathMeta),
      );
    } else if (isInserting) {
      context.missing(_pathMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FotoPesananRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FotoPesananRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      dibuatPada: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}dibuat_pada'],
      )!,
      diubahPada: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}diubah_pada'],
      )!,
      pesananId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pesanan_id'],
      )!,
      path: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}path'],
      )!,
    );
  }

  @override
  $FotoPesananTable createAlias(String alias) {
    return $FotoPesananTable(attachedDatabase, alias);
  }
}

class FotoPesananRow extends DataClass implements Insertable<FotoPesananRow> {
  final String id;
  final int dibuatPada;
  final int diubahPada;
  final String pesananId;
  final String path;
  const FotoPesananRow({
    required this.id,
    required this.dibuatPada,
    required this.diubahPada,
    required this.pesananId,
    required this.path,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['dibuat_pada'] = Variable<int>(dibuatPada);
    map['diubah_pada'] = Variable<int>(diubahPada);
    map['pesanan_id'] = Variable<String>(pesananId);
    map['path'] = Variable<String>(path);
    return map;
  }

  FotoPesananCompanion toCompanion(bool nullToAbsent) {
    return FotoPesananCompanion(
      id: Value(id),
      dibuatPada: Value(dibuatPada),
      diubahPada: Value(diubahPada),
      pesananId: Value(pesananId),
      path: Value(path),
    );
  }

  factory FotoPesananRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FotoPesananRow(
      id: serializer.fromJson<String>(json['id']),
      dibuatPada: serializer.fromJson<int>(json['dibuatPada']),
      diubahPada: serializer.fromJson<int>(json['diubahPada']),
      pesananId: serializer.fromJson<String>(json['pesananId']),
      path: serializer.fromJson<String>(json['path']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'dibuatPada': serializer.toJson<int>(dibuatPada),
      'diubahPada': serializer.toJson<int>(diubahPada),
      'pesananId': serializer.toJson<String>(pesananId),
      'path': serializer.toJson<String>(path),
    };
  }

  FotoPesananRow copyWith({
    String? id,
    int? dibuatPada,
    int? diubahPada,
    String? pesananId,
    String? path,
  }) => FotoPesananRow(
    id: id ?? this.id,
    dibuatPada: dibuatPada ?? this.dibuatPada,
    diubahPada: diubahPada ?? this.diubahPada,
    pesananId: pesananId ?? this.pesananId,
    path: path ?? this.path,
  );
  FotoPesananRow copyWithCompanion(FotoPesananCompanion data) {
    return FotoPesananRow(
      id: data.id.present ? data.id.value : this.id,
      dibuatPada: data.dibuatPada.present
          ? data.dibuatPada.value
          : this.dibuatPada,
      diubahPada: data.diubahPada.present
          ? data.diubahPada.value
          : this.diubahPada,
      pesananId: data.pesananId.present ? data.pesananId.value : this.pesananId,
      path: data.path.present ? data.path.value : this.path,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FotoPesananRow(')
          ..write('id: $id, ')
          ..write('dibuatPada: $dibuatPada, ')
          ..write('diubahPada: $diubahPada, ')
          ..write('pesananId: $pesananId, ')
          ..write('path: $path')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, dibuatPada, diubahPada, pesananId, path);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FotoPesananRow &&
          other.id == this.id &&
          other.dibuatPada == this.dibuatPada &&
          other.diubahPada == this.diubahPada &&
          other.pesananId == this.pesananId &&
          other.path == this.path);
}

class FotoPesananCompanion extends UpdateCompanion<FotoPesananRow> {
  final Value<String> id;
  final Value<int> dibuatPada;
  final Value<int> diubahPada;
  final Value<String> pesananId;
  final Value<String> path;
  final Value<int> rowid;
  const FotoPesananCompanion({
    this.id = const Value.absent(),
    this.dibuatPada = const Value.absent(),
    this.diubahPada = const Value.absent(),
    this.pesananId = const Value.absent(),
    this.path = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FotoPesananCompanion.insert({
    this.id = const Value.absent(),
    this.dibuatPada = const Value.absent(),
    this.diubahPada = const Value.absent(),
    required String pesananId,
    required String path,
    this.rowid = const Value.absent(),
  }) : pesananId = Value(pesananId),
       path = Value(path);
  static Insertable<FotoPesananRow> custom({
    Expression<String>? id,
    Expression<int>? dibuatPada,
    Expression<int>? diubahPada,
    Expression<String>? pesananId,
    Expression<String>? path,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (dibuatPada != null) 'dibuat_pada': dibuatPada,
      if (diubahPada != null) 'diubah_pada': diubahPada,
      if (pesananId != null) 'pesanan_id': pesananId,
      if (path != null) 'path': path,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FotoPesananCompanion copyWith({
    Value<String>? id,
    Value<int>? dibuatPada,
    Value<int>? diubahPada,
    Value<String>? pesananId,
    Value<String>? path,
    Value<int>? rowid,
  }) {
    return FotoPesananCompanion(
      id: id ?? this.id,
      dibuatPada: dibuatPada ?? this.dibuatPada,
      diubahPada: diubahPada ?? this.diubahPada,
      pesananId: pesananId ?? this.pesananId,
      path: path ?? this.path,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (dibuatPada.present) {
      map['dibuat_pada'] = Variable<int>(dibuatPada.value);
    }
    if (diubahPada.present) {
      map['diubah_pada'] = Variable<int>(diubahPada.value);
    }
    if (pesananId.present) {
      map['pesanan_id'] = Variable<String>(pesananId.value);
    }
    if (path.present) {
      map['path'] = Variable<String>(path.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FotoPesananCompanion(')
          ..write('id: $id, ')
          ..write('dibuatPada: $dibuatPada, ')
          ..write('diubahPada: $diubahPada, ')
          ..write('pesananId: $pesananId, ')
          ..write('path: $path, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PenghitungNotaTable extends PenghitungNota
    with TableInfo<$PenghitungNotaTable, PenghitungNotaRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PenghitungNotaTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _dibuatPadaMeta = const VerificationMeta(
    'dibuatPada',
  );
  @override
  late final GeneratedColumn<int> dibuatPada = GeneratedColumn<int>(
    'dibuat_pada',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: sekarangMs,
  );
  static const VerificationMeta _diubahPadaMeta = const VerificationMeta(
    'diubahPada',
  );
  @override
  late final GeneratedColumn<int> diubahPada = GeneratedColumn<int>(
    'diubah_pada',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: sekarangMs,
  );
  static const VerificationMeta _tanggalMeta = const VerificationMeta(
    'tanggal',
  );
  @override
  late final GeneratedColumn<String> tanggal = GeneratedColumn<String>(
    'tanggal',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _terakhirMeta = const VerificationMeta(
    'terakhir',
  );
  @override
  late final GeneratedColumn<int> terakhir = GeneratedColumn<int>(
    'terakhir',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    dibuatPada,
    diubahPada,
    tanggal,
    terakhir,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'penghitung_nota';
  @override
  VerificationContext validateIntegrity(
    Insertable<PenghitungNotaRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('dibuat_pada')) {
      context.handle(
        _dibuatPadaMeta,
        dibuatPada.isAcceptableOrUnknown(data['dibuat_pada']!, _dibuatPadaMeta),
      );
    }
    if (data.containsKey('diubah_pada')) {
      context.handle(
        _diubahPadaMeta,
        diubahPada.isAcceptableOrUnknown(data['diubah_pada']!, _diubahPadaMeta),
      );
    }
    if (data.containsKey('tanggal')) {
      context.handle(
        _tanggalMeta,
        tanggal.isAcceptableOrUnknown(data['tanggal']!, _tanggalMeta),
      );
    } else if (isInserting) {
      context.missing(_tanggalMeta);
    }
    if (data.containsKey('terakhir')) {
      context.handle(
        _terakhirMeta,
        terakhir.isAcceptableOrUnknown(data['terakhir']!, _terakhirMeta),
      );
    } else if (isInserting) {
      context.missing(_terakhirMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {tanggal};
  @override
  PenghitungNotaRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PenghitungNotaRow(
      dibuatPada: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}dibuat_pada'],
      )!,
      diubahPada: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}diubah_pada'],
      )!,
      tanggal: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tanggal'],
      )!,
      terakhir: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}terakhir'],
      )!,
    );
  }

  @override
  $PenghitungNotaTable createAlias(String alias) {
    return $PenghitungNotaTable(attachedDatabase, alias);
  }
}

class PenghitungNotaRow extends DataClass
    implements Insertable<PenghitungNotaRow> {
  final int dibuatPada;
  final int diubahPada;

  /// `YYYY-MM-DD`.
  final String tanggal;
  final int terakhir;
  const PenghitungNotaRow({
    required this.dibuatPada,
    required this.diubahPada,
    required this.tanggal,
    required this.terakhir,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['dibuat_pada'] = Variable<int>(dibuatPada);
    map['diubah_pada'] = Variable<int>(diubahPada);
    map['tanggal'] = Variable<String>(tanggal);
    map['terakhir'] = Variable<int>(terakhir);
    return map;
  }

  PenghitungNotaCompanion toCompanion(bool nullToAbsent) {
    return PenghitungNotaCompanion(
      dibuatPada: Value(dibuatPada),
      diubahPada: Value(diubahPada),
      tanggal: Value(tanggal),
      terakhir: Value(terakhir),
    );
  }

  factory PenghitungNotaRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PenghitungNotaRow(
      dibuatPada: serializer.fromJson<int>(json['dibuatPada']),
      diubahPada: serializer.fromJson<int>(json['diubahPada']),
      tanggal: serializer.fromJson<String>(json['tanggal']),
      terakhir: serializer.fromJson<int>(json['terakhir']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'dibuatPada': serializer.toJson<int>(dibuatPada),
      'diubahPada': serializer.toJson<int>(diubahPada),
      'tanggal': serializer.toJson<String>(tanggal),
      'terakhir': serializer.toJson<int>(terakhir),
    };
  }

  PenghitungNotaRow copyWith({
    int? dibuatPada,
    int? diubahPada,
    String? tanggal,
    int? terakhir,
  }) => PenghitungNotaRow(
    dibuatPada: dibuatPada ?? this.dibuatPada,
    diubahPada: diubahPada ?? this.diubahPada,
    tanggal: tanggal ?? this.tanggal,
    terakhir: terakhir ?? this.terakhir,
  );
  PenghitungNotaRow copyWithCompanion(PenghitungNotaCompanion data) {
    return PenghitungNotaRow(
      dibuatPada: data.dibuatPada.present
          ? data.dibuatPada.value
          : this.dibuatPada,
      diubahPada: data.diubahPada.present
          ? data.diubahPada.value
          : this.diubahPada,
      tanggal: data.tanggal.present ? data.tanggal.value : this.tanggal,
      terakhir: data.terakhir.present ? data.terakhir.value : this.terakhir,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PenghitungNotaRow(')
          ..write('dibuatPada: $dibuatPada, ')
          ..write('diubahPada: $diubahPada, ')
          ..write('tanggal: $tanggal, ')
          ..write('terakhir: $terakhir')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(dibuatPada, diubahPada, tanggal, terakhir);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PenghitungNotaRow &&
          other.dibuatPada == this.dibuatPada &&
          other.diubahPada == this.diubahPada &&
          other.tanggal == this.tanggal &&
          other.terakhir == this.terakhir);
}

class PenghitungNotaCompanion extends UpdateCompanion<PenghitungNotaRow> {
  final Value<int> dibuatPada;
  final Value<int> diubahPada;
  final Value<String> tanggal;
  final Value<int> terakhir;
  final Value<int> rowid;
  const PenghitungNotaCompanion({
    this.dibuatPada = const Value.absent(),
    this.diubahPada = const Value.absent(),
    this.tanggal = const Value.absent(),
    this.terakhir = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PenghitungNotaCompanion.insert({
    this.dibuatPada = const Value.absent(),
    this.diubahPada = const Value.absent(),
    required String tanggal,
    required int terakhir,
    this.rowid = const Value.absent(),
  }) : tanggal = Value(tanggal),
       terakhir = Value(terakhir);
  static Insertable<PenghitungNotaRow> custom({
    Expression<int>? dibuatPada,
    Expression<int>? diubahPada,
    Expression<String>? tanggal,
    Expression<int>? terakhir,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (dibuatPada != null) 'dibuat_pada': dibuatPada,
      if (diubahPada != null) 'diubah_pada': diubahPada,
      if (tanggal != null) 'tanggal': tanggal,
      if (terakhir != null) 'terakhir': terakhir,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PenghitungNotaCompanion copyWith({
    Value<int>? dibuatPada,
    Value<int>? diubahPada,
    Value<String>? tanggal,
    Value<int>? terakhir,
    Value<int>? rowid,
  }) {
    return PenghitungNotaCompanion(
      dibuatPada: dibuatPada ?? this.dibuatPada,
      diubahPada: diubahPada ?? this.diubahPada,
      tanggal: tanggal ?? this.tanggal,
      terakhir: terakhir ?? this.terakhir,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (dibuatPada.present) {
      map['dibuat_pada'] = Variable<int>(dibuatPada.value);
    }
    if (diubahPada.present) {
      map['diubah_pada'] = Variable<int>(diubahPada.value);
    }
    if (tanggal.present) {
      map['tanggal'] = Variable<String>(tanggal.value);
    }
    if (terakhir.present) {
      map['terakhir'] = Variable<int>(terakhir.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PenghitungNotaCompanion(')
          ..write('dibuatPada: $dibuatPada, ')
          ..write('diubahPada: $diubahPada, ')
          ..write('tanggal: $tanggal, ')
          ..write('terakhir: $terakhir, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LisensiTable extends Lisensi with TableInfo<$LisensiTable, LisensiRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LisensiTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _dibuatPadaMeta = const VerificationMeta(
    'dibuatPada',
  );
  @override
  late final GeneratedColumn<int> dibuatPada = GeneratedColumn<int>(
    'dibuat_pada',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: sekarangMs,
  );
  static const VerificationMeta _diubahPadaMeta = const VerificationMeta(
    'diubahPada',
  );
  @override
  late final GeneratedColumn<int> diubahPada = GeneratedColumn<int>(
    'diubah_pada',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: sekarangMs,
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('utama'),
  );
  static const VerificationMeta _noLisensiMeta = const VerificationMeta(
    'noLisensi',
  );
  @override
  late final GeneratedColumn<String> noLisensi = GeneratedColumn<String>(
    'no_lisensi',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _emailMeta = const VerificationMeta('email');
  @override
  late final GeneratedColumn<String> email = GeneratedColumn<String>(
    'email',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _idPerangkatMeta = const VerificationMeta(
    'idPerangkat',
  );
  @override
  late final GeneratedColumn<String> idPerangkat = GeneratedColumn<String>(
    'id_perangkat',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kodeAktivasiMeta = const VerificationMeta(
    'kodeAktivasi',
  );
  @override
  late final GeneratedColumn<String> kodeAktivasi = GeneratedColumn<String>(
    'kode_aktivasi',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _versiMayorMeta = const VerificationMeta(
    'versiMayor',
  );
  @override
  late final GeneratedColumn<int> versiMayor = GeneratedColumn<int>(
    'versi_mayor',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _diaktifkanPadaMeta = const VerificationMeta(
    'diaktifkanPada',
  );
  @override
  late final GeneratedColumn<int> diaktifkanPada = GeneratedColumn<int>(
    'diaktifkan_pada',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    dibuatPada,
    diubahPada,
    id,
    noLisensi,
    email,
    idPerangkat,
    kodeAktivasi,
    versiMayor,
    diaktifkanPada,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'lisensi';
  @override
  VerificationContext validateIntegrity(
    Insertable<LisensiRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('dibuat_pada')) {
      context.handle(
        _dibuatPadaMeta,
        dibuatPada.isAcceptableOrUnknown(data['dibuat_pada']!, _dibuatPadaMeta),
      );
    }
    if (data.containsKey('diubah_pada')) {
      context.handle(
        _diubahPadaMeta,
        diubahPada.isAcceptableOrUnknown(data['diubah_pada']!, _diubahPadaMeta),
      );
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('no_lisensi')) {
      context.handle(
        _noLisensiMeta,
        noLisensi.isAcceptableOrUnknown(data['no_lisensi']!, _noLisensiMeta),
      );
    } else if (isInserting) {
      context.missing(_noLisensiMeta);
    }
    if (data.containsKey('email')) {
      context.handle(
        _emailMeta,
        email.isAcceptableOrUnknown(data['email']!, _emailMeta),
      );
    }
    if (data.containsKey('id_perangkat')) {
      context.handle(
        _idPerangkatMeta,
        idPerangkat.isAcceptableOrUnknown(
          data['id_perangkat']!,
          _idPerangkatMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_idPerangkatMeta);
    }
    if (data.containsKey('kode_aktivasi')) {
      context.handle(
        _kodeAktivasiMeta,
        kodeAktivasi.isAcceptableOrUnknown(
          data['kode_aktivasi']!,
          _kodeAktivasiMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_kodeAktivasiMeta);
    }
    if (data.containsKey('versi_mayor')) {
      context.handle(
        _versiMayorMeta,
        versiMayor.isAcceptableOrUnknown(data['versi_mayor']!, _versiMayorMeta),
      );
    } else if (isInserting) {
      context.missing(_versiMayorMeta);
    }
    if (data.containsKey('diaktifkan_pada')) {
      context.handle(
        _diaktifkanPadaMeta,
        diaktifkanPada.isAcceptableOrUnknown(
          data['diaktifkan_pada']!,
          _diaktifkanPadaMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_diaktifkanPadaMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LisensiRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LisensiRow(
      dibuatPada: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}dibuat_pada'],
      )!,
      diubahPada: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}diubah_pada'],
      )!,
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      noLisensi: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}no_lisensi'],
      )!,
      email: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}email'],
      ),
      idPerangkat: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id_perangkat'],
      )!,
      kodeAktivasi: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kode_aktivasi'],
      )!,
      versiMayor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}versi_mayor'],
      )!,
      diaktifkanPada: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}diaktifkan_pada'],
      )!,
    );
  }

  @override
  $LisensiTable createAlias(String alias) {
    return $LisensiTable(attachedDatabase, alias);
  }
}

class LisensiRow extends DataClass implements Insertable<LisensiRow> {
  final int dibuatPada;
  final int diubahPada;
  final String id;
  final String noLisensi;
  final String? email;
  final String idPerangkat;
  final String kodeAktivasi;
  final int versiMayor;
  final int diaktifkanPada;
  const LisensiRow({
    required this.dibuatPada,
    required this.diubahPada,
    required this.id,
    required this.noLisensi,
    this.email,
    required this.idPerangkat,
    required this.kodeAktivasi,
    required this.versiMayor,
    required this.diaktifkanPada,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['dibuat_pada'] = Variable<int>(dibuatPada);
    map['diubah_pada'] = Variable<int>(diubahPada);
    map['id'] = Variable<String>(id);
    map['no_lisensi'] = Variable<String>(noLisensi);
    if (!nullToAbsent || email != null) {
      map['email'] = Variable<String>(email);
    }
    map['id_perangkat'] = Variable<String>(idPerangkat);
    map['kode_aktivasi'] = Variable<String>(kodeAktivasi);
    map['versi_mayor'] = Variable<int>(versiMayor);
    map['diaktifkan_pada'] = Variable<int>(diaktifkanPada);
    return map;
  }

  LisensiCompanion toCompanion(bool nullToAbsent) {
    return LisensiCompanion(
      dibuatPada: Value(dibuatPada),
      diubahPada: Value(diubahPada),
      id: Value(id),
      noLisensi: Value(noLisensi),
      email: email == null && nullToAbsent
          ? const Value.absent()
          : Value(email),
      idPerangkat: Value(idPerangkat),
      kodeAktivasi: Value(kodeAktivasi),
      versiMayor: Value(versiMayor),
      diaktifkanPada: Value(diaktifkanPada),
    );
  }

  factory LisensiRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LisensiRow(
      dibuatPada: serializer.fromJson<int>(json['dibuatPada']),
      diubahPada: serializer.fromJson<int>(json['diubahPada']),
      id: serializer.fromJson<String>(json['id']),
      noLisensi: serializer.fromJson<String>(json['noLisensi']),
      email: serializer.fromJson<String?>(json['email']),
      idPerangkat: serializer.fromJson<String>(json['idPerangkat']),
      kodeAktivasi: serializer.fromJson<String>(json['kodeAktivasi']),
      versiMayor: serializer.fromJson<int>(json['versiMayor']),
      diaktifkanPada: serializer.fromJson<int>(json['diaktifkanPada']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'dibuatPada': serializer.toJson<int>(dibuatPada),
      'diubahPada': serializer.toJson<int>(diubahPada),
      'id': serializer.toJson<String>(id),
      'noLisensi': serializer.toJson<String>(noLisensi),
      'email': serializer.toJson<String?>(email),
      'idPerangkat': serializer.toJson<String>(idPerangkat),
      'kodeAktivasi': serializer.toJson<String>(kodeAktivasi),
      'versiMayor': serializer.toJson<int>(versiMayor),
      'diaktifkanPada': serializer.toJson<int>(diaktifkanPada),
    };
  }

  LisensiRow copyWith({
    int? dibuatPada,
    int? diubahPada,
    String? id,
    String? noLisensi,
    Value<String?> email = const Value.absent(),
    String? idPerangkat,
    String? kodeAktivasi,
    int? versiMayor,
    int? diaktifkanPada,
  }) => LisensiRow(
    dibuatPada: dibuatPada ?? this.dibuatPada,
    diubahPada: diubahPada ?? this.diubahPada,
    id: id ?? this.id,
    noLisensi: noLisensi ?? this.noLisensi,
    email: email.present ? email.value : this.email,
    idPerangkat: idPerangkat ?? this.idPerangkat,
    kodeAktivasi: kodeAktivasi ?? this.kodeAktivasi,
    versiMayor: versiMayor ?? this.versiMayor,
    diaktifkanPada: diaktifkanPada ?? this.diaktifkanPada,
  );
  LisensiRow copyWithCompanion(LisensiCompanion data) {
    return LisensiRow(
      dibuatPada: data.dibuatPada.present
          ? data.dibuatPada.value
          : this.dibuatPada,
      diubahPada: data.diubahPada.present
          ? data.diubahPada.value
          : this.diubahPada,
      id: data.id.present ? data.id.value : this.id,
      noLisensi: data.noLisensi.present ? data.noLisensi.value : this.noLisensi,
      email: data.email.present ? data.email.value : this.email,
      idPerangkat: data.idPerangkat.present
          ? data.idPerangkat.value
          : this.idPerangkat,
      kodeAktivasi: data.kodeAktivasi.present
          ? data.kodeAktivasi.value
          : this.kodeAktivasi,
      versiMayor: data.versiMayor.present
          ? data.versiMayor.value
          : this.versiMayor,
      diaktifkanPada: data.diaktifkanPada.present
          ? data.diaktifkanPada.value
          : this.diaktifkanPada,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LisensiRow(')
          ..write('dibuatPada: $dibuatPada, ')
          ..write('diubahPada: $diubahPada, ')
          ..write('id: $id, ')
          ..write('noLisensi: $noLisensi, ')
          ..write('email: $email, ')
          ..write('idPerangkat: $idPerangkat, ')
          ..write('kodeAktivasi: $kodeAktivasi, ')
          ..write('versiMayor: $versiMayor, ')
          ..write('diaktifkanPada: $diaktifkanPada')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    dibuatPada,
    diubahPada,
    id,
    noLisensi,
    email,
    idPerangkat,
    kodeAktivasi,
    versiMayor,
    diaktifkanPada,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LisensiRow &&
          other.dibuatPada == this.dibuatPada &&
          other.diubahPada == this.diubahPada &&
          other.id == this.id &&
          other.noLisensi == this.noLisensi &&
          other.email == this.email &&
          other.idPerangkat == this.idPerangkat &&
          other.kodeAktivasi == this.kodeAktivasi &&
          other.versiMayor == this.versiMayor &&
          other.diaktifkanPada == this.diaktifkanPada);
}

class LisensiCompanion extends UpdateCompanion<LisensiRow> {
  final Value<int> dibuatPada;
  final Value<int> diubahPada;
  final Value<String> id;
  final Value<String> noLisensi;
  final Value<String?> email;
  final Value<String> idPerangkat;
  final Value<String> kodeAktivasi;
  final Value<int> versiMayor;
  final Value<int> diaktifkanPada;
  final Value<int> rowid;
  const LisensiCompanion({
    this.dibuatPada = const Value.absent(),
    this.diubahPada = const Value.absent(),
    this.id = const Value.absent(),
    this.noLisensi = const Value.absent(),
    this.email = const Value.absent(),
    this.idPerangkat = const Value.absent(),
    this.kodeAktivasi = const Value.absent(),
    this.versiMayor = const Value.absent(),
    this.diaktifkanPada = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LisensiCompanion.insert({
    this.dibuatPada = const Value.absent(),
    this.diubahPada = const Value.absent(),
    this.id = const Value.absent(),
    required String noLisensi,
    this.email = const Value.absent(),
    required String idPerangkat,
    required String kodeAktivasi,
    required int versiMayor,
    required int diaktifkanPada,
    this.rowid = const Value.absent(),
  }) : noLisensi = Value(noLisensi),
       idPerangkat = Value(idPerangkat),
       kodeAktivasi = Value(kodeAktivasi),
       versiMayor = Value(versiMayor),
       diaktifkanPada = Value(diaktifkanPada);
  static Insertable<LisensiRow> custom({
    Expression<int>? dibuatPada,
    Expression<int>? diubahPada,
    Expression<String>? id,
    Expression<String>? noLisensi,
    Expression<String>? email,
    Expression<String>? idPerangkat,
    Expression<String>? kodeAktivasi,
    Expression<int>? versiMayor,
    Expression<int>? diaktifkanPada,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (dibuatPada != null) 'dibuat_pada': dibuatPada,
      if (diubahPada != null) 'diubah_pada': diubahPada,
      if (id != null) 'id': id,
      if (noLisensi != null) 'no_lisensi': noLisensi,
      if (email != null) 'email': email,
      if (idPerangkat != null) 'id_perangkat': idPerangkat,
      if (kodeAktivasi != null) 'kode_aktivasi': kodeAktivasi,
      if (versiMayor != null) 'versi_mayor': versiMayor,
      if (diaktifkanPada != null) 'diaktifkan_pada': diaktifkanPada,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LisensiCompanion copyWith({
    Value<int>? dibuatPada,
    Value<int>? diubahPada,
    Value<String>? id,
    Value<String>? noLisensi,
    Value<String?>? email,
    Value<String>? idPerangkat,
    Value<String>? kodeAktivasi,
    Value<int>? versiMayor,
    Value<int>? diaktifkanPada,
    Value<int>? rowid,
  }) {
    return LisensiCompanion(
      dibuatPada: dibuatPada ?? this.dibuatPada,
      diubahPada: diubahPada ?? this.diubahPada,
      id: id ?? this.id,
      noLisensi: noLisensi ?? this.noLisensi,
      email: email ?? this.email,
      idPerangkat: idPerangkat ?? this.idPerangkat,
      kodeAktivasi: kodeAktivasi ?? this.kodeAktivasi,
      versiMayor: versiMayor ?? this.versiMayor,
      diaktifkanPada: diaktifkanPada ?? this.diaktifkanPada,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (dibuatPada.present) {
      map['dibuat_pada'] = Variable<int>(dibuatPada.value);
    }
    if (diubahPada.present) {
      map['diubah_pada'] = Variable<int>(diubahPada.value);
    }
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (noLisensi.present) {
      map['no_lisensi'] = Variable<String>(noLisensi.value);
    }
    if (email.present) {
      map['email'] = Variable<String>(email.value);
    }
    if (idPerangkat.present) {
      map['id_perangkat'] = Variable<String>(idPerangkat.value);
    }
    if (kodeAktivasi.present) {
      map['kode_aktivasi'] = Variable<String>(kodeAktivasi.value);
    }
    if (versiMayor.present) {
      map['versi_mayor'] = Variable<int>(versiMayor.value);
    }
    if (diaktifkanPada.present) {
      map['diaktifkan_pada'] = Variable<int>(diaktifkanPada.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LisensiCompanion(')
          ..write('dibuatPada: $dibuatPada, ')
          ..write('diubahPada: $diubahPada, ')
          ..write('id: $id, ')
          ..write('noLisensi: $noLisensi, ')
          ..write('email: $email, ')
          ..write('idPerangkat: $idPerangkat, ')
          ..write('kodeAktivasi: $kodeAktivasi, ')
          ..write('versiMayor: $versiMayor, ')
          ..write('diaktifkanPada: $diaktifkanPada, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PrinterTable extends Printer with TableInfo<$PrinterTable, PrinterRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PrinterTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _dibuatPadaMeta = const VerificationMeta(
    'dibuatPada',
  );
  @override
  late final GeneratedColumn<int> dibuatPada = GeneratedColumn<int>(
    'dibuat_pada',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: sekarangMs,
  );
  static const VerificationMeta _diubahPadaMeta = const VerificationMeta(
    'diubahPada',
  );
  @override
  late final GeneratedColumn<int> diubahPada = GeneratedColumn<int>(
    'diubah_pada',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: sekarangMs,
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('utama'),
  );
  static const VerificationMeta _namaMeta = const VerificationMeta('nama');
  @override
  late final GeneratedColumn<String> nama = GeneratedColumn<String>(
    'nama',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _alamatMacMeta = const VerificationMeta(
    'alamatMac',
  );
  @override
  late final GeneratedColumn<String> alamatMac = GeneratedColumn<String>(
    'alamat_mac',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lebarMmMeta = const VerificationMeta(
    'lebarMm',
  );
  @override
  late final GeneratedColumn<int> lebarMm = GeneratedColumn<int>(
    'lebar_mm',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(58),
  );
  @override
  List<GeneratedColumn> get $columns => [
    dibuatPada,
    diubahPada,
    id,
    nama,
    alamatMac,
    lebarMm,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'printer';
  @override
  VerificationContext validateIntegrity(
    Insertable<PrinterRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('dibuat_pada')) {
      context.handle(
        _dibuatPadaMeta,
        dibuatPada.isAcceptableOrUnknown(data['dibuat_pada']!, _dibuatPadaMeta),
      );
    }
    if (data.containsKey('diubah_pada')) {
      context.handle(
        _diubahPadaMeta,
        diubahPada.isAcceptableOrUnknown(data['diubah_pada']!, _diubahPadaMeta),
      );
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('nama')) {
      context.handle(
        _namaMeta,
        nama.isAcceptableOrUnknown(data['nama']!, _namaMeta),
      );
    } else if (isInserting) {
      context.missing(_namaMeta);
    }
    if (data.containsKey('alamat_mac')) {
      context.handle(
        _alamatMacMeta,
        alamatMac.isAcceptableOrUnknown(data['alamat_mac']!, _alamatMacMeta),
      );
    } else if (isInserting) {
      context.missing(_alamatMacMeta);
    }
    if (data.containsKey('lebar_mm')) {
      context.handle(
        _lebarMmMeta,
        lebarMm.isAcceptableOrUnknown(data['lebar_mm']!, _lebarMmMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PrinterRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PrinterRow(
      dibuatPada: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}dibuat_pada'],
      )!,
      diubahPada: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}diubah_pada'],
      )!,
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      nama: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nama'],
      )!,
      alamatMac: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}alamat_mac'],
      )!,
      lebarMm: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}lebar_mm'],
      )!,
    );
  }

  @override
  $PrinterTable createAlias(String alias) {
    return $PrinterTable(attachedDatabase, alias);
  }
}

class PrinterRow extends DataClass implements Insertable<PrinterRow> {
  final int dibuatPada;
  final int diubahPada;
  final String id;
  final String nama;
  final String alamatMac;
  final int lebarMm;
  const PrinterRow({
    required this.dibuatPada,
    required this.diubahPada,
    required this.id,
    required this.nama,
    required this.alamatMac,
    required this.lebarMm,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['dibuat_pada'] = Variable<int>(dibuatPada);
    map['diubah_pada'] = Variable<int>(diubahPada);
    map['id'] = Variable<String>(id);
    map['nama'] = Variable<String>(nama);
    map['alamat_mac'] = Variable<String>(alamatMac);
    map['lebar_mm'] = Variable<int>(lebarMm);
    return map;
  }

  PrinterCompanion toCompanion(bool nullToAbsent) {
    return PrinterCompanion(
      dibuatPada: Value(dibuatPada),
      diubahPada: Value(diubahPada),
      id: Value(id),
      nama: Value(nama),
      alamatMac: Value(alamatMac),
      lebarMm: Value(lebarMm),
    );
  }

  factory PrinterRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PrinterRow(
      dibuatPada: serializer.fromJson<int>(json['dibuatPada']),
      diubahPada: serializer.fromJson<int>(json['diubahPada']),
      id: serializer.fromJson<String>(json['id']),
      nama: serializer.fromJson<String>(json['nama']),
      alamatMac: serializer.fromJson<String>(json['alamatMac']),
      lebarMm: serializer.fromJson<int>(json['lebarMm']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'dibuatPada': serializer.toJson<int>(dibuatPada),
      'diubahPada': serializer.toJson<int>(diubahPada),
      'id': serializer.toJson<String>(id),
      'nama': serializer.toJson<String>(nama),
      'alamatMac': serializer.toJson<String>(alamatMac),
      'lebarMm': serializer.toJson<int>(lebarMm),
    };
  }

  PrinterRow copyWith({
    int? dibuatPada,
    int? diubahPada,
    String? id,
    String? nama,
    String? alamatMac,
    int? lebarMm,
  }) => PrinterRow(
    dibuatPada: dibuatPada ?? this.dibuatPada,
    diubahPada: diubahPada ?? this.diubahPada,
    id: id ?? this.id,
    nama: nama ?? this.nama,
    alamatMac: alamatMac ?? this.alamatMac,
    lebarMm: lebarMm ?? this.lebarMm,
  );
  PrinterRow copyWithCompanion(PrinterCompanion data) {
    return PrinterRow(
      dibuatPada: data.dibuatPada.present
          ? data.dibuatPada.value
          : this.dibuatPada,
      diubahPada: data.diubahPada.present
          ? data.diubahPada.value
          : this.diubahPada,
      id: data.id.present ? data.id.value : this.id,
      nama: data.nama.present ? data.nama.value : this.nama,
      alamatMac: data.alamatMac.present ? data.alamatMac.value : this.alamatMac,
      lebarMm: data.lebarMm.present ? data.lebarMm.value : this.lebarMm,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PrinterRow(')
          ..write('dibuatPada: $dibuatPada, ')
          ..write('diubahPada: $diubahPada, ')
          ..write('id: $id, ')
          ..write('nama: $nama, ')
          ..write('alamatMac: $alamatMac, ')
          ..write('lebarMm: $lebarMm')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(dibuatPada, diubahPada, id, nama, alamatMac, lebarMm);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PrinterRow &&
          other.dibuatPada == this.dibuatPada &&
          other.diubahPada == this.diubahPada &&
          other.id == this.id &&
          other.nama == this.nama &&
          other.alamatMac == this.alamatMac &&
          other.lebarMm == this.lebarMm);
}

class PrinterCompanion extends UpdateCompanion<PrinterRow> {
  final Value<int> dibuatPada;
  final Value<int> diubahPada;
  final Value<String> id;
  final Value<String> nama;
  final Value<String> alamatMac;
  final Value<int> lebarMm;
  final Value<int> rowid;
  const PrinterCompanion({
    this.dibuatPada = const Value.absent(),
    this.diubahPada = const Value.absent(),
    this.id = const Value.absent(),
    this.nama = const Value.absent(),
    this.alamatMac = const Value.absent(),
    this.lebarMm = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PrinterCompanion.insert({
    this.dibuatPada = const Value.absent(),
    this.diubahPada = const Value.absent(),
    this.id = const Value.absent(),
    required String nama,
    required String alamatMac,
    this.lebarMm = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : nama = Value(nama),
       alamatMac = Value(alamatMac);
  static Insertable<PrinterRow> custom({
    Expression<int>? dibuatPada,
    Expression<int>? diubahPada,
    Expression<String>? id,
    Expression<String>? nama,
    Expression<String>? alamatMac,
    Expression<int>? lebarMm,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (dibuatPada != null) 'dibuat_pada': dibuatPada,
      if (diubahPada != null) 'diubah_pada': diubahPada,
      if (id != null) 'id': id,
      if (nama != null) 'nama': nama,
      if (alamatMac != null) 'alamat_mac': alamatMac,
      if (lebarMm != null) 'lebar_mm': lebarMm,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PrinterCompanion copyWith({
    Value<int>? dibuatPada,
    Value<int>? diubahPada,
    Value<String>? id,
    Value<String>? nama,
    Value<String>? alamatMac,
    Value<int>? lebarMm,
    Value<int>? rowid,
  }) {
    return PrinterCompanion(
      dibuatPada: dibuatPada ?? this.dibuatPada,
      diubahPada: diubahPada ?? this.diubahPada,
      id: id ?? this.id,
      nama: nama ?? this.nama,
      alamatMac: alamatMac ?? this.alamatMac,
      lebarMm: lebarMm ?? this.lebarMm,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (dibuatPada.present) {
      map['dibuat_pada'] = Variable<int>(dibuatPada.value);
    }
    if (diubahPada.present) {
      map['diubah_pada'] = Variable<int>(diubahPada.value);
    }
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (nama.present) {
      map['nama'] = Variable<String>(nama.value);
    }
    if (alamatMac.present) {
      map['alamat_mac'] = Variable<String>(alamatMac.value);
    }
    if (lebarMm.present) {
      map['lebar_mm'] = Variable<int>(lebarMm.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PrinterCompanion(')
          ..write('dibuatPada: $dibuatPada, ')
          ..write('diubahPada: $diubahPada, ')
          ..write('id: $id, ')
          ..write('nama: $nama, ')
          ..write('alamatMac: $alamatMac, ')
          ..write('lebarMm: $lebarMm, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LogBackupTable extends LogBackup
    with TableInfo<$LogBackupTable, LogBackupRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LogBackupTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: uuidBaru,
  );
  static const VerificationMeta _dibuatPadaMeta = const VerificationMeta(
    'dibuatPada',
  );
  @override
  late final GeneratedColumn<int> dibuatPada = GeneratedColumn<int>(
    'dibuat_pada',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: sekarangMs,
  );
  static const VerificationMeta _diubahPadaMeta = const VerificationMeta(
    'diubahPada',
  );
  @override
  late final GeneratedColumn<int> diubahPada = GeneratedColumn<int>(
    'diubah_pada',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: sekarangMs,
  );
  static const VerificationMeta _pathMeta = const VerificationMeta('path');
  @override
  late final GeneratedColumn<String> path = GeneratedColumn<String>(
    'path',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ukuranMeta = const VerificationMeta('ukuran');
  @override
  late final GeneratedColumn<int> ukuran = GeneratedColumn<int>(
    'ukuran',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dibagikanPadaMeta = const VerificationMeta(
    'dibagikanPada',
  );
  @override
  late final GeneratedColumn<int> dibagikanPada = GeneratedColumn<int>(
    'dibagikan_pada',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    dibuatPada,
    diubahPada,
    path,
    ukuran,
    dibagikanPada,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'log_backup';
  @override
  VerificationContext validateIntegrity(
    Insertable<LogBackupRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('dibuat_pada')) {
      context.handle(
        _dibuatPadaMeta,
        dibuatPada.isAcceptableOrUnknown(data['dibuat_pada']!, _dibuatPadaMeta),
      );
    }
    if (data.containsKey('diubah_pada')) {
      context.handle(
        _diubahPadaMeta,
        diubahPada.isAcceptableOrUnknown(data['diubah_pada']!, _diubahPadaMeta),
      );
    }
    if (data.containsKey('path')) {
      context.handle(
        _pathMeta,
        path.isAcceptableOrUnknown(data['path']!, _pathMeta),
      );
    } else if (isInserting) {
      context.missing(_pathMeta);
    }
    if (data.containsKey('ukuran')) {
      context.handle(
        _ukuranMeta,
        ukuran.isAcceptableOrUnknown(data['ukuran']!, _ukuranMeta),
      );
    } else if (isInserting) {
      context.missing(_ukuranMeta);
    }
    if (data.containsKey('dibagikan_pada')) {
      context.handle(
        _dibagikanPadaMeta,
        dibagikanPada.isAcceptableOrUnknown(
          data['dibagikan_pada']!,
          _dibagikanPadaMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LogBackupRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LogBackupRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      dibuatPada: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}dibuat_pada'],
      )!,
      diubahPada: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}diubah_pada'],
      )!,
      path: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}path'],
      )!,
      ukuran: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ukuran'],
      )!,
      dibagikanPada: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}dibagikan_pada'],
      ),
    );
  }

  @override
  $LogBackupTable createAlias(String alias) {
    return $LogBackupTable(attachedDatabase, alias);
  }
}

class LogBackupRow extends DataClass implements Insertable<LogBackupRow> {
  final String id;
  final int dibuatPada;
  final int diubahPada;
  final String path;
  final int ukuran;
  final int? dibagikanPada;
  const LogBackupRow({
    required this.id,
    required this.dibuatPada,
    required this.diubahPada,
    required this.path,
    required this.ukuran,
    this.dibagikanPada,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['dibuat_pada'] = Variable<int>(dibuatPada);
    map['diubah_pada'] = Variable<int>(diubahPada);
    map['path'] = Variable<String>(path);
    map['ukuran'] = Variable<int>(ukuran);
    if (!nullToAbsent || dibagikanPada != null) {
      map['dibagikan_pada'] = Variable<int>(dibagikanPada);
    }
    return map;
  }

  LogBackupCompanion toCompanion(bool nullToAbsent) {
    return LogBackupCompanion(
      id: Value(id),
      dibuatPada: Value(dibuatPada),
      diubahPada: Value(diubahPada),
      path: Value(path),
      ukuran: Value(ukuran),
      dibagikanPada: dibagikanPada == null && nullToAbsent
          ? const Value.absent()
          : Value(dibagikanPada),
    );
  }

  factory LogBackupRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LogBackupRow(
      id: serializer.fromJson<String>(json['id']),
      dibuatPada: serializer.fromJson<int>(json['dibuatPada']),
      diubahPada: serializer.fromJson<int>(json['diubahPada']),
      path: serializer.fromJson<String>(json['path']),
      ukuran: serializer.fromJson<int>(json['ukuran']),
      dibagikanPada: serializer.fromJson<int?>(json['dibagikanPada']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'dibuatPada': serializer.toJson<int>(dibuatPada),
      'diubahPada': serializer.toJson<int>(diubahPada),
      'path': serializer.toJson<String>(path),
      'ukuran': serializer.toJson<int>(ukuran),
      'dibagikanPada': serializer.toJson<int?>(dibagikanPada),
    };
  }

  LogBackupRow copyWith({
    String? id,
    int? dibuatPada,
    int? diubahPada,
    String? path,
    int? ukuran,
    Value<int?> dibagikanPada = const Value.absent(),
  }) => LogBackupRow(
    id: id ?? this.id,
    dibuatPada: dibuatPada ?? this.dibuatPada,
    diubahPada: diubahPada ?? this.diubahPada,
    path: path ?? this.path,
    ukuran: ukuran ?? this.ukuran,
    dibagikanPada: dibagikanPada.present
        ? dibagikanPada.value
        : this.dibagikanPada,
  );
  LogBackupRow copyWithCompanion(LogBackupCompanion data) {
    return LogBackupRow(
      id: data.id.present ? data.id.value : this.id,
      dibuatPada: data.dibuatPada.present
          ? data.dibuatPada.value
          : this.dibuatPada,
      diubahPada: data.diubahPada.present
          ? data.diubahPada.value
          : this.diubahPada,
      path: data.path.present ? data.path.value : this.path,
      ukuran: data.ukuran.present ? data.ukuran.value : this.ukuran,
      dibagikanPada: data.dibagikanPada.present
          ? data.dibagikanPada.value
          : this.dibagikanPada,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LogBackupRow(')
          ..write('id: $id, ')
          ..write('dibuatPada: $dibuatPada, ')
          ..write('diubahPada: $diubahPada, ')
          ..write('path: $path, ')
          ..write('ukuran: $ukuran, ')
          ..write('dibagikanPada: $dibagikanPada')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, dibuatPada, diubahPada, path, ukuran, dibagikanPada);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LogBackupRow &&
          other.id == this.id &&
          other.dibuatPada == this.dibuatPada &&
          other.diubahPada == this.diubahPada &&
          other.path == this.path &&
          other.ukuran == this.ukuran &&
          other.dibagikanPada == this.dibagikanPada);
}

class LogBackupCompanion extends UpdateCompanion<LogBackupRow> {
  final Value<String> id;
  final Value<int> dibuatPada;
  final Value<int> diubahPada;
  final Value<String> path;
  final Value<int> ukuran;
  final Value<int?> dibagikanPada;
  final Value<int> rowid;
  const LogBackupCompanion({
    this.id = const Value.absent(),
    this.dibuatPada = const Value.absent(),
    this.diubahPada = const Value.absent(),
    this.path = const Value.absent(),
    this.ukuran = const Value.absent(),
    this.dibagikanPada = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LogBackupCompanion.insert({
    this.id = const Value.absent(),
    this.dibuatPada = const Value.absent(),
    this.diubahPada = const Value.absent(),
    required String path,
    required int ukuran,
    this.dibagikanPada = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : path = Value(path),
       ukuran = Value(ukuran);
  static Insertable<LogBackupRow> custom({
    Expression<String>? id,
    Expression<int>? dibuatPada,
    Expression<int>? diubahPada,
    Expression<String>? path,
    Expression<int>? ukuran,
    Expression<int>? dibagikanPada,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (dibuatPada != null) 'dibuat_pada': dibuatPada,
      if (diubahPada != null) 'diubah_pada': diubahPada,
      if (path != null) 'path': path,
      if (ukuran != null) 'ukuran': ukuran,
      if (dibagikanPada != null) 'dibagikan_pada': dibagikanPada,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LogBackupCompanion copyWith({
    Value<String>? id,
    Value<int>? dibuatPada,
    Value<int>? diubahPada,
    Value<String>? path,
    Value<int>? ukuran,
    Value<int?>? dibagikanPada,
    Value<int>? rowid,
  }) {
    return LogBackupCompanion(
      id: id ?? this.id,
      dibuatPada: dibuatPada ?? this.dibuatPada,
      diubahPada: diubahPada ?? this.diubahPada,
      path: path ?? this.path,
      ukuran: ukuran ?? this.ukuran,
      dibagikanPada: dibagikanPada ?? this.dibagikanPada,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (dibuatPada.present) {
      map['dibuat_pada'] = Variable<int>(dibuatPada.value);
    }
    if (diubahPada.present) {
      map['diubah_pada'] = Variable<int>(diubahPada.value);
    }
    if (path.present) {
      map['path'] = Variable<String>(path.value);
    }
    if (ukuran.present) {
      map['ukuran'] = Variable<int>(ukuran.value);
    }
    if (dibagikanPada.present) {
      map['dibagikan_pada'] = Variable<int>(dibagikanPada.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LogBackupCompanion(')
          ..write('id: $id, ')
          ..write('dibuatPada: $dibuatPada, ')
          ..write('diubahPada: $diubahPada, ')
          ..write('path: $path, ')
          ..write('ukuran: $ukuran, ')
          ..write('dibagikanPada: $dibagikanPada, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $PengaturanTable pengaturan = $PengaturanTable(this);
  late final $JamOperasionalTable jamOperasional = $JamOperasionalTable(this);
  late final $HariLiburTable hariLibur = $HariLiburTable(this);
  late final $KelasKecepatanTable kelasKecepatan = $KelasKecepatanTable(this);
  late final $SatuanHitungTable satuanHitung = $SatuanHitungTable(this);
  late final $LayananTable layanan = $LayananTable(this);
  late final $LayananPascaCuciTable layananPascaCuci = $LayananPascaCuciTable(
    this,
  );
  late final $LayananBiayaKelasTable layananBiayaKelas =
      $LayananBiayaKelasTable(this);
  late final $MesinTable mesin = $MesinTable(this);
  late final $KategoriPengeluaranTable kategoriPengeluaran =
      $KategoriPengeluaranTable(this);
  late final $PelangganTable pelanggan = $PelangganTable(this);
  late final $PesananTable pesanan = $PesananTable(this);
  late final $ItemPesananTable itemPesanan = $ItemPesananTable(this);
  late final $SiklusTable siklus = $SiklusTable(this);
  late final $PembayaranTable pembayaran = $PembayaranTable(this);
  late final $PengeluaranTable pengeluaran = $PengeluaranTable(this);
  late final $TindakLanjutTable tindakLanjut = $TindakLanjutTable(this);
  late final $RiwayatPesananTable riwayatPesanan = $RiwayatPesananTable(this);
  late final $FotoPesananTable fotoPesanan = $FotoPesananTable(this);
  late final $PenghitungNotaTable penghitungNota = $PenghitungNotaTable(this);
  late final $LisensiTable lisensi = $LisensiTable(this);
  late final $PrinterTable printer = $PrinterTable(this);
  late final $LogBackupTable logBackup = $LogBackupTable(this);
  late final Index idxPelangganNoHp = Index(
    'idx_pelanggan_no_hp',
    'CREATE INDEX idx_pelanggan_no_hp ON pelanggan (no_hp)',
  );
  late final Index idxPelangganNama = Index(
    'idx_pelanggan_nama',
    'CREATE INDEX idx_pelanggan_nama ON pelanggan (nama)',
  );
  late final Index idxPesananStatus = Index(
    'idx_pesanan_status',
    'CREATE INDEX idx_pesanan_status ON pesanan (status)',
  );
  late final Index idxPesananPelanggan = Index(
    'idx_pesanan_pelanggan',
    'CREATE INDEX idx_pesanan_pelanggan ON pesanan (pelanggan_id)',
  );
  late final Index idxPesananDibuat = Index(
    'idx_pesanan_dibuat',
    'CREATE INDEX idx_pesanan_dibuat ON pesanan (dibuat_pada)',
  );
  late final Index idxPesananEstimasiNota = Index(
    'idx_pesanan_estimasi_nota',
    'CREATE INDEX idx_pesanan_estimasi_nota ON pesanan (estimasi_nota_pada)',
  );
  late final Index idxItemPesanan = Index(
    'idx_item_pesanan',
    'CREATE INDEX idx_item_pesanan ON item_pesanan (pesanan_id)',
  );
  late final Index idxSiklusStatusMesin = Index(
    'idx_siklus_status_mesin',
    'CREATE INDEX idx_siklus_status_mesin ON siklus (status, mesin_id)',
  );
  late final Index idxSiklusPesanan = Index(
    'idx_siklus_pesanan',
    'CREATE INDEX idx_siklus_pesanan ON siklus (pesanan_id)',
  );
  late final Index idxPembayaranDibayar = Index(
    'idx_pembayaran_dibayar',
    'CREATE INDEX idx_pembayaran_dibayar ON pembayaran (dibayar_pada)',
  );
  late final Index idxPembayaranPesanan = Index(
    'idx_pembayaran_pesanan',
    'CREATE INDEX idx_pembayaran_pesanan ON pembayaran (pesanan_id)',
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    pengaturan,
    jamOperasional,
    hariLibur,
    kelasKecepatan,
    satuanHitung,
    layanan,
    layananPascaCuci,
    layananBiayaKelas,
    mesin,
    kategoriPengeluaran,
    pelanggan,
    pesanan,
    itemPesanan,
    siklus,
    pembayaran,
    pengeluaran,
    tindakLanjut,
    riwayatPesanan,
    fotoPesanan,
    penghitungNota,
    lisensi,
    printer,
    logBackup,
    idxPelangganNoHp,
    idxPelangganNama,
    idxPesananStatus,
    idxPesananPelanggan,
    idxPesananDibuat,
    idxPesananEstimasiNota,
    idxItemPesanan,
    idxSiklusStatusMesin,
    idxSiklusPesanan,
    idxPembayaranDibayar,
    idxPembayaranPesanan,
  ];
}

typedef $$PengaturanTableCreateCompanionBuilder = PengaturanCompanion Function({
  Value<int> dibuatPada,
  Value<int> diubahPada,
  Value<String> id,
  Value<String> namaLaundry,
  Value<String?> alamat,
  Value<String?> noHp,
  Value<String?> logoPath,
  Value<String?> catatanKakiNota,
  Value<String> prefixNota,
  Value<String> aturanJamTutup,
  Value<int> toleransiMenit,
  Value<int> horizonAntrianHari,
  Value<int> batasBelumDiambilHari,
  Value<int> batasTindakLanjutHari,
  Value<bool> cetakOtomatisPengambilan,
  Value<String?> pinHash,
  Value<String?> pinSalt,
  Value<int> pinGagal,
  Value<int?> pinTerkunciSampai,
  Value<bool> setupSelesai,
  Value<int> langkahSetup,
  Value<int> rowid,
});
typedef $$PengaturanTableUpdateCompanionBuilder = PengaturanCompanion Function({
  Value<int> dibuatPada,
  Value<int> diubahPada,
  Value<String> id,
  Value<String> namaLaundry,
  Value<String?> alamat,
  Value<String?> noHp,
  Value<String?> logoPath,
  Value<String?> catatanKakiNota,
  Value<String> prefixNota,
  Value<String> aturanJamTutup,
  Value<int> toleransiMenit,
  Value<int> horizonAntrianHari,
  Value<int> batasBelumDiambilHari,
  Value<int> batasTindakLanjutHari,
  Value<bool> cetakOtomatisPengambilan,
  Value<String?> pinHash,
  Value<String?> pinSalt,
  Value<int> pinGagal,
  Value<int?> pinTerkunciSampai,
  Value<bool> setupSelesai,
  Value<int> langkahSetup,
  Value<int> rowid,
});

class $$PengaturanTableFilterComposer
    extends Composer<_$AppDatabase, $PengaturanTable> {
  $$PengaturanTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get dibuatPada => $composableBuilder(
    column: $table.dibuatPada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get namaLaundry => $composableBuilder(
    column: $table.namaLaundry,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get alamat => $composableBuilder(
    column: $table.alamat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get noHp => $composableBuilder(
    column: $table.noHp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get logoPath => $composableBuilder(
    column: $table.logoPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get catatanKakiNota => $composableBuilder(
    column: $table.catatanKakiNota,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get prefixNota => $composableBuilder(
    column: $table.prefixNota,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get aturanJamTutup => $composableBuilder(
    column: $table.aturanJamTutup,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get toleransiMenit => $composableBuilder(
    column: $table.toleransiMenit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get horizonAntrianHari => $composableBuilder(
    column: $table.horizonAntrianHari,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get batasBelumDiambilHari => $composableBuilder(
    column: $table.batasBelumDiambilHari,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get batasTindakLanjutHari => $composableBuilder(
    column: $table.batasTindakLanjutHari,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get cetakOtomatisPengambilan => $composableBuilder(
    column: $table.cetakOtomatisPengambilan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pinHash => $composableBuilder(
    column: $table.pinHash,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pinSalt => $composableBuilder(
    column: $table.pinSalt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get pinGagal => $composableBuilder(
    column: $table.pinGagal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get pinTerkunciSampai => $composableBuilder(
    column: $table.pinTerkunciSampai,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get setupSelesai => $composableBuilder(
    column: $table.setupSelesai,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get langkahSetup => $composableBuilder(
    column: $table.langkahSetup,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PengaturanTableOrderingComposer
    extends Composer<_$AppDatabase, $PengaturanTable> {
  $$PengaturanTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get dibuatPada => $composableBuilder(
    column: $table.dibuatPada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get namaLaundry => $composableBuilder(
    column: $table.namaLaundry,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get alamat => $composableBuilder(
    column: $table.alamat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get noHp => $composableBuilder(
    column: $table.noHp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get logoPath => $composableBuilder(
    column: $table.logoPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get catatanKakiNota => $composableBuilder(
    column: $table.catatanKakiNota,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get prefixNota => $composableBuilder(
    column: $table.prefixNota,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get aturanJamTutup => $composableBuilder(
    column: $table.aturanJamTutup,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get toleransiMenit => $composableBuilder(
    column: $table.toleransiMenit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get horizonAntrianHari => $composableBuilder(
    column: $table.horizonAntrianHari,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get batasBelumDiambilHari => $composableBuilder(
    column: $table.batasBelumDiambilHari,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get batasTindakLanjutHari => $composableBuilder(
    column: $table.batasTindakLanjutHari,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get cetakOtomatisPengambilan => $composableBuilder(
    column: $table.cetakOtomatisPengambilan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pinHash => $composableBuilder(
    column: $table.pinHash,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pinSalt => $composableBuilder(
    column: $table.pinSalt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get pinGagal => $composableBuilder(
    column: $table.pinGagal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get pinTerkunciSampai => $composableBuilder(
    column: $table.pinTerkunciSampai,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get setupSelesai => $composableBuilder(
    column: $table.setupSelesai,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get langkahSetup => $composableBuilder(
    column: $table.langkahSetup,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PengaturanTableAnnotationComposer
    extends Composer<_$AppDatabase, $PengaturanTable> {
  $$PengaturanTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get dibuatPada => $composableBuilder(
    column: $table.dibuatPada,
    builder: (column) => column,
  );

  GeneratedColumn<int> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => column,
  );

  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get namaLaundry => $composableBuilder(
    column: $table.namaLaundry,
    builder: (column) => column,
  );

  GeneratedColumn<String> get alamat =>
      $composableBuilder(column: $table.alamat, builder: (column) => column);

  GeneratedColumn<String> get noHp =>
      $composableBuilder(column: $table.noHp, builder: (column) => column);

  GeneratedColumn<String> get logoPath =>
      $composableBuilder(column: $table.logoPath, builder: (column) => column);

  GeneratedColumn<String> get catatanKakiNota => $composableBuilder(
    column: $table.catatanKakiNota,
    builder: (column) => column,
  );

  GeneratedColumn<String> get prefixNota => $composableBuilder(
    column: $table.prefixNota,
    builder: (column) => column,
  );

  GeneratedColumn<String> get aturanJamTutup => $composableBuilder(
    column: $table.aturanJamTutup,
    builder: (column) => column,
  );

  GeneratedColumn<int> get toleransiMenit => $composableBuilder(
    column: $table.toleransiMenit,
    builder: (column) => column,
  );

  GeneratedColumn<int> get horizonAntrianHari => $composableBuilder(
    column: $table.horizonAntrianHari,
    builder: (column) => column,
  );

  GeneratedColumn<int> get batasBelumDiambilHari => $composableBuilder(
    column: $table.batasBelumDiambilHari,
    builder: (column) => column,
  );

  GeneratedColumn<int> get batasTindakLanjutHari => $composableBuilder(
    column: $table.batasTindakLanjutHari,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get cetakOtomatisPengambilan => $composableBuilder(
    column: $table.cetakOtomatisPengambilan,
    builder: (column) => column,
  );

  GeneratedColumn<String> get pinHash =>
      $composableBuilder(column: $table.pinHash, builder: (column) => column);

  GeneratedColumn<String> get pinSalt =>
      $composableBuilder(column: $table.pinSalt, builder: (column) => column);

  GeneratedColumn<int> get pinGagal =>
      $composableBuilder(column: $table.pinGagal, builder: (column) => column);

  GeneratedColumn<int> get pinTerkunciSampai => $composableBuilder(
    column: $table.pinTerkunciSampai,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get setupSelesai => $composableBuilder(
    column: $table.setupSelesai,
    builder: (column) => column,
  );

  GeneratedColumn<int> get langkahSetup => $composableBuilder(
    column: $table.langkahSetup,
    builder: (column) => column,
  );
}

class $$PengaturanTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PengaturanTable,
          PengaturanRow,
          $$PengaturanTableFilterComposer,
          $$PengaturanTableOrderingComposer,
          $$PengaturanTableAnnotationComposer,
          $$PengaturanTableCreateCompanionBuilder,
          $$PengaturanTableUpdateCompanionBuilder,
          (
            PengaturanRow,
            BaseReferences<_$AppDatabase, $PengaturanTable, PengaturanRow>,
          ),
          PengaturanRow,
          PrefetchHooks Function()
        > {
  $$PengaturanTableTableManager(_$AppDatabase db, $PengaturanTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PengaturanTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PengaturanTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PengaturanTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> dibuatPada = const Value.absent(),
                Value<int> diubahPada = const Value.absent(),
                Value<String> id = const Value.absent(),
                Value<String> namaLaundry = const Value.absent(),
                Value<String?> alamat = const Value.absent(),
                Value<String?> noHp = const Value.absent(),
                Value<String?> logoPath = const Value.absent(),
                Value<String?> catatanKakiNota = const Value.absent(),
                Value<String> prefixNota = const Value.absent(),
                Value<String> aturanJamTutup = const Value.absent(),
                Value<int> toleransiMenit = const Value.absent(),
                Value<int> horizonAntrianHari = const Value.absent(),
                Value<int> batasBelumDiambilHari = const Value.absent(),
                Value<int> batasTindakLanjutHari = const Value.absent(),
                Value<bool> cetakOtomatisPengambilan = const Value.absent(),
                Value<String?> pinHash = const Value.absent(),
                Value<String?> pinSalt = const Value.absent(),
                Value<int> pinGagal = const Value.absent(),
                Value<int?> pinTerkunciSampai = const Value.absent(),
                Value<bool> setupSelesai = const Value.absent(),
                Value<int> langkahSetup = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PengaturanCompanion(
                dibuatPada: dibuatPada,
                diubahPada: diubahPada,
                id: id,
                namaLaundry: namaLaundry,
                alamat: alamat,
                noHp: noHp,
                logoPath: logoPath,
                catatanKakiNota: catatanKakiNota,
                prefixNota: prefixNota,
                aturanJamTutup: aturanJamTutup,
                toleransiMenit: toleransiMenit,
                horizonAntrianHari: horizonAntrianHari,
                batasBelumDiambilHari: batasBelumDiambilHari,
                batasTindakLanjutHari: batasTindakLanjutHari,
                cetakOtomatisPengambilan: cetakOtomatisPengambilan,
                pinHash: pinHash,
                pinSalt: pinSalt,
                pinGagal: pinGagal,
                pinTerkunciSampai: pinTerkunciSampai,
                setupSelesai: setupSelesai,
                langkahSetup: langkahSetup,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<int> dibuatPada = const Value.absent(),
                Value<int> diubahPada = const Value.absent(),
                Value<String> id = const Value.absent(),
                Value<String> namaLaundry = const Value.absent(),
                Value<String?> alamat = const Value.absent(),
                Value<String?> noHp = const Value.absent(),
                Value<String?> logoPath = const Value.absent(),
                Value<String?> catatanKakiNota = const Value.absent(),
                Value<String> prefixNota = const Value.absent(),
                Value<String> aturanJamTutup = const Value.absent(),
                Value<int> toleransiMenit = const Value.absent(),
                Value<int> horizonAntrianHari = const Value.absent(),
                Value<int> batasBelumDiambilHari = const Value.absent(),
                Value<int> batasTindakLanjutHari = const Value.absent(),
                Value<bool> cetakOtomatisPengambilan = const Value.absent(),
                Value<String?> pinHash = const Value.absent(),
                Value<String?> pinSalt = const Value.absent(),
                Value<int> pinGagal = const Value.absent(),
                Value<int?> pinTerkunciSampai = const Value.absent(),
                Value<bool> setupSelesai = const Value.absent(),
                Value<int> langkahSetup = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PengaturanCompanion.insert(
                dibuatPada: dibuatPada,
                diubahPada: diubahPada,
                id: id,
                namaLaundry: namaLaundry,
                alamat: alamat,
                noHp: noHp,
                logoPath: logoPath,
                catatanKakiNota: catatanKakiNota,
                prefixNota: prefixNota,
                aturanJamTutup: aturanJamTutup,
                toleransiMenit: toleransiMenit,
                horizonAntrianHari: horizonAntrianHari,
                batasBelumDiambilHari: batasBelumDiambilHari,
                batasTindakLanjutHari: batasTindakLanjutHari,
                cetakOtomatisPengambilan: cetakOtomatisPengambilan,
                pinHash: pinHash,
                pinSalt: pinSalt,
                pinGagal: pinGagal,
                pinTerkunciSampai: pinTerkunciSampai,
                setupSelesai: setupSelesai,
                langkahSetup: langkahSetup,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PengaturanTable, PengaturanRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $PengaturanTable,
                    PengaturanRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PengaturanTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PengaturanTable,
      PengaturanRow,
      $$PengaturanTableFilterComposer,
      $$PengaturanTableOrderingComposer,
      $$PengaturanTableAnnotationComposer,
      $$PengaturanTableCreateCompanionBuilder,
      $$PengaturanTableUpdateCompanionBuilder,
      (
        PengaturanRow,
        BaseReferences<_$AppDatabase, $PengaturanTable, PengaturanRow>,
      ),
      PengaturanRow,
      PrefetchHooks Function()
    >;
typedef $$JamOperasionalTableCreateCompanionBuilder =
    JamOperasionalCompanion Function({
      Value<int> dibuatPada,
      Value<int> diubahPada,
      Value<int> hari,
      Value<bool> tutup,
      required int bukaMenit,
      required int tutupMenit,
    });
typedef $$JamOperasionalTableUpdateCompanionBuilder =
    JamOperasionalCompanion Function({
      Value<int> dibuatPada,
      Value<int> diubahPada,
      Value<int> hari,
      Value<bool> tutup,
      Value<int> bukaMenit,
      Value<int> tutupMenit,
    });

class $$JamOperasionalTableFilterComposer
    extends Composer<_$AppDatabase, $JamOperasionalTable> {
  $$JamOperasionalTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get dibuatPada => $composableBuilder(
    column: $table.dibuatPada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get hari => $composableBuilder(
    column: $table.hari,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get tutup => $composableBuilder(
    column: $table.tutup,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get bukaMenit => $composableBuilder(
    column: $table.bukaMenit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get tutupMenit => $composableBuilder(
    column: $table.tutupMenit,
    builder: (column) => ColumnFilters(column),
  );
}

class $$JamOperasionalTableOrderingComposer
    extends Composer<_$AppDatabase, $JamOperasionalTable> {
  $$JamOperasionalTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get dibuatPada => $composableBuilder(
    column: $table.dibuatPada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get hari => $composableBuilder(
    column: $table.hari,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get tutup => $composableBuilder(
    column: $table.tutup,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get bukaMenit => $composableBuilder(
    column: $table.bukaMenit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get tutupMenit => $composableBuilder(
    column: $table.tutupMenit,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$JamOperasionalTableAnnotationComposer
    extends Composer<_$AppDatabase, $JamOperasionalTable> {
  $$JamOperasionalTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get dibuatPada => $composableBuilder(
    column: $table.dibuatPada,
    builder: (column) => column,
  );

  GeneratedColumn<int> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => column,
  );

  GeneratedColumn<int> get hari =>
      $composableBuilder(column: $table.hari, builder: (column) => column);

  GeneratedColumn<bool> get tutup =>
      $composableBuilder(column: $table.tutup, builder: (column) => column);

  GeneratedColumn<int> get bukaMenit =>
      $composableBuilder(column: $table.bukaMenit, builder: (column) => column);

  GeneratedColumn<int> get tutupMenit => $composableBuilder(
    column: $table.tutupMenit,
    builder: (column) => column,
  );
}

class $$JamOperasionalTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $JamOperasionalTable,
          JamOperasionalRow,
          $$JamOperasionalTableFilterComposer,
          $$JamOperasionalTableOrderingComposer,
          $$JamOperasionalTableAnnotationComposer,
          $$JamOperasionalTableCreateCompanionBuilder,
          $$JamOperasionalTableUpdateCompanionBuilder,
          (
            JamOperasionalRow,
            BaseReferences<
              _$AppDatabase,
              $JamOperasionalTable,
              JamOperasionalRow
            >,
          ),
          JamOperasionalRow,
          PrefetchHooks Function()
        > {
  $$JamOperasionalTableTableManager(
    _$AppDatabase db,
    $JamOperasionalTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$JamOperasionalTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$JamOperasionalTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$JamOperasionalTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> dibuatPada = const Value.absent(),
                Value<int> diubahPada = const Value.absent(),
                Value<int> hari = const Value.absent(),
                Value<bool> tutup = const Value.absent(),
                Value<int> bukaMenit = const Value.absent(),
                Value<int> tutupMenit = const Value.absent(),
              }) => JamOperasionalCompanion(
                dibuatPada: dibuatPada,
                diubahPada: diubahPada,
                hari: hari,
                tutup: tutup,
                bukaMenit: bukaMenit,
                tutupMenit: tutupMenit,
              ),
          createCompanionCallback:
              ({
                Value<int> dibuatPada = const Value.absent(),
                Value<int> diubahPada = const Value.absent(),
                Value<int> hari = const Value.absent(),
                Value<bool> tutup = const Value.absent(),
                required int bukaMenit,
                required int tutupMenit,
              }) => JamOperasionalCompanion.insert(
                dibuatPada: dibuatPada,
                diubahPada: diubahPada,
                hari: hari,
                tutup: tutup,
                bukaMenit: bukaMenit,
                tutupMenit: tutupMenit,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$JamOperasionalTable, JamOperasionalRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $JamOperasionalTable,
                    JamOperasionalRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$JamOperasionalTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $JamOperasionalTable,
      JamOperasionalRow,
      $$JamOperasionalTableFilterComposer,
      $$JamOperasionalTableOrderingComposer,
      $$JamOperasionalTableAnnotationComposer,
      $$JamOperasionalTableCreateCompanionBuilder,
      $$JamOperasionalTableUpdateCompanionBuilder,
      (
        JamOperasionalRow,
        BaseReferences<_$AppDatabase, $JamOperasionalTable, JamOperasionalRow>,
      ),
      JamOperasionalRow,
      PrefetchHooks Function()
    >;
typedef $$HariLiburTableCreateCompanionBuilder = HariLiburCompanion Function({
  Value<int> dibuatPada,
  Value<int> diubahPada,
  required String tanggal,
  Value<String> keterangan,
  Value<int> rowid,
});
typedef $$HariLiburTableUpdateCompanionBuilder = HariLiburCompanion Function({
  Value<int> dibuatPada,
  Value<int> diubahPada,
  Value<String> tanggal,
  Value<String> keterangan,
  Value<int> rowid,
});

class $$HariLiburTableFilterComposer
    extends Composer<_$AppDatabase, $HariLiburTable> {
  $$HariLiburTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get dibuatPada => $composableBuilder(
    column: $table.dibuatPada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tanggal => $composableBuilder(
    column: $table.tanggal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get keterangan => $composableBuilder(
    column: $table.keterangan,
    builder: (column) => ColumnFilters(column),
  );
}

class $$HariLiburTableOrderingComposer
    extends Composer<_$AppDatabase, $HariLiburTable> {
  $$HariLiburTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get dibuatPada => $composableBuilder(
    column: $table.dibuatPada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tanggal => $composableBuilder(
    column: $table.tanggal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get keterangan => $composableBuilder(
    column: $table.keterangan,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$HariLiburTableAnnotationComposer
    extends Composer<_$AppDatabase, $HariLiburTable> {
  $$HariLiburTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get dibuatPada => $composableBuilder(
    column: $table.dibuatPada,
    builder: (column) => column,
  );

  GeneratedColumn<int> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => column,
  );

  GeneratedColumn<String> get tanggal =>
      $composableBuilder(column: $table.tanggal, builder: (column) => column);

  GeneratedColumn<String> get keterangan => $composableBuilder(
    column: $table.keterangan,
    builder: (column) => column,
  );
}

class $$HariLiburTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $HariLiburTable,
          HariLiburRow,
          $$HariLiburTableFilterComposer,
          $$HariLiburTableOrderingComposer,
          $$HariLiburTableAnnotationComposer,
          $$HariLiburTableCreateCompanionBuilder,
          $$HariLiburTableUpdateCompanionBuilder,
          (
            HariLiburRow,
            BaseReferences<_$AppDatabase, $HariLiburTable, HariLiburRow>,
          ),
          HariLiburRow,
          PrefetchHooks Function()
        > {
  $$HariLiburTableTableManager(_$AppDatabase db, $HariLiburTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HariLiburTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$HariLiburTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$HariLiburTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> dibuatPada = const Value.absent(),
                Value<int> diubahPada = const Value.absent(),
                Value<String> tanggal = const Value.absent(),
                Value<String> keterangan = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => HariLiburCompanion(
                dibuatPada: dibuatPada,
                diubahPada: diubahPada,
                tanggal: tanggal,
                keterangan: keterangan,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<int> dibuatPada = const Value.absent(),
                Value<int> diubahPada = const Value.absent(),
                required String tanggal,
                Value<String> keterangan = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => HariLiburCompanion.insert(
                dibuatPada: dibuatPada,
                diubahPada: diubahPada,
                tanggal: tanggal,
                keterangan: keterangan,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$HariLiburTable, HariLiburRow>(table),
                  BaseReferences<_$AppDatabase, $HariLiburTable, HariLiburRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$HariLiburTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $HariLiburTable,
      HariLiburRow,
      $$HariLiburTableFilterComposer,
      $$HariLiburTableOrderingComposer,
      $$HariLiburTableAnnotationComposer,
      $$HariLiburTableCreateCompanionBuilder,
      $$HariLiburTableUpdateCompanionBuilder,
      (
        HariLiburRow,
        BaseReferences<_$AppDatabase, $HariLiburTable, HariLiburRow>,
      ),
      HariLiburRow,
      PrefetchHooks Function()
    >;
typedef $$KelasKecepatanTableCreateCompanionBuilder =
    KelasKecepatanCompanion Function({
      Value<String> id,
      Value<int> dibuatPada,
      Value<int> diubahPada,
      required String nama,
      required int prioritas,
      Value<String> jenisBiaya,
      Value<int> nilaiBiaya,
      required int janjiMinimumJam,
      Value<bool> bolehMenyalip,
      Value<String?> warna,
      Value<bool> nonaktif,
      Value<int> rowid,
    });
typedef $$KelasKecepatanTableUpdateCompanionBuilder =
    KelasKecepatanCompanion Function({
      Value<String> id,
      Value<int> dibuatPada,
      Value<int> diubahPada,
      Value<String> nama,
      Value<int> prioritas,
      Value<String> jenisBiaya,
      Value<int> nilaiBiaya,
      Value<int> janjiMinimumJam,
      Value<bool> bolehMenyalip,
      Value<String?> warna,
      Value<bool> nonaktif,
      Value<int> rowid,
    });

final class $$KelasKecepatanTableReferences
    extends
        BaseReferences<_$AppDatabase, $KelasKecepatanTable, KelasKecepatanRow> {
  $$KelasKecepatanTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$LayananPascaCuciTable, List<LayananPascaCuciRow>>
  _layananPascaCuciRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.layananPascaCuci,
    aliasName: 'kelas_kecepatan__id__layanan_pasca_cuci__kelas_id',
  );

  $$LayananPascaCuciTableProcessedTableManager get layananPascaCuciRefs {
    final manager = $$LayananPascaCuciTableTableManager(
      $_db,
      $_db.layananPascaCuci,
    ).filter((f) => f.kelasId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _layananPascaCuciRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $LayananBiayaKelasTable,
    List<LayananBiayaKelasRow>
  >
  _layananBiayaKelasRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.layananBiayaKelas,
        aliasName: 'kelas_kecepatan__id__layanan_biaya_kelas__kelas_id',
      );

  $$LayananBiayaKelasTableProcessedTableManager get layananBiayaKelasRefs {
    final manager = $$LayananBiayaKelasTableTableManager(
      $_db,
      $_db.layananBiayaKelas,
    ).filter((f) => f.kelasId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _layananBiayaKelasRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PesananTable, List<PesananRow>> _pesananRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.pesanan,
    aliasName: 'kelas_kecepatan__id__pesanan__kelas_id',
  );

  $$PesananTableProcessedTableManager get pesananRefs {
    final manager = $$PesananTableTableManager(
      $_db,
      $_db.pesanan,
    ).filter((f) => f.kelasId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_pesananRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$KelasKecepatanTableFilterComposer
    extends Composer<_$AppDatabase, $KelasKecepatanTable> {
  $$KelasKecepatanTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dibuatPada => $composableBuilder(
    column: $table.dibuatPada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nama => $composableBuilder(
    column: $table.nama,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get prioritas => $composableBuilder(
    column: $table.prioritas,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get jenisBiaya => $composableBuilder(
    column: $table.jenisBiaya,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get nilaiBiaya => $composableBuilder(
    column: $table.nilaiBiaya,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get janjiMinimumJam => $composableBuilder(
    column: $table.janjiMinimumJam,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get bolehMenyalip => $composableBuilder(
    column: $table.bolehMenyalip,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get warna => $composableBuilder(
    column: $table.warna,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get nonaktif => $composableBuilder(
    column: $table.nonaktif,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> layananPascaCuciRefs(
    Expression<bool> Function($$LayananPascaCuciTableFilterComposer f) f,
  ) {
    final $$LayananPascaCuciTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.layananPascaCuci,
      getReferencedColumn: (t) => t.kelasId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LayananPascaCuciTableFilterComposer(
            $db: $db,
            $table: $db.layananPascaCuci,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> layananBiayaKelasRefs(
    Expression<bool> Function($$LayananBiayaKelasTableFilterComposer f) f,
  ) {
    final $$LayananBiayaKelasTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.layananBiayaKelas,
      getReferencedColumn: (t) => t.kelasId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LayananBiayaKelasTableFilterComposer(
            $db: $db,
            $table: $db.layananBiayaKelas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> pesananRefs(
    Expression<bool> Function($$PesananTableFilterComposer f) f,
  ) {
    final $$PesananTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.pesanan,
      getReferencedColumn: (t) => t.kelasId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PesananTableFilterComposer(
            $db: $db,
            $table: $db.pesanan,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$KelasKecepatanTableOrderingComposer
    extends Composer<_$AppDatabase, $KelasKecepatanTable> {
  $$KelasKecepatanTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dibuatPada => $composableBuilder(
    column: $table.dibuatPada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nama => $composableBuilder(
    column: $table.nama,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get prioritas => $composableBuilder(
    column: $table.prioritas,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get jenisBiaya => $composableBuilder(
    column: $table.jenisBiaya,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get nilaiBiaya => $composableBuilder(
    column: $table.nilaiBiaya,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get janjiMinimumJam => $composableBuilder(
    column: $table.janjiMinimumJam,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get bolehMenyalip => $composableBuilder(
    column: $table.bolehMenyalip,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get warna => $composableBuilder(
    column: $table.warna,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get nonaktif => $composableBuilder(
    column: $table.nonaktif,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$KelasKecepatanTableAnnotationComposer
    extends Composer<_$AppDatabase, $KelasKecepatanTable> {
  $$KelasKecepatanTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get dibuatPada => $composableBuilder(
    column: $table.dibuatPada,
    builder: (column) => column,
  );

  GeneratedColumn<int> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => column,
  );

  GeneratedColumn<String> get nama =>
      $composableBuilder(column: $table.nama, builder: (column) => column);

  GeneratedColumn<int> get prioritas =>
      $composableBuilder(column: $table.prioritas, builder: (column) => column);

  GeneratedColumn<String> get jenisBiaya => $composableBuilder(
    column: $table.jenisBiaya,
    builder: (column) => column,
  );

  GeneratedColumn<int> get nilaiBiaya => $composableBuilder(
    column: $table.nilaiBiaya,
    builder: (column) => column,
  );

  GeneratedColumn<int> get janjiMinimumJam => $composableBuilder(
    column: $table.janjiMinimumJam,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get bolehMenyalip => $composableBuilder(
    column: $table.bolehMenyalip,
    builder: (column) => column,
  );

  GeneratedColumn<String> get warna =>
      $composableBuilder(column: $table.warna, builder: (column) => column);

  GeneratedColumn<bool> get nonaktif =>
      $composableBuilder(column: $table.nonaktif, builder: (column) => column);

  Expression<T> layananPascaCuciRefs<T extends Object>(
    Expression<T> Function($$LayananPascaCuciTableAnnotationComposer a) f,
  ) {
    final $$LayananPascaCuciTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.layananPascaCuci,
      getReferencedColumn: (t) => t.kelasId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LayananPascaCuciTableAnnotationComposer(
            $db: $db,
            $table: $db.layananPascaCuci,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> layananBiayaKelasRefs<T extends Object>(
    Expression<T> Function($$LayananBiayaKelasTableAnnotationComposer a) f,
  ) {
    final $$LayananBiayaKelasTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.layananBiayaKelas,
          getReferencedColumn: (t) => t.kelasId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$LayananBiayaKelasTableAnnotationComposer(
                $db: $db,
                $table: $db.layananBiayaKelas,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> pesananRefs<T extends Object>(
    Expression<T> Function($$PesananTableAnnotationComposer a) f,
  ) {
    final $$PesananTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.pesanan,
      getReferencedColumn: (t) => t.kelasId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PesananTableAnnotationComposer(
            $db: $db,
            $table: $db.pesanan,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$KelasKecepatanTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $KelasKecepatanTable,
          KelasKecepatanRow,
          $$KelasKecepatanTableFilterComposer,
          $$KelasKecepatanTableOrderingComposer,
          $$KelasKecepatanTableAnnotationComposer,
          $$KelasKecepatanTableCreateCompanionBuilder,
          $$KelasKecepatanTableUpdateCompanionBuilder,
          (KelasKecepatanRow, $$KelasKecepatanTableReferences),
          KelasKecepatanRow,
          PrefetchHooks Function({
            bool layananPascaCuciRefs,
            bool layananBiayaKelasRefs,
            bool pesananRefs,
          })
        > {
  $$KelasKecepatanTableTableManager(
    _$AppDatabase db,
    $KelasKecepatanTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$KelasKecepatanTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$KelasKecepatanTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$KelasKecepatanTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> dibuatPada = const Value.absent(),
                Value<int> diubahPada = const Value.absent(),
                Value<String> nama = const Value.absent(),
                Value<int> prioritas = const Value.absent(),
                Value<String> jenisBiaya = const Value.absent(),
                Value<int> nilaiBiaya = const Value.absent(),
                Value<int> janjiMinimumJam = const Value.absent(),
                Value<bool> bolehMenyalip = const Value.absent(),
                Value<String?> warna = const Value.absent(),
                Value<bool> nonaktif = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => KelasKecepatanCompanion(
                id: id,
                dibuatPada: dibuatPada,
                diubahPada: diubahPada,
                nama: nama,
                prioritas: prioritas,
                jenisBiaya: jenisBiaya,
                nilaiBiaya: nilaiBiaya,
                janjiMinimumJam: janjiMinimumJam,
                bolehMenyalip: bolehMenyalip,
                warna: warna,
                nonaktif: nonaktif,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> dibuatPada = const Value.absent(),
                Value<int> diubahPada = const Value.absent(),
                required String nama,
                required int prioritas,
                Value<String> jenisBiaya = const Value.absent(),
                Value<int> nilaiBiaya = const Value.absent(),
                required int janjiMinimumJam,
                Value<bool> bolehMenyalip = const Value.absent(),
                Value<String?> warna = const Value.absent(),
                Value<bool> nonaktif = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => KelasKecepatanCompanion.insert(
                id: id,
                dibuatPada: dibuatPada,
                diubahPada: diubahPada,
                nama: nama,
                prioritas: prioritas,
                jenisBiaya: jenisBiaya,
                nilaiBiaya: nilaiBiaya,
                janjiMinimumJam: janjiMinimumJam,
                bolehMenyalip: bolehMenyalip,
                warna: warna,
                nonaktif: nonaktif,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$KelasKecepatanTable, KelasKecepatanRow>(table),
                  $$KelasKecepatanTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                layananPascaCuciRefs = false,
                layananBiayaKelasRefs = false,
                pesananRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (layananPascaCuciRefs) db.layananPascaCuci,
                    if (layananBiayaKelasRefs) db.layananBiayaKelas,
                    if (pesananRefs) db.pesanan,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (layananPascaCuciRefs)
                        await $_getPrefetchedDataByColumns<
                          KelasKecepatanRow,
                          $KelasKecepatanTable,
                          LayananPascaCuciRow,
                          $LayananPascaCuciTable
                        >(
                          currentTable: table,
                          referencedTable: $$KelasKecepatanTableReferences
                              ._layananPascaCuciRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$KelasKecepatanTableReferences(
                                db,
                                table,
                                p0,
                              ).layananPascaCuciRefs,
                          currentColumn: 'id',
                          referencedColumn: 'kelas_id',
                          typedResults: items,
                        ),
                      if (layananBiayaKelasRefs)
                        await $_getPrefetchedDataByColumns<
                          KelasKecepatanRow,
                          $KelasKecepatanTable,
                          LayananBiayaKelasRow,
                          $LayananBiayaKelasTable
                        >(
                          currentTable: table,
                          referencedTable: $$KelasKecepatanTableReferences
                              ._layananBiayaKelasRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$KelasKecepatanTableReferences(
                                db,
                                table,
                                p0,
                              ).layananBiayaKelasRefs,
                          currentColumn: 'id',
                          referencedColumn: 'kelas_id',
                          typedResults: items,
                        ),
                      if (pesananRefs)
                        await $_getPrefetchedDataByColumns<
                          KelasKecepatanRow,
                          $KelasKecepatanTable,
                          PesananRow,
                          $PesananTable
                        >(
                          currentTable: table,
                          referencedTable: $$KelasKecepatanTableReferences
                              ._pesananRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$KelasKecepatanTableReferences(
                                db,
                                table,
                                p0,
                              ).pesananRefs,
                          currentColumn: 'id',
                          referencedColumn: 'kelas_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$KelasKecepatanTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $KelasKecepatanTable,
      KelasKecepatanRow,
      $$KelasKecepatanTableFilterComposer,
      $$KelasKecepatanTableOrderingComposer,
      $$KelasKecepatanTableAnnotationComposer,
      $$KelasKecepatanTableCreateCompanionBuilder,
      $$KelasKecepatanTableUpdateCompanionBuilder,
      (KelasKecepatanRow, $$KelasKecepatanTableReferences),
      KelasKecepatanRow,
      PrefetchHooks Function({
        bool layananPascaCuciRefs,
        bool layananBiayaKelasRefs,
        bool pesananRefs,
      })
    >;
typedef $$SatuanHitungTableCreateCompanionBuilder =
    SatuanHitungCompanion Function({
      Value<String> id,
      Value<int> dibuatPada,
      Value<int> diubahPada,
      required String nama,
      Value<bool> nonaktif,
      Value<int> rowid,
    });
typedef $$SatuanHitungTableUpdateCompanionBuilder =
    SatuanHitungCompanion Function({
      Value<String> id,
      Value<int> dibuatPada,
      Value<int> diubahPada,
      Value<String> nama,
      Value<bool> nonaktif,
      Value<int> rowid,
    });

final class $$SatuanHitungTableReferences
    extends BaseReferences<_$AppDatabase, $SatuanHitungTable, SatuanHitungRow> {
  $$SatuanHitungTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$LayananTable, List<LayananRow>> _layananRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.layanan,
    aliasName: 'satuan_hitung__id__layanan__satuan_hitung_id',
  );

  $$LayananTableProcessedTableManager get layananRefs {
    final manager = $$LayananTableTableManager(
      $_db,
      $_db.layanan,
    ).filter((f) => f.satuanHitungId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_layananRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$SatuanHitungTableFilterComposer
    extends Composer<_$AppDatabase, $SatuanHitungTable> {
  $$SatuanHitungTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dibuatPada => $composableBuilder(
    column: $table.dibuatPada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nama => $composableBuilder(
    column: $table.nama,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get nonaktif => $composableBuilder(
    column: $table.nonaktif,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> layananRefs(
    Expression<bool> Function($$LayananTableFilterComposer f) f,
  ) {
    final $$LayananTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.layanan,
      getReferencedColumn: (t) => t.satuanHitungId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LayananTableFilterComposer(
            $db: $db,
            $table: $db.layanan,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SatuanHitungTableOrderingComposer
    extends Composer<_$AppDatabase, $SatuanHitungTable> {
  $$SatuanHitungTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dibuatPada => $composableBuilder(
    column: $table.dibuatPada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nama => $composableBuilder(
    column: $table.nama,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get nonaktif => $composableBuilder(
    column: $table.nonaktif,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SatuanHitungTableAnnotationComposer
    extends Composer<_$AppDatabase, $SatuanHitungTable> {
  $$SatuanHitungTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get dibuatPada => $composableBuilder(
    column: $table.dibuatPada,
    builder: (column) => column,
  );

  GeneratedColumn<int> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => column,
  );

  GeneratedColumn<String> get nama =>
      $composableBuilder(column: $table.nama, builder: (column) => column);

  GeneratedColumn<bool> get nonaktif =>
      $composableBuilder(column: $table.nonaktif, builder: (column) => column);

  Expression<T> layananRefs<T extends Object>(
    Expression<T> Function($$LayananTableAnnotationComposer a) f,
  ) {
    final $$LayananTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.layanan,
      getReferencedColumn: (t) => t.satuanHitungId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LayananTableAnnotationComposer(
            $db: $db,
            $table: $db.layanan,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SatuanHitungTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SatuanHitungTable,
          SatuanHitungRow,
          $$SatuanHitungTableFilterComposer,
          $$SatuanHitungTableOrderingComposer,
          $$SatuanHitungTableAnnotationComposer,
          $$SatuanHitungTableCreateCompanionBuilder,
          $$SatuanHitungTableUpdateCompanionBuilder,
          (SatuanHitungRow, $$SatuanHitungTableReferences),
          SatuanHitungRow,
          PrefetchHooks Function({bool layananRefs})
        > {
  $$SatuanHitungTableTableManager(_$AppDatabase db, $SatuanHitungTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SatuanHitungTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SatuanHitungTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SatuanHitungTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> dibuatPada = const Value.absent(),
                Value<int> diubahPada = const Value.absent(),
                Value<String> nama = const Value.absent(),
                Value<bool> nonaktif = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SatuanHitungCompanion(
                id: id,
                dibuatPada: dibuatPada,
                diubahPada: diubahPada,
                nama: nama,
                nonaktif: nonaktif,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> dibuatPada = const Value.absent(),
                Value<int> diubahPada = const Value.absent(),
                required String nama,
                Value<bool> nonaktif = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SatuanHitungCompanion.insert(
                id: id,
                dibuatPada: dibuatPada,
                diubahPada: diubahPada,
                nama: nama,
                nonaktif: nonaktif,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SatuanHitungTable, SatuanHitungRow>(table),
                  $$SatuanHitungTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({layananRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (layananRefs) db.layanan],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (layananRefs)
                    await $_getPrefetchedDataByColumns<
                      SatuanHitungRow,
                      $SatuanHitungTable,
                      LayananRow,
                      $LayananTable
                    >(
                      currentTable: table,
                      referencedTable: $$SatuanHitungTableReferences
                          ._layananRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$SatuanHitungTableReferences(
                            db,
                            table,
                            p0,
                          ).layananRefs,
                      currentColumn: 'id',
                      referencedColumn: 'satuan_hitung_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$SatuanHitungTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SatuanHitungTable,
      SatuanHitungRow,
      $$SatuanHitungTableFilterComposer,
      $$SatuanHitungTableOrderingComposer,
      $$SatuanHitungTableAnnotationComposer,
      $$SatuanHitungTableCreateCompanionBuilder,
      $$SatuanHitungTableUpdateCompanionBuilder,
      (SatuanHitungRow, $$SatuanHitungTableReferences),
      SatuanHitungRow,
      PrefetchHooks Function({bool layananRefs})
    >;
typedef $$LayananTableCreateCompanionBuilder = LayananCompanion Function({
  Value<String> id,
  Value<int> dibuatPada,
  Value<int> diubahPada,
  required String nama,
  Value<String> kategori,
  required String tipe,
  required int hargaRp,
  Value<int> beratMinimalG,
  Value<int> pembulatanG,
  Value<String?> satuanHitungId,
  Value<bool> izinkanDesimal,
  Value<bool> pakaiMesin,
  Value<int?> bobotSetaraG,
  Value<bool> nonaktif,
  Value<int> rowid,
});
typedef $$LayananTableUpdateCompanionBuilder = LayananCompanion Function({
  Value<String> id,
  Value<int> dibuatPada,
  Value<int> diubahPada,
  Value<String> nama,
  Value<String> kategori,
  Value<String> tipe,
  Value<int> hargaRp,
  Value<int> beratMinimalG,
  Value<int> pembulatanG,
  Value<String?> satuanHitungId,
  Value<bool> izinkanDesimal,
  Value<bool> pakaiMesin,
  Value<int?> bobotSetaraG,
  Value<bool> nonaktif,
  Value<int> rowid,
});

final class $$LayananTableReferences
    extends BaseReferences<_$AppDatabase, $LayananTable, LayananRow> {
  $$LayananTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $SatuanHitungTable _satuanHitungIdTable(_$AppDatabase db) => db
      .satuanHitung
      .createAlias('layanan__satuan_hitung_id__satuan_hitung__id');

  $$SatuanHitungTableProcessedTableManager? get satuanHitungId {
    final $_column = $_itemColumn<String>('satuan_hitung_id');
    if ($_column == null) return null;
    final manager = $$SatuanHitungTableTableManager(
      $_db,
      $_db.satuanHitung,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_satuanHitungIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$LayananPascaCuciTable, List<LayananPascaCuciRow>>
  _layananPascaCuciRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.layananPascaCuci,
    aliasName: 'layanan__id__layanan_pasca_cuci__layanan_id',
  );

  $$LayananPascaCuciTableProcessedTableManager get layananPascaCuciRefs {
    final manager = $$LayananPascaCuciTableTableManager(
      $_db,
      $_db.layananPascaCuci,
    ).filter((f) => f.layananId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _layananPascaCuciRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $LayananBiayaKelasTable,
    List<LayananBiayaKelasRow>
  >
  _layananBiayaKelasRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.layananBiayaKelas,
        aliasName: 'layanan__id__layanan_biaya_kelas__layanan_id',
      );

  $$LayananBiayaKelasTableProcessedTableManager get layananBiayaKelasRefs {
    final manager = $$LayananBiayaKelasTableTableManager(
      $_db,
      $_db.layananBiayaKelas,
    ).filter((f) => f.layananId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _layananBiayaKelasRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ItemPesananTable, List<ItemPesananRow>>
  _itemPesananRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.itemPesanan,
    aliasName: 'layanan__id__item_pesanan__layanan_id',
  );

  $$ItemPesananTableProcessedTableManager get itemPesananRefs {
    final manager = $$ItemPesananTableTableManager(
      $_db,
      $_db.itemPesanan,
    ).filter((f) => f.layananId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_itemPesananRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$LayananTableFilterComposer
    extends Composer<_$AppDatabase, $LayananTable> {
  $$LayananTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dibuatPada => $composableBuilder(
    column: $table.dibuatPada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nama => $composableBuilder(
    column: $table.nama,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kategori => $composableBuilder(
    column: $table.kategori,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tipe => $composableBuilder(
    column: $table.tipe,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get hargaRp => $composableBuilder(
    column: $table.hargaRp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get beratMinimalG => $composableBuilder(
    column: $table.beratMinimalG,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get pembulatanG => $composableBuilder(
    column: $table.pembulatanG,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get izinkanDesimal => $composableBuilder(
    column: $table.izinkanDesimal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get pakaiMesin => $composableBuilder(
    column: $table.pakaiMesin,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get bobotSetaraG => $composableBuilder(
    column: $table.bobotSetaraG,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get nonaktif => $composableBuilder(
    column: $table.nonaktif,
    builder: (column) => ColumnFilters(column),
  );

  $$SatuanHitungTableFilterComposer get satuanHitungId {
    final $$SatuanHitungTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.satuanHitungId,
      referencedTable: $db.satuanHitung,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SatuanHitungTableFilterComposer(
            $db: $db,
            $table: $db.satuanHitung,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> layananPascaCuciRefs(
    Expression<bool> Function($$LayananPascaCuciTableFilterComposer f) f,
  ) {
    final $$LayananPascaCuciTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.layananPascaCuci,
      getReferencedColumn: (t) => t.layananId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LayananPascaCuciTableFilterComposer(
            $db: $db,
            $table: $db.layananPascaCuci,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> layananBiayaKelasRefs(
    Expression<bool> Function($$LayananBiayaKelasTableFilterComposer f) f,
  ) {
    final $$LayananBiayaKelasTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.layananBiayaKelas,
      getReferencedColumn: (t) => t.layananId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LayananBiayaKelasTableFilterComposer(
            $db: $db,
            $table: $db.layananBiayaKelas,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> itemPesananRefs(
    Expression<bool> Function($$ItemPesananTableFilterComposer f) f,
  ) {
    final $$ItemPesananTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.itemPesanan,
      getReferencedColumn: (t) => t.layananId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ItemPesananTableFilterComposer(
            $db: $db,
            $table: $db.itemPesanan,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$LayananTableOrderingComposer
    extends Composer<_$AppDatabase, $LayananTable> {
  $$LayananTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dibuatPada => $composableBuilder(
    column: $table.dibuatPada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nama => $composableBuilder(
    column: $table.nama,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kategori => $composableBuilder(
    column: $table.kategori,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tipe => $composableBuilder(
    column: $table.tipe,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get hargaRp => $composableBuilder(
    column: $table.hargaRp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get beratMinimalG => $composableBuilder(
    column: $table.beratMinimalG,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get pembulatanG => $composableBuilder(
    column: $table.pembulatanG,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get izinkanDesimal => $composableBuilder(
    column: $table.izinkanDesimal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get pakaiMesin => $composableBuilder(
    column: $table.pakaiMesin,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get bobotSetaraG => $composableBuilder(
    column: $table.bobotSetaraG,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get nonaktif => $composableBuilder(
    column: $table.nonaktif,
    builder: (column) => ColumnOrderings(column),
  );

  $$SatuanHitungTableOrderingComposer get satuanHitungId {
    final $$SatuanHitungTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.satuanHitungId,
      referencedTable: $db.satuanHitung,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SatuanHitungTableOrderingComposer(
            $db: $db,
            $table: $db.satuanHitung,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LayananTableAnnotationComposer
    extends Composer<_$AppDatabase, $LayananTable> {
  $$LayananTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get dibuatPada => $composableBuilder(
    column: $table.dibuatPada,
    builder: (column) => column,
  );

  GeneratedColumn<int> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => column,
  );

  GeneratedColumn<String> get nama =>
      $composableBuilder(column: $table.nama, builder: (column) => column);

  GeneratedColumn<String> get kategori =>
      $composableBuilder(column: $table.kategori, builder: (column) => column);

  GeneratedColumn<String> get tipe =>
      $composableBuilder(column: $table.tipe, builder: (column) => column);

  GeneratedColumn<int> get hargaRp =>
      $composableBuilder(column: $table.hargaRp, builder: (column) => column);

  GeneratedColumn<int> get beratMinimalG => $composableBuilder(
    column: $table.beratMinimalG,
    builder: (column) => column,
  );

  GeneratedColumn<int> get pembulatanG => $composableBuilder(
    column: $table.pembulatanG,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get izinkanDesimal => $composableBuilder(
    column: $table.izinkanDesimal,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get pakaiMesin => $composableBuilder(
    column: $table.pakaiMesin,
    builder: (column) => column,
  );

  GeneratedColumn<int> get bobotSetaraG => $composableBuilder(
    column: $table.bobotSetaraG,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get nonaktif =>
      $composableBuilder(column: $table.nonaktif, builder: (column) => column);

  $$SatuanHitungTableAnnotationComposer get satuanHitungId {
    final $$SatuanHitungTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.satuanHitungId,
      referencedTable: $db.satuanHitung,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SatuanHitungTableAnnotationComposer(
            $db: $db,
            $table: $db.satuanHitung,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> layananPascaCuciRefs<T extends Object>(
    Expression<T> Function($$LayananPascaCuciTableAnnotationComposer a) f,
  ) {
    final $$LayananPascaCuciTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.layananPascaCuci,
      getReferencedColumn: (t) => t.layananId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LayananPascaCuciTableAnnotationComposer(
            $db: $db,
            $table: $db.layananPascaCuci,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> layananBiayaKelasRefs<T extends Object>(
    Expression<T> Function($$LayananBiayaKelasTableAnnotationComposer a) f,
  ) {
    final $$LayananBiayaKelasTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.layananBiayaKelas,
          getReferencedColumn: (t) => t.layananId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$LayananBiayaKelasTableAnnotationComposer(
                $db: $db,
                $table: $db.layananBiayaKelas,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> itemPesananRefs<T extends Object>(
    Expression<T> Function($$ItemPesananTableAnnotationComposer a) f,
  ) {
    final $$ItemPesananTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.itemPesanan,
      getReferencedColumn: (t) => t.layananId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ItemPesananTableAnnotationComposer(
            $db: $db,
            $table: $db.itemPesanan,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$LayananTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LayananTable,
          LayananRow,
          $$LayananTableFilterComposer,
          $$LayananTableOrderingComposer,
          $$LayananTableAnnotationComposer,
          $$LayananTableCreateCompanionBuilder,
          $$LayananTableUpdateCompanionBuilder,
          (LayananRow, $$LayananTableReferences),
          LayananRow,
          PrefetchHooks Function({
            bool satuanHitungId,
            bool layananPascaCuciRefs,
            bool layananBiayaKelasRefs,
            bool itemPesananRefs,
          })
        > {
  $$LayananTableTableManager(_$AppDatabase db, $LayananTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LayananTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LayananTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LayananTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> dibuatPada = const Value.absent(),
                Value<int> diubahPada = const Value.absent(),
                Value<String> nama = const Value.absent(),
                Value<String> kategori = const Value.absent(),
                Value<String> tipe = const Value.absent(),
                Value<int> hargaRp = const Value.absent(),
                Value<int> beratMinimalG = const Value.absent(),
                Value<int> pembulatanG = const Value.absent(),
                Value<String?> satuanHitungId = const Value.absent(),
                Value<bool> izinkanDesimal = const Value.absent(),
                Value<bool> pakaiMesin = const Value.absent(),
                Value<int?> bobotSetaraG = const Value.absent(),
                Value<bool> nonaktif = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LayananCompanion(
                id: id,
                dibuatPada: dibuatPada,
                diubahPada: diubahPada,
                nama: nama,
                kategori: kategori,
                tipe: tipe,
                hargaRp: hargaRp,
                beratMinimalG: beratMinimalG,
                pembulatanG: pembulatanG,
                satuanHitungId: satuanHitungId,
                izinkanDesimal: izinkanDesimal,
                pakaiMesin: pakaiMesin,
                bobotSetaraG: bobotSetaraG,
                nonaktif: nonaktif,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> dibuatPada = const Value.absent(),
                Value<int> diubahPada = const Value.absent(),
                required String nama,
                Value<String> kategori = const Value.absent(),
                required String tipe,
                required int hargaRp,
                Value<int> beratMinimalG = const Value.absent(),
                Value<int> pembulatanG = const Value.absent(),
                Value<String?> satuanHitungId = const Value.absent(),
                Value<bool> izinkanDesimal = const Value.absent(),
                Value<bool> pakaiMesin = const Value.absent(),
                Value<int?> bobotSetaraG = const Value.absent(),
                Value<bool> nonaktif = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LayananCompanion.insert(
                id: id,
                dibuatPada: dibuatPada,
                diubahPada: diubahPada,
                nama: nama,
                kategori: kategori,
                tipe: tipe,
                hargaRp: hargaRp,
                beratMinimalG: beratMinimalG,
                pembulatanG: pembulatanG,
                satuanHitungId: satuanHitungId,
                izinkanDesimal: izinkanDesimal,
                pakaiMesin: pakaiMesin,
                bobotSetaraG: bobotSetaraG,
                nonaktif: nonaktif,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LayananTable, LayananRow>(table),
                  $$LayananTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                satuanHitungId = false,
                layananPascaCuciRefs = false,
                layananBiayaKelasRefs = false,
                itemPesananRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (layananPascaCuciRefs) db.layananPascaCuci,
                    if (layananBiayaKelasRefs) db.layananBiayaKelas,
                    if (itemPesananRefs) db.itemPesanan,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (satuanHitungId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.satuanHitungId,
                            referencedTable: $$LayananTableReferences
                                ._satuanHitungIdTable(db),
                            referencedColumn: $$LayananTableReferences
                                ._satuanHitungIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (layananPascaCuciRefs)
                        await $_getPrefetchedDataByColumns<
                          LayananRow,
                          $LayananTable,
                          LayananPascaCuciRow,
                          $LayananPascaCuciTable
                        >(
                          currentTable: table,
                          referencedTable: $$LayananTableReferences
                              ._layananPascaCuciRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$LayananTableReferences(
                                db,
                                table,
                                p0,
                              ).layananPascaCuciRefs,
                          currentColumn: 'id',
                          referencedColumn: 'layanan_id',
                          typedResults: items,
                        ),
                      if (layananBiayaKelasRefs)
                        await $_getPrefetchedDataByColumns<
                          LayananRow,
                          $LayananTable,
                          LayananBiayaKelasRow,
                          $LayananBiayaKelasTable
                        >(
                          currentTable: table,
                          referencedTable: $$LayananTableReferences
                              ._layananBiayaKelasRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$LayananTableReferences(
                                db,
                                table,
                                p0,
                              ).layananBiayaKelasRefs,
                          currentColumn: 'id',
                          referencedColumn: 'layanan_id',
                          typedResults: items,
                        ),
                      if (itemPesananRefs)
                        await $_getPrefetchedDataByColumns<
                          LayananRow,
                          $LayananTable,
                          ItemPesananRow,
                          $ItemPesananTable
                        >(
                          currentTable: table,
                          referencedTable: $$LayananTableReferences
                              ._itemPesananRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$LayananTableReferences(
                                db,
                                table,
                                p0,
                              ).itemPesananRefs,
                          currentColumn: 'id',
                          referencedColumn: 'layanan_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$LayananTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LayananTable,
      LayananRow,
      $$LayananTableFilterComposer,
      $$LayananTableOrderingComposer,
      $$LayananTableAnnotationComposer,
      $$LayananTableCreateCompanionBuilder,
      $$LayananTableUpdateCompanionBuilder,
      (LayananRow, $$LayananTableReferences),
      LayananRow,
      PrefetchHooks Function({
        bool satuanHitungId,
        bool layananPascaCuciRefs,
        bool layananBiayaKelasRefs,
        bool itemPesananRefs,
      })
    >;
typedef $$LayananPascaCuciTableCreateCompanionBuilder =
    LayananPascaCuciCompanion Function({
      Value<int> dibuatPada,
      Value<int> diubahPada,
      required String layananId,
      required String kelasId,
      required int durasiMenit,
      Value<int> rowid,
    });
typedef $$LayananPascaCuciTableUpdateCompanionBuilder =
    LayananPascaCuciCompanion Function({
      Value<int> dibuatPada,
      Value<int> diubahPada,
      Value<String> layananId,
      Value<String> kelasId,
      Value<int> durasiMenit,
      Value<int> rowid,
    });

final class $$LayananPascaCuciTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $LayananPascaCuciTable,
          LayananPascaCuciRow
        > {
  $$LayananPascaCuciTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $LayananTable _layananIdTable(_$AppDatabase db) =>
      db.layanan.createAlias('layanan_pasca_cuci__layanan_id__layanan__id');

  $$LayananTableProcessedTableManager get layananId {
    final $_column = $_itemColumn<String>('layanan_id')!;

    final manager = $$LayananTableTableManager(
      $_db,
      $_db.layanan,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_layananIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $KelasKecepatanTable _kelasIdTable(_$AppDatabase db) => db
      .kelasKecepatan
      .createAlias('layanan_pasca_cuci__kelas_id__kelas_kecepatan__id');

  $$KelasKecepatanTableProcessedTableManager get kelasId {
    final $_column = $_itemColumn<String>('kelas_id')!;

    final manager = $$KelasKecepatanTableTableManager(
      $_db,
      $_db.kelasKecepatan,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_kelasIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$LayananPascaCuciTableFilterComposer
    extends Composer<_$AppDatabase, $LayananPascaCuciTable> {
  $$LayananPascaCuciTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get dibuatPada => $composableBuilder(
    column: $table.dibuatPada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get durasiMenit => $composableBuilder(
    column: $table.durasiMenit,
    builder: (column) => ColumnFilters(column),
  );

  $$LayananTableFilterComposer get layananId {
    final $$LayananTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.layananId,
      referencedTable: $db.layanan,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LayananTableFilterComposer(
            $db: $db,
            $table: $db.layanan,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$KelasKecepatanTableFilterComposer get kelasId {
    final $$KelasKecepatanTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.kelasId,
      referencedTable: $db.kelasKecepatan,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$KelasKecepatanTableFilterComposer(
            $db: $db,
            $table: $db.kelasKecepatan,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LayananPascaCuciTableOrderingComposer
    extends Composer<_$AppDatabase, $LayananPascaCuciTable> {
  $$LayananPascaCuciTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get dibuatPada => $composableBuilder(
    column: $table.dibuatPada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get durasiMenit => $composableBuilder(
    column: $table.durasiMenit,
    builder: (column) => ColumnOrderings(column),
  );

  $$LayananTableOrderingComposer get layananId {
    final $$LayananTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.layananId,
      referencedTable: $db.layanan,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LayananTableOrderingComposer(
            $db: $db,
            $table: $db.layanan,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$KelasKecepatanTableOrderingComposer get kelasId {
    final $$KelasKecepatanTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.kelasId,
      referencedTable: $db.kelasKecepatan,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$KelasKecepatanTableOrderingComposer(
            $db: $db,
            $table: $db.kelasKecepatan,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LayananPascaCuciTableAnnotationComposer
    extends Composer<_$AppDatabase, $LayananPascaCuciTable> {
  $$LayananPascaCuciTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get dibuatPada => $composableBuilder(
    column: $table.dibuatPada,
    builder: (column) => column,
  );

  GeneratedColumn<int> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => column,
  );

  GeneratedColumn<int> get durasiMenit => $composableBuilder(
    column: $table.durasiMenit,
    builder: (column) => column,
  );

  $$LayananTableAnnotationComposer get layananId {
    final $$LayananTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.layananId,
      referencedTable: $db.layanan,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LayananTableAnnotationComposer(
            $db: $db,
            $table: $db.layanan,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$KelasKecepatanTableAnnotationComposer get kelasId {
    final $$KelasKecepatanTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.kelasId,
      referencedTable: $db.kelasKecepatan,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$KelasKecepatanTableAnnotationComposer(
            $db: $db,
            $table: $db.kelasKecepatan,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LayananPascaCuciTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LayananPascaCuciTable,
          LayananPascaCuciRow,
          $$LayananPascaCuciTableFilterComposer,
          $$LayananPascaCuciTableOrderingComposer,
          $$LayananPascaCuciTableAnnotationComposer,
          $$LayananPascaCuciTableCreateCompanionBuilder,
          $$LayananPascaCuciTableUpdateCompanionBuilder,
          (LayananPascaCuciRow, $$LayananPascaCuciTableReferences),
          LayananPascaCuciRow,
          PrefetchHooks Function({bool layananId, bool kelasId})
        > {
  $$LayananPascaCuciTableTableManager(
    _$AppDatabase db,
    $LayananPascaCuciTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LayananPascaCuciTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LayananPascaCuciTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LayananPascaCuciTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> dibuatPada = const Value.absent(),
                Value<int> diubahPada = const Value.absent(),
                Value<String> layananId = const Value.absent(),
                Value<String> kelasId = const Value.absent(),
                Value<int> durasiMenit = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LayananPascaCuciCompanion(
                dibuatPada: dibuatPada,
                diubahPada: diubahPada,
                layananId: layananId,
                kelasId: kelasId,
                durasiMenit: durasiMenit,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<int> dibuatPada = const Value.absent(),
                Value<int> diubahPada = const Value.absent(),
                required String layananId,
                required String kelasId,
                required int durasiMenit,
                Value<int> rowid = const Value.absent(),
              }) => LayananPascaCuciCompanion.insert(
                dibuatPada: dibuatPada,
                diubahPada: diubahPada,
                layananId: layananId,
                kelasId: kelasId,
                durasiMenit: durasiMenit,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LayananPascaCuciTable, LayananPascaCuciRow>(
                    table,
                  ),
                  $$LayananPascaCuciTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({layananId = false, kelasId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (layananId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.layananId,
                        referencedTable: $$LayananPascaCuciTableReferences
                            ._layananIdTable(db),
                        referencedColumn: $$LayananPascaCuciTableReferences
                            ._layananIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (kelasId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.kelasId,
                        referencedTable: $$LayananPascaCuciTableReferences
                            ._kelasIdTable(db),
                        referencedColumn: $$LayananPascaCuciTableReferences
                            ._kelasIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$LayananPascaCuciTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LayananPascaCuciTable,
      LayananPascaCuciRow,
      $$LayananPascaCuciTableFilterComposer,
      $$LayananPascaCuciTableOrderingComposer,
      $$LayananPascaCuciTableAnnotationComposer,
      $$LayananPascaCuciTableCreateCompanionBuilder,
      $$LayananPascaCuciTableUpdateCompanionBuilder,
      (LayananPascaCuciRow, $$LayananPascaCuciTableReferences),
      LayananPascaCuciRow,
      PrefetchHooks Function({bool layananId, bool kelasId})
    >;
typedef $$LayananBiayaKelasTableCreateCompanionBuilder =
    LayananBiayaKelasCompanion Function({
      Value<int> dibuatPada,
      Value<int> diubahPada,
      required String layananId,
      required String kelasId,
      required String jenis,
      required int nilai,
      Value<int> rowid,
    });
typedef $$LayananBiayaKelasTableUpdateCompanionBuilder =
    LayananBiayaKelasCompanion Function({
      Value<int> dibuatPada,
      Value<int> diubahPada,
      Value<String> layananId,
      Value<String> kelasId,
      Value<String> jenis,
      Value<int> nilai,
      Value<int> rowid,
    });

final class $$LayananBiayaKelasTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $LayananBiayaKelasTable,
          LayananBiayaKelasRow
        > {
  $$LayananBiayaKelasTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $LayananTable _layananIdTable(_$AppDatabase db) =>
      db.layanan.createAlias('layanan_biaya_kelas__layanan_id__layanan__id');

  $$LayananTableProcessedTableManager get layananId {
    final $_column = $_itemColumn<String>('layanan_id')!;

    final manager = $$LayananTableTableManager(
      $_db,
      $_db.layanan,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_layananIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $KelasKecepatanTable _kelasIdTable(_$AppDatabase db) => db
      .kelasKecepatan
      .createAlias('layanan_biaya_kelas__kelas_id__kelas_kecepatan__id');

  $$KelasKecepatanTableProcessedTableManager get kelasId {
    final $_column = $_itemColumn<String>('kelas_id')!;

    final manager = $$KelasKecepatanTableTableManager(
      $_db,
      $_db.kelasKecepatan,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_kelasIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$LayananBiayaKelasTableFilterComposer
    extends Composer<_$AppDatabase, $LayananBiayaKelasTable> {
  $$LayananBiayaKelasTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get dibuatPada => $composableBuilder(
    column: $table.dibuatPada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get jenis => $composableBuilder(
    column: $table.jenis,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get nilai => $composableBuilder(
    column: $table.nilai,
    builder: (column) => ColumnFilters(column),
  );

  $$LayananTableFilterComposer get layananId {
    final $$LayananTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.layananId,
      referencedTable: $db.layanan,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LayananTableFilterComposer(
            $db: $db,
            $table: $db.layanan,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$KelasKecepatanTableFilterComposer get kelasId {
    final $$KelasKecepatanTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.kelasId,
      referencedTable: $db.kelasKecepatan,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$KelasKecepatanTableFilterComposer(
            $db: $db,
            $table: $db.kelasKecepatan,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LayananBiayaKelasTableOrderingComposer
    extends Composer<_$AppDatabase, $LayananBiayaKelasTable> {
  $$LayananBiayaKelasTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get dibuatPada => $composableBuilder(
    column: $table.dibuatPada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get jenis => $composableBuilder(
    column: $table.jenis,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get nilai => $composableBuilder(
    column: $table.nilai,
    builder: (column) => ColumnOrderings(column),
  );

  $$LayananTableOrderingComposer get layananId {
    final $$LayananTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.layananId,
      referencedTable: $db.layanan,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LayananTableOrderingComposer(
            $db: $db,
            $table: $db.layanan,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$KelasKecepatanTableOrderingComposer get kelasId {
    final $$KelasKecepatanTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.kelasId,
      referencedTable: $db.kelasKecepatan,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$KelasKecepatanTableOrderingComposer(
            $db: $db,
            $table: $db.kelasKecepatan,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LayananBiayaKelasTableAnnotationComposer
    extends Composer<_$AppDatabase, $LayananBiayaKelasTable> {
  $$LayananBiayaKelasTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get dibuatPada => $composableBuilder(
    column: $table.dibuatPada,
    builder: (column) => column,
  );

  GeneratedColumn<int> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => column,
  );

  GeneratedColumn<String> get jenis =>
      $composableBuilder(column: $table.jenis, builder: (column) => column);

  GeneratedColumn<int> get nilai =>
      $composableBuilder(column: $table.nilai, builder: (column) => column);

  $$LayananTableAnnotationComposer get layananId {
    final $$LayananTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.layananId,
      referencedTable: $db.layanan,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LayananTableAnnotationComposer(
            $db: $db,
            $table: $db.layanan,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$KelasKecepatanTableAnnotationComposer get kelasId {
    final $$KelasKecepatanTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.kelasId,
      referencedTable: $db.kelasKecepatan,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$KelasKecepatanTableAnnotationComposer(
            $db: $db,
            $table: $db.kelasKecepatan,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LayananBiayaKelasTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LayananBiayaKelasTable,
          LayananBiayaKelasRow,
          $$LayananBiayaKelasTableFilterComposer,
          $$LayananBiayaKelasTableOrderingComposer,
          $$LayananBiayaKelasTableAnnotationComposer,
          $$LayananBiayaKelasTableCreateCompanionBuilder,
          $$LayananBiayaKelasTableUpdateCompanionBuilder,
          (LayananBiayaKelasRow, $$LayananBiayaKelasTableReferences),
          LayananBiayaKelasRow,
          PrefetchHooks Function({bool layananId, bool kelasId})
        > {
  $$LayananBiayaKelasTableTableManager(
    _$AppDatabase db,
    $LayananBiayaKelasTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LayananBiayaKelasTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LayananBiayaKelasTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LayananBiayaKelasTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> dibuatPada = const Value.absent(),
                Value<int> diubahPada = const Value.absent(),
                Value<String> layananId = const Value.absent(),
                Value<String> kelasId = const Value.absent(),
                Value<String> jenis = const Value.absent(),
                Value<int> nilai = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LayananBiayaKelasCompanion(
                dibuatPada: dibuatPada,
                diubahPada: diubahPada,
                layananId: layananId,
                kelasId: kelasId,
                jenis: jenis,
                nilai: nilai,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<int> dibuatPada = const Value.absent(),
                Value<int> diubahPada = const Value.absent(),
                required String layananId,
                required String kelasId,
                required String jenis,
                required int nilai,
                Value<int> rowid = const Value.absent(),
              }) => LayananBiayaKelasCompanion.insert(
                dibuatPada: dibuatPada,
                diubahPada: diubahPada,
                layananId: layananId,
                kelasId: kelasId,
                jenis: jenis,
                nilai: nilai,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LayananBiayaKelasTable, LayananBiayaKelasRow>(
                    table,
                  ),
                  $$LayananBiayaKelasTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({layananId = false, kelasId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (layananId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.layananId,
                        referencedTable: $$LayananBiayaKelasTableReferences
                            ._layananIdTable(db),
                        referencedColumn: $$LayananBiayaKelasTableReferences
                            ._layananIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (kelasId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.kelasId,
                        referencedTable: $$LayananBiayaKelasTableReferences
                            ._kelasIdTable(db),
                        referencedColumn: $$LayananBiayaKelasTableReferences
                            ._kelasIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$LayananBiayaKelasTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LayananBiayaKelasTable,
      LayananBiayaKelasRow,
      $$LayananBiayaKelasTableFilterComposer,
      $$LayananBiayaKelasTableOrderingComposer,
      $$LayananBiayaKelasTableAnnotationComposer,
      $$LayananBiayaKelasTableCreateCompanionBuilder,
      $$LayananBiayaKelasTableUpdateCompanionBuilder,
      (LayananBiayaKelasRow, $$LayananBiayaKelasTableReferences),
      LayananBiayaKelasRow,
      PrefetchHooks Function({bool layananId, bool kelasId})
    >;
typedef $$MesinTableCreateCompanionBuilder = MesinCompanion Function({
  Value<String> id,
  Value<int> dibuatPada,
  Value<int> diubahPada,
  required String nama,
  required int urutan,
  required int kapasitasG,
  required int durasiSiklusMenit,
  Value<String> status,
  Value<int> rowid,
});
typedef $$MesinTableUpdateCompanionBuilder = MesinCompanion Function({
  Value<String> id,
  Value<int> dibuatPada,
  Value<int> diubahPada,
  Value<String> nama,
  Value<int> urutan,
  Value<int> kapasitasG,
  Value<int> durasiSiklusMenit,
  Value<String> status,
  Value<int> rowid,
});

final class $$MesinTableReferences
    extends BaseReferences<_$AppDatabase, $MesinTable, MesinRow> {
  $$MesinTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$PesananTable, List<PesananRow>> _pesananRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.pesanan,
    aliasName: 'mesin__id__pesanan__kunci_mesin_id',
  );

  $$PesananTableProcessedTableManager get pesananRefs {
    final manager = $$PesananTableTableManager(
      $_db,
      $_db.pesanan,
    ).filter((f) => f.kunciMesinId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_pesananRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$SiklusTable, List<SiklusRow>> _siklusRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.siklus,
    aliasName: 'mesin__id__siklus__mesin_id',
  );

  $$SiklusTableProcessedTableManager get siklusRefs {
    final manager = $$SiklusTableTableManager(
      $_db,
      $_db.siklus,
    ).filter((f) => f.mesinId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_siklusRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$MesinTableFilterComposer extends Composer<_$AppDatabase, $MesinTable> {
  $$MesinTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dibuatPada => $composableBuilder(
    column: $table.dibuatPada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nama => $composableBuilder(
    column: $table.nama,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get urutan => $composableBuilder(
    column: $table.urutan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get kapasitasG => $composableBuilder(
    column: $table.kapasitasG,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get durasiSiklusMenit => $composableBuilder(
    column: $table.durasiSiklusMenit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> pesananRefs(
    Expression<bool> Function($$PesananTableFilterComposer f) f,
  ) {
    final $$PesananTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.pesanan,
      getReferencedColumn: (t) => t.kunciMesinId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PesananTableFilterComposer(
            $db: $db,
            $table: $db.pesanan,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> siklusRefs(
    Expression<bool> Function($$SiklusTableFilterComposer f) f,
  ) {
    final $$SiklusTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.siklus,
      getReferencedColumn: (t) => t.mesinId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SiklusTableFilterComposer(
            $db: $db,
            $table: $db.siklus,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$MesinTableOrderingComposer
    extends Composer<_$AppDatabase, $MesinTable> {
  $$MesinTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dibuatPada => $composableBuilder(
    column: $table.dibuatPada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nama => $composableBuilder(
    column: $table.nama,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get urutan => $composableBuilder(
    column: $table.urutan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get kapasitasG => $composableBuilder(
    column: $table.kapasitasG,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get durasiSiklusMenit => $composableBuilder(
    column: $table.durasiSiklusMenit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MesinTableAnnotationComposer
    extends Composer<_$AppDatabase, $MesinTable> {
  $$MesinTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get dibuatPada => $composableBuilder(
    column: $table.dibuatPada,
    builder: (column) => column,
  );

  GeneratedColumn<int> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => column,
  );

  GeneratedColumn<String> get nama =>
      $composableBuilder(column: $table.nama, builder: (column) => column);

  GeneratedColumn<int> get urutan =>
      $composableBuilder(column: $table.urutan, builder: (column) => column);

  GeneratedColumn<int> get kapasitasG => $composableBuilder(
    column: $table.kapasitasG,
    builder: (column) => column,
  );

  GeneratedColumn<int> get durasiSiklusMenit => $composableBuilder(
    column: $table.durasiSiklusMenit,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  Expression<T> pesananRefs<T extends Object>(
    Expression<T> Function($$PesananTableAnnotationComposer a) f,
  ) {
    final $$PesananTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.pesanan,
      getReferencedColumn: (t) => t.kunciMesinId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PesananTableAnnotationComposer(
            $db: $db,
            $table: $db.pesanan,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> siklusRefs<T extends Object>(
    Expression<T> Function($$SiklusTableAnnotationComposer a) f,
  ) {
    final $$SiklusTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.siklus,
      getReferencedColumn: (t) => t.mesinId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SiklusTableAnnotationComposer(
            $db: $db,
            $table: $db.siklus,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$MesinTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MesinTable,
          MesinRow,
          $$MesinTableFilterComposer,
          $$MesinTableOrderingComposer,
          $$MesinTableAnnotationComposer,
          $$MesinTableCreateCompanionBuilder,
          $$MesinTableUpdateCompanionBuilder,
          (MesinRow, $$MesinTableReferences),
          MesinRow,
          PrefetchHooks Function({bool pesananRefs, bool siklusRefs})
        > {
  $$MesinTableTableManager(_$AppDatabase db, $MesinTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MesinTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MesinTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MesinTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> dibuatPada = const Value.absent(),
                Value<int> diubahPada = const Value.absent(),
                Value<String> nama = const Value.absent(),
                Value<int> urutan = const Value.absent(),
                Value<int> kapasitasG = const Value.absent(),
                Value<int> durasiSiklusMenit = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MesinCompanion(
                id: id,
                dibuatPada: dibuatPada,
                diubahPada: diubahPada,
                nama: nama,
                urutan: urutan,
                kapasitasG: kapasitasG,
                durasiSiklusMenit: durasiSiklusMenit,
                status: status,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> dibuatPada = const Value.absent(),
                Value<int> diubahPada = const Value.absent(),
                required String nama,
                required int urutan,
                required int kapasitasG,
                required int durasiSiklusMenit,
                Value<String> status = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MesinCompanion.insert(
                id: id,
                dibuatPada: dibuatPada,
                diubahPada: diubahPada,
                nama: nama,
                urutan: urutan,
                kapasitasG: kapasitasG,
                durasiSiklusMenit: durasiSiklusMenit,
                status: status,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MesinTable, MesinRow>(table),
                  $$MesinTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({pesananRefs = false, siklusRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (pesananRefs) db.pesanan,
                if (siklusRefs) db.siklus,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (pesananRefs)
                    await $_getPrefetchedDataByColumns<
                      MesinRow,
                      $MesinTable,
                      PesananRow,
                      $PesananTable
                    >(
                      currentTable: table,
                      referencedTable: $$MesinTableReferences._pesananRefsTable(
                        db,
                      ),
                      managerFromTypedResult: (p0) =>
                          $$MesinTableReferences(db, table, p0).pesananRefs,
                      currentColumn: 'id',
                      referencedColumn: 'kunci_mesin_id',
                      typedResults: items,
                    ),
                  if (siklusRefs)
                    await $_getPrefetchedDataByColumns<
                      MesinRow,
                      $MesinTable,
                      SiklusRow,
                      $SiklusTable
                    >(
                      currentTable: table,
                      referencedTable: $$MesinTableReferences._siklusRefsTable(
                        db,
                      ),
                      managerFromTypedResult: (p0) =>
                          $$MesinTableReferences(db, table, p0).siklusRefs,
                      currentColumn: 'id',
                      referencedColumn: 'mesin_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$MesinTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MesinTable,
      MesinRow,
      $$MesinTableFilterComposer,
      $$MesinTableOrderingComposer,
      $$MesinTableAnnotationComposer,
      $$MesinTableCreateCompanionBuilder,
      $$MesinTableUpdateCompanionBuilder,
      (MesinRow, $$MesinTableReferences),
      MesinRow,
      PrefetchHooks Function({bool pesananRefs, bool siklusRefs})
    >;
typedef $$KategoriPengeluaranTableCreateCompanionBuilder =
    KategoriPengeluaranCompanion Function({
      Value<String> id,
      Value<int> dibuatPada,
      Value<int> diubahPada,
      required String nama,
      Value<bool> nonaktif,
      Value<int> rowid,
    });
typedef $$KategoriPengeluaranTableUpdateCompanionBuilder =
    KategoriPengeluaranCompanion Function({
      Value<String> id,
      Value<int> dibuatPada,
      Value<int> diubahPada,
      Value<String> nama,
      Value<bool> nonaktif,
      Value<int> rowid,
    });

final class $$KategoriPengeluaranTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $KategoriPengeluaranTable,
          KategoriPengeluaranRow
        > {
  $$KategoriPengeluaranTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$PengeluaranTable, List<PengeluaranRow>>
  _pengeluaranRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.pengeluaran,
    aliasName: 'kategori_pengeluaran__id__pengeluaran__kategori_id',
  );

  $$PengeluaranTableProcessedTableManager get pengeluaranRefs {
    final manager = $$PengeluaranTableTableManager(
      $_db,
      $_db.pengeluaran,
    ).filter((f) => f.kategoriId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_pengeluaranRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$KategoriPengeluaranTableFilterComposer
    extends Composer<_$AppDatabase, $KategoriPengeluaranTable> {
  $$KategoriPengeluaranTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dibuatPada => $composableBuilder(
    column: $table.dibuatPada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nama => $composableBuilder(
    column: $table.nama,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get nonaktif => $composableBuilder(
    column: $table.nonaktif,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> pengeluaranRefs(
    Expression<bool> Function($$PengeluaranTableFilterComposer f) f,
  ) {
    final $$PengeluaranTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.pengeluaran,
      getReferencedColumn: (t) => t.kategoriId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PengeluaranTableFilterComposer(
            $db: $db,
            $table: $db.pengeluaran,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$KategoriPengeluaranTableOrderingComposer
    extends Composer<_$AppDatabase, $KategoriPengeluaranTable> {
  $$KategoriPengeluaranTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dibuatPada => $composableBuilder(
    column: $table.dibuatPada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nama => $composableBuilder(
    column: $table.nama,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get nonaktif => $composableBuilder(
    column: $table.nonaktif,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$KategoriPengeluaranTableAnnotationComposer
    extends Composer<_$AppDatabase, $KategoriPengeluaranTable> {
  $$KategoriPengeluaranTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get dibuatPada => $composableBuilder(
    column: $table.dibuatPada,
    builder: (column) => column,
  );

  GeneratedColumn<int> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => column,
  );

  GeneratedColumn<String> get nama =>
      $composableBuilder(column: $table.nama, builder: (column) => column);

  GeneratedColumn<bool> get nonaktif =>
      $composableBuilder(column: $table.nonaktif, builder: (column) => column);

  Expression<T> pengeluaranRefs<T extends Object>(
    Expression<T> Function($$PengeluaranTableAnnotationComposer a) f,
  ) {
    final $$PengeluaranTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.pengeluaran,
      getReferencedColumn: (t) => t.kategoriId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PengeluaranTableAnnotationComposer(
            $db: $db,
            $table: $db.pengeluaran,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$KategoriPengeluaranTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $KategoriPengeluaranTable,
          KategoriPengeluaranRow,
          $$KategoriPengeluaranTableFilterComposer,
          $$KategoriPengeluaranTableOrderingComposer,
          $$KategoriPengeluaranTableAnnotationComposer,
          $$KategoriPengeluaranTableCreateCompanionBuilder,
          $$KategoriPengeluaranTableUpdateCompanionBuilder,
          (KategoriPengeluaranRow, $$KategoriPengeluaranTableReferences),
          KategoriPengeluaranRow,
          PrefetchHooks Function({bool pengeluaranRefs})
        > {
  $$KategoriPengeluaranTableTableManager(
    _$AppDatabase db,
    $KategoriPengeluaranTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$KategoriPengeluaranTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$KategoriPengeluaranTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$KategoriPengeluaranTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> dibuatPada = const Value.absent(),
                Value<int> diubahPada = const Value.absent(),
                Value<String> nama = const Value.absent(),
                Value<bool> nonaktif = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => KategoriPengeluaranCompanion(
                id: id,
                dibuatPada: dibuatPada,
                diubahPada: diubahPada,
                nama: nama,
                nonaktif: nonaktif,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> dibuatPada = const Value.absent(),
                Value<int> diubahPada = const Value.absent(),
                required String nama,
                Value<bool> nonaktif = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => KategoriPengeluaranCompanion.insert(
                id: id,
                dibuatPada: dibuatPada,
                diubahPada: diubahPada,
                nama: nama,
                nonaktif: nonaktif,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $KategoriPengeluaranTable,
                    KategoriPengeluaranRow
                  >(table),
                  $$KategoriPengeluaranTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({pengeluaranRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (pengeluaranRefs) db.pengeluaran],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (pengeluaranRefs)
                    await $_getPrefetchedDataByColumns<
                      KategoriPengeluaranRow,
                      $KategoriPengeluaranTable,
                      PengeluaranRow,
                      $PengeluaranTable
                    >(
                      currentTable: table,
                      referencedTable: $$KategoriPengeluaranTableReferences
                          ._pengeluaranRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$KategoriPengeluaranTableReferences(
                            db,
                            table,
                            p0,
                          ).pengeluaranRefs,
                      currentColumn: 'id',
                      referencedColumn: 'kategori_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$KategoriPengeluaranTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $KategoriPengeluaranTable,
      KategoriPengeluaranRow,
      $$KategoriPengeluaranTableFilterComposer,
      $$KategoriPengeluaranTableOrderingComposer,
      $$KategoriPengeluaranTableAnnotationComposer,
      $$KategoriPengeluaranTableCreateCompanionBuilder,
      $$KategoriPengeluaranTableUpdateCompanionBuilder,
      (KategoriPengeluaranRow, $$KategoriPengeluaranTableReferences),
      KategoriPengeluaranRow,
      PrefetchHooks Function({bool pengeluaranRefs})
    >;
typedef $$PelangganTableCreateCompanionBuilder = PelangganCompanion Function({
  Value<String> id,
  Value<int> dibuatPada,
  Value<int> diubahPada,
  required String nama,
  Value<String?> noHp,
  Value<String?> alamat,
  Value<String?> catatan,
  Value<bool> nonaktif,
  Value<int> rowid,
});
typedef $$PelangganTableUpdateCompanionBuilder = PelangganCompanion Function({
  Value<String> id,
  Value<int> dibuatPada,
  Value<int> diubahPada,
  Value<String> nama,
  Value<String?> noHp,
  Value<String?> alamat,
  Value<String?> catatan,
  Value<bool> nonaktif,
  Value<int> rowid,
});

final class $$PelangganTableReferences
    extends BaseReferences<_$AppDatabase, $PelangganTable, PelangganRow> {
  $$PelangganTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$PesananTable, List<PesananRow>> _pesananRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.pesanan,
    aliasName: 'pelanggan__id__pesanan__pelanggan_id',
  );

  $$PesananTableProcessedTableManager get pesananRefs {
    final manager = $$PesananTableTableManager(
      $_db,
      $_db.pesanan,
    ).filter((f) => f.pelangganId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_pesananRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$PelangganTableFilterComposer
    extends Composer<_$AppDatabase, $PelangganTable> {
  $$PelangganTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dibuatPada => $composableBuilder(
    column: $table.dibuatPada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nama => $composableBuilder(
    column: $table.nama,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get noHp => $composableBuilder(
    column: $table.noHp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get alamat => $composableBuilder(
    column: $table.alamat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get catatan => $composableBuilder(
    column: $table.catatan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get nonaktif => $composableBuilder(
    column: $table.nonaktif,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> pesananRefs(
    Expression<bool> Function($$PesananTableFilterComposer f) f,
  ) {
    final $$PesananTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.pesanan,
      getReferencedColumn: (t) => t.pelangganId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PesananTableFilterComposer(
            $db: $db,
            $table: $db.pesanan,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PelangganTableOrderingComposer
    extends Composer<_$AppDatabase, $PelangganTable> {
  $$PelangganTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dibuatPada => $composableBuilder(
    column: $table.dibuatPada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nama => $composableBuilder(
    column: $table.nama,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get noHp => $composableBuilder(
    column: $table.noHp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get alamat => $composableBuilder(
    column: $table.alamat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get catatan => $composableBuilder(
    column: $table.catatan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get nonaktif => $composableBuilder(
    column: $table.nonaktif,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PelangganTableAnnotationComposer
    extends Composer<_$AppDatabase, $PelangganTable> {
  $$PelangganTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get dibuatPada => $composableBuilder(
    column: $table.dibuatPada,
    builder: (column) => column,
  );

  GeneratedColumn<int> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => column,
  );

  GeneratedColumn<String> get nama =>
      $composableBuilder(column: $table.nama, builder: (column) => column);

  GeneratedColumn<String> get noHp =>
      $composableBuilder(column: $table.noHp, builder: (column) => column);

  GeneratedColumn<String> get alamat =>
      $composableBuilder(column: $table.alamat, builder: (column) => column);

  GeneratedColumn<String> get catatan =>
      $composableBuilder(column: $table.catatan, builder: (column) => column);

  GeneratedColumn<bool> get nonaktif =>
      $composableBuilder(column: $table.nonaktif, builder: (column) => column);

  Expression<T> pesananRefs<T extends Object>(
    Expression<T> Function($$PesananTableAnnotationComposer a) f,
  ) {
    final $$PesananTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.pesanan,
      getReferencedColumn: (t) => t.pelangganId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PesananTableAnnotationComposer(
            $db: $db,
            $table: $db.pesanan,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PelangganTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PelangganTable,
          PelangganRow,
          $$PelangganTableFilterComposer,
          $$PelangganTableOrderingComposer,
          $$PelangganTableAnnotationComposer,
          $$PelangganTableCreateCompanionBuilder,
          $$PelangganTableUpdateCompanionBuilder,
          (PelangganRow, $$PelangganTableReferences),
          PelangganRow,
          PrefetchHooks Function({bool pesananRefs})
        > {
  $$PelangganTableTableManager(_$AppDatabase db, $PelangganTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PelangganTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PelangganTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PelangganTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> dibuatPada = const Value.absent(),
                Value<int> diubahPada = const Value.absent(),
                Value<String> nama = const Value.absent(),
                Value<String?> noHp = const Value.absent(),
                Value<String?> alamat = const Value.absent(),
                Value<String?> catatan = const Value.absent(),
                Value<bool> nonaktif = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PelangganCompanion(
                id: id,
                dibuatPada: dibuatPada,
                diubahPada: diubahPada,
                nama: nama,
                noHp: noHp,
                alamat: alamat,
                catatan: catatan,
                nonaktif: nonaktif,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> dibuatPada = const Value.absent(),
                Value<int> diubahPada = const Value.absent(),
                required String nama,
                Value<String?> noHp = const Value.absent(),
                Value<String?> alamat = const Value.absent(),
                Value<String?> catatan = const Value.absent(),
                Value<bool> nonaktif = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PelangganCompanion.insert(
                id: id,
                dibuatPada: dibuatPada,
                diubahPada: diubahPada,
                nama: nama,
                noHp: noHp,
                alamat: alamat,
                catatan: catatan,
                nonaktif: nonaktif,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PelangganTable, PelangganRow>(table),
                  $$PelangganTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({pesananRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (pesananRefs) db.pesanan],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (pesananRefs)
                    await $_getPrefetchedDataByColumns<
                      PelangganRow,
                      $PelangganTable,
                      PesananRow,
                      $PesananTable
                    >(
                      currentTable: table,
                      referencedTable: $$PelangganTableReferences
                          ._pesananRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$PelangganTableReferences(db, table, p0).pesananRefs,
                      currentColumn: 'id',
                      referencedColumn: 'pelanggan_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$PelangganTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PelangganTable,
      PelangganRow,
      $$PelangganTableFilterComposer,
      $$PelangganTableOrderingComposer,
      $$PelangganTableAnnotationComposer,
      $$PelangganTableCreateCompanionBuilder,
      $$PelangganTableUpdateCompanionBuilder,
      (PelangganRow, $$PelangganTableReferences),
      PelangganRow,
      PrefetchHooks Function({bool pesananRefs})
    >;
typedef $$PesananTableCreateCompanionBuilder = PesananCompanion Function({
  Value<String> id,
  Value<int> dibuatPada,
  Value<int> diubahPada,
  required String noNota,
  Value<String?> pelangganId,
  required String namaPelangganSnapshot,
  Value<String?> noHpSnapshot,
  required String kelasId,
  required String kelasNamaSnapshot,
  required int prioritasSnapshot,
  required bool bolehMenyalipSnapshot,
  required int janjiMinimumJamSnapshot,
  required int pascaCuciMenitSnapshot,
  required String status,
  Value<int> beratMesinG,
  Value<int?> jumlahPotong,
  Value<String?> kondisi,
  Value<String?> catatanKondisi,
  required int subtotalRp,
  Value<int> biayaKelasRp,
  Value<int> diskonRp,
  Value<String?> diskonJenis,
  Value<int?> diskonNilai,
  required int totalRp,
  required int estimasiNotaPada,
  Value<bool> estimasiManual,
  Value<int?> estimasiTerkiniPada,
  Value<bool> berisikoTerlambat,
  Value<int?> urutManual,
  Value<String?> kunciMesinId,
  Value<int?> siapDiambilPada,
  Value<int?> diambilPada,
  Value<String?> namaPengambil,
  Value<int?> dibatalkanPada,
  Value<String?> alasanBatal,
  Value<int> rowid,
});
typedef $$PesananTableUpdateCompanionBuilder = PesananCompanion Function({
  Value<String> id,
  Value<int> dibuatPada,
  Value<int> diubahPada,
  Value<String> noNota,
  Value<String?> pelangganId,
  Value<String> namaPelangganSnapshot,
  Value<String?> noHpSnapshot,
  Value<String> kelasId,
  Value<String> kelasNamaSnapshot,
  Value<int> prioritasSnapshot,
  Value<bool> bolehMenyalipSnapshot,
  Value<int> janjiMinimumJamSnapshot,
  Value<int> pascaCuciMenitSnapshot,
  Value<String> status,
  Value<int> beratMesinG,
  Value<int?> jumlahPotong,
  Value<String?> kondisi,
  Value<String?> catatanKondisi,
  Value<int> subtotalRp,
  Value<int> biayaKelasRp,
  Value<int> diskonRp,
  Value<String?> diskonJenis,
  Value<int?> diskonNilai,
  Value<int> totalRp,
  Value<int> estimasiNotaPada,
  Value<bool> estimasiManual,
  Value<int?> estimasiTerkiniPada,
  Value<bool> berisikoTerlambat,
  Value<int?> urutManual,
  Value<String?> kunciMesinId,
  Value<int?> siapDiambilPada,
  Value<int?> diambilPada,
  Value<String?> namaPengambil,
  Value<int?> dibatalkanPada,
  Value<String?> alasanBatal,
  Value<int> rowid,
});

final class $$PesananTableReferences
    extends BaseReferences<_$AppDatabase, $PesananTable, PesananRow> {
  $$PesananTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $PelangganTable _pelangganIdTable(_$AppDatabase db) =>
      db.pelanggan.createAlias('pesanan__pelanggan_id__pelanggan__id');

  $$PelangganTableProcessedTableManager? get pelangganId {
    final $_column = $_itemColumn<String>('pelanggan_id');
    if ($_column == null) return null;
    final manager = $$PelangganTableTableManager(
      $_db,
      $_db.pelanggan,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_pelangganIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $KelasKecepatanTable _kelasIdTable(_$AppDatabase db) =>
      db.kelasKecepatan.createAlias('pesanan__kelas_id__kelas_kecepatan__id');

  $$KelasKecepatanTableProcessedTableManager get kelasId {
    final $_column = $_itemColumn<String>('kelas_id')!;

    final manager = $$KelasKecepatanTableTableManager(
      $_db,
      $_db.kelasKecepatan,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_kelasIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $MesinTable _kunciMesinIdTable(_$AppDatabase db) =>
      db.mesin.createAlias('pesanan__kunci_mesin_id__mesin__id');

  $$MesinTableProcessedTableManager? get kunciMesinId {
    final $_column = $_itemColumn<String>('kunci_mesin_id');
    if ($_column == null) return null;
    final manager = $$MesinTableTableManager(
      $_db,
      $_db.mesin,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_kunciMesinIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$ItemPesananTable, List<ItemPesananRow>>
  _itemPesananRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.itemPesanan,
    aliasName: 'pesanan__id__item_pesanan__pesanan_id',
  );

  $$ItemPesananTableProcessedTableManager get itemPesananRefs {
    final manager = $$ItemPesananTableTableManager(
      $_db,
      $_db.itemPesanan,
    ).filter((f) => f.pesananId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_itemPesananRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$SiklusTable, List<SiklusRow>> _siklusRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.siklus,
    aliasName: 'pesanan__id__siklus__pesanan_id',
  );

  $$SiklusTableProcessedTableManager get siklusRefs {
    final manager = $$SiklusTableTableManager(
      $_db,
      $_db.siklus,
    ).filter((f) => f.pesananId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_siklusRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PembayaranTable, List<PembayaranRow>>
  _pembayaranRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.pembayaran,
    aliasName: 'pesanan__id__pembayaran__pesanan_id',
  );

  $$PembayaranTableProcessedTableManager get pembayaranRefs {
    final manager = $$PembayaranTableTableManager(
      $_db,
      $_db.pembayaran,
    ).filter((f) => f.pesananId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_pembayaranRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$TindakLanjutTable, List<TindakLanjutRow>>
  _tindakLanjutRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.tindakLanjut,
    aliasName: 'pesanan__id__tindak_lanjut__pesanan_id',
  );

  $$TindakLanjutTableProcessedTableManager get tindakLanjutRefs {
    final manager = $$TindakLanjutTableTableManager(
      $_db,
      $_db.tindakLanjut,
    ).filter((f) => f.pesananId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_tindakLanjutRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$RiwayatPesananTable, List<RiwayatPesananRow>>
  _riwayatPesananRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.riwayatPesanan,
    aliasName: 'pesanan__id__riwayat_pesanan__pesanan_id',
  );

  $$RiwayatPesananTableProcessedTableManager get riwayatPesananRefs {
    final manager = $$RiwayatPesananTableTableManager(
      $_db,
      $_db.riwayatPesanan,
    ).filter((f) => f.pesananId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_riwayatPesananRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$FotoPesananTable, List<FotoPesananRow>>
  _fotoPesananRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.fotoPesanan,
    aliasName: 'pesanan__id__foto_pesanan__pesanan_id',
  );

  $$FotoPesananTableProcessedTableManager get fotoPesananRefs {
    final manager = $$FotoPesananTableTableManager(
      $_db,
      $_db.fotoPesanan,
    ).filter((f) => f.pesananId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_fotoPesananRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$PesananTableFilterComposer
    extends Composer<_$AppDatabase, $PesananTable> {
  $$PesananTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dibuatPada => $composableBuilder(
    column: $table.dibuatPada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get noNota => $composableBuilder(
    column: $table.noNota,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get namaPelangganSnapshot => $composableBuilder(
    column: $table.namaPelangganSnapshot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get noHpSnapshot => $composableBuilder(
    column: $table.noHpSnapshot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kelasNamaSnapshot => $composableBuilder(
    column: $table.kelasNamaSnapshot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get prioritasSnapshot => $composableBuilder(
    column: $table.prioritasSnapshot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get bolehMenyalipSnapshot => $composableBuilder(
    column: $table.bolehMenyalipSnapshot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get janjiMinimumJamSnapshot => $composableBuilder(
    column: $table.janjiMinimumJamSnapshot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get pascaCuciMenitSnapshot => $composableBuilder(
    column: $table.pascaCuciMenitSnapshot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get beratMesinG => $composableBuilder(
    column: $table.beratMesinG,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get jumlahPotong => $composableBuilder(
    column: $table.jumlahPotong,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kondisi => $composableBuilder(
    column: $table.kondisi,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get catatanKondisi => $composableBuilder(
    column: $table.catatanKondisi,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get subtotalRp => $composableBuilder(
    column: $table.subtotalRp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get biayaKelasRp => $composableBuilder(
    column: $table.biayaKelasRp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get diskonRp => $composableBuilder(
    column: $table.diskonRp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get diskonJenis => $composableBuilder(
    column: $table.diskonJenis,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get diskonNilai => $composableBuilder(
    column: $table.diskonNilai,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get totalRp => $composableBuilder(
    column: $table.totalRp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get estimasiNotaPada => $composableBuilder(
    column: $table.estimasiNotaPada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get estimasiManual => $composableBuilder(
    column: $table.estimasiManual,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get estimasiTerkiniPada => $composableBuilder(
    column: $table.estimasiTerkiniPada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get berisikoTerlambat => $composableBuilder(
    column: $table.berisikoTerlambat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get urutManual => $composableBuilder(
    column: $table.urutManual,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get siapDiambilPada => $composableBuilder(
    column: $table.siapDiambilPada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get diambilPada => $composableBuilder(
    column: $table.diambilPada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get namaPengambil => $composableBuilder(
    column: $table.namaPengambil,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dibatalkanPada => $composableBuilder(
    column: $table.dibatalkanPada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get alasanBatal => $composableBuilder(
    column: $table.alasanBatal,
    builder: (column) => ColumnFilters(column),
  );

  $$PelangganTableFilterComposer get pelangganId {
    final $$PelangganTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pelangganId,
      referencedTable: $db.pelanggan,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PelangganTableFilterComposer(
            $db: $db,
            $table: $db.pelanggan,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$KelasKecepatanTableFilterComposer get kelasId {
    final $$KelasKecepatanTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.kelasId,
      referencedTable: $db.kelasKecepatan,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$KelasKecepatanTableFilterComposer(
            $db: $db,
            $table: $db.kelasKecepatan,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MesinTableFilterComposer get kunciMesinId {
    final $$MesinTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.kunciMesinId,
      referencedTable: $db.mesin,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MesinTableFilterComposer(
            $db: $db,
            $table: $db.mesin,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> itemPesananRefs(
    Expression<bool> Function($$ItemPesananTableFilterComposer f) f,
  ) {
    final $$ItemPesananTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.itemPesanan,
      getReferencedColumn: (t) => t.pesananId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ItemPesananTableFilterComposer(
            $db: $db,
            $table: $db.itemPesanan,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> siklusRefs(
    Expression<bool> Function($$SiklusTableFilterComposer f) f,
  ) {
    final $$SiklusTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.siklus,
      getReferencedColumn: (t) => t.pesananId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SiklusTableFilterComposer(
            $db: $db,
            $table: $db.siklus,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> pembayaranRefs(
    Expression<bool> Function($$PembayaranTableFilterComposer f) f,
  ) {
    final $$PembayaranTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.pembayaran,
      getReferencedColumn: (t) => t.pesananId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PembayaranTableFilterComposer(
            $db: $db,
            $table: $db.pembayaran,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> tindakLanjutRefs(
    Expression<bool> Function($$TindakLanjutTableFilterComposer f) f,
  ) {
    final $$TindakLanjutTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.tindakLanjut,
      getReferencedColumn: (t) => t.pesananId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TindakLanjutTableFilterComposer(
            $db: $db,
            $table: $db.tindakLanjut,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> riwayatPesananRefs(
    Expression<bool> Function($$RiwayatPesananTableFilterComposer f) f,
  ) {
    final $$RiwayatPesananTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.riwayatPesanan,
      getReferencedColumn: (t) => t.pesananId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RiwayatPesananTableFilterComposer(
            $db: $db,
            $table: $db.riwayatPesanan,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> fotoPesananRefs(
    Expression<bool> Function($$FotoPesananTableFilterComposer f) f,
  ) {
    final $$FotoPesananTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.fotoPesanan,
      getReferencedColumn: (t) => t.pesananId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FotoPesananTableFilterComposer(
            $db: $db,
            $table: $db.fotoPesanan,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PesananTableOrderingComposer
    extends Composer<_$AppDatabase, $PesananTable> {
  $$PesananTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dibuatPada => $composableBuilder(
    column: $table.dibuatPada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get noNota => $composableBuilder(
    column: $table.noNota,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get namaPelangganSnapshot => $composableBuilder(
    column: $table.namaPelangganSnapshot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get noHpSnapshot => $composableBuilder(
    column: $table.noHpSnapshot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kelasNamaSnapshot => $composableBuilder(
    column: $table.kelasNamaSnapshot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get prioritasSnapshot => $composableBuilder(
    column: $table.prioritasSnapshot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get bolehMenyalipSnapshot => $composableBuilder(
    column: $table.bolehMenyalipSnapshot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get janjiMinimumJamSnapshot => $composableBuilder(
    column: $table.janjiMinimumJamSnapshot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get pascaCuciMenitSnapshot => $composableBuilder(
    column: $table.pascaCuciMenitSnapshot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get beratMesinG => $composableBuilder(
    column: $table.beratMesinG,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get jumlahPotong => $composableBuilder(
    column: $table.jumlahPotong,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kondisi => $composableBuilder(
    column: $table.kondisi,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get catatanKondisi => $composableBuilder(
    column: $table.catatanKondisi,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get subtotalRp => $composableBuilder(
    column: $table.subtotalRp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get biayaKelasRp => $composableBuilder(
    column: $table.biayaKelasRp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get diskonRp => $composableBuilder(
    column: $table.diskonRp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get diskonJenis => $composableBuilder(
    column: $table.diskonJenis,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get diskonNilai => $composableBuilder(
    column: $table.diskonNilai,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get totalRp => $composableBuilder(
    column: $table.totalRp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get estimasiNotaPada => $composableBuilder(
    column: $table.estimasiNotaPada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get estimasiManual => $composableBuilder(
    column: $table.estimasiManual,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get estimasiTerkiniPada => $composableBuilder(
    column: $table.estimasiTerkiniPada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get berisikoTerlambat => $composableBuilder(
    column: $table.berisikoTerlambat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get urutManual => $composableBuilder(
    column: $table.urutManual,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get siapDiambilPada => $composableBuilder(
    column: $table.siapDiambilPada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get diambilPada => $composableBuilder(
    column: $table.diambilPada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get namaPengambil => $composableBuilder(
    column: $table.namaPengambil,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dibatalkanPada => $composableBuilder(
    column: $table.dibatalkanPada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get alasanBatal => $composableBuilder(
    column: $table.alasanBatal,
    builder: (column) => ColumnOrderings(column),
  );

  $$PelangganTableOrderingComposer get pelangganId {
    final $$PelangganTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pelangganId,
      referencedTable: $db.pelanggan,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PelangganTableOrderingComposer(
            $db: $db,
            $table: $db.pelanggan,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$KelasKecepatanTableOrderingComposer get kelasId {
    final $$KelasKecepatanTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.kelasId,
      referencedTable: $db.kelasKecepatan,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$KelasKecepatanTableOrderingComposer(
            $db: $db,
            $table: $db.kelasKecepatan,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MesinTableOrderingComposer get kunciMesinId {
    final $$MesinTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.kunciMesinId,
      referencedTable: $db.mesin,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MesinTableOrderingComposer(
            $db: $db,
            $table: $db.mesin,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PesananTableAnnotationComposer
    extends Composer<_$AppDatabase, $PesananTable> {
  $$PesananTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get dibuatPada => $composableBuilder(
    column: $table.dibuatPada,
    builder: (column) => column,
  );

  GeneratedColumn<int> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => column,
  );

  GeneratedColumn<String> get noNota =>
      $composableBuilder(column: $table.noNota, builder: (column) => column);

  GeneratedColumn<String> get namaPelangganSnapshot => $composableBuilder(
    column: $table.namaPelangganSnapshot,
    builder: (column) => column,
  );

  GeneratedColumn<String> get noHpSnapshot => $composableBuilder(
    column: $table.noHpSnapshot,
    builder: (column) => column,
  );

  GeneratedColumn<String> get kelasNamaSnapshot => $composableBuilder(
    column: $table.kelasNamaSnapshot,
    builder: (column) => column,
  );

  GeneratedColumn<int> get prioritasSnapshot => $composableBuilder(
    column: $table.prioritasSnapshot,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get bolehMenyalipSnapshot => $composableBuilder(
    column: $table.bolehMenyalipSnapshot,
    builder: (column) => column,
  );

  GeneratedColumn<int> get janjiMinimumJamSnapshot => $composableBuilder(
    column: $table.janjiMinimumJamSnapshot,
    builder: (column) => column,
  );

  GeneratedColumn<int> get pascaCuciMenitSnapshot => $composableBuilder(
    column: $table.pascaCuciMenitSnapshot,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<int> get beratMesinG => $composableBuilder(
    column: $table.beratMesinG,
    builder: (column) => column,
  );

  GeneratedColumn<int> get jumlahPotong => $composableBuilder(
    column: $table.jumlahPotong,
    builder: (column) => column,
  );

  GeneratedColumn<String> get kondisi =>
      $composableBuilder(column: $table.kondisi, builder: (column) => column);

  GeneratedColumn<String> get catatanKondisi => $composableBuilder(
    column: $table.catatanKondisi,
    builder: (column) => column,
  );

  GeneratedColumn<int> get subtotalRp => $composableBuilder(
    column: $table.subtotalRp,
    builder: (column) => column,
  );

  GeneratedColumn<int> get biayaKelasRp => $composableBuilder(
    column: $table.biayaKelasRp,
    builder: (column) => column,
  );

  GeneratedColumn<int> get diskonRp =>
      $composableBuilder(column: $table.diskonRp, builder: (column) => column);

  GeneratedColumn<String> get diskonJenis => $composableBuilder(
    column: $table.diskonJenis,
    builder: (column) => column,
  );

  GeneratedColumn<int> get diskonNilai => $composableBuilder(
    column: $table.diskonNilai,
    builder: (column) => column,
  );

  GeneratedColumn<int> get totalRp =>
      $composableBuilder(column: $table.totalRp, builder: (column) => column);

  GeneratedColumn<int> get estimasiNotaPada => $composableBuilder(
    column: $table.estimasiNotaPada,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get estimasiManual => $composableBuilder(
    column: $table.estimasiManual,
    builder: (column) => column,
  );

  GeneratedColumn<int> get estimasiTerkiniPada => $composableBuilder(
    column: $table.estimasiTerkiniPada,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get berisikoTerlambat => $composableBuilder(
    column: $table.berisikoTerlambat,
    builder: (column) => column,
  );

  GeneratedColumn<int> get urutManual => $composableBuilder(
    column: $table.urutManual,
    builder: (column) => column,
  );

  GeneratedColumn<int> get siapDiambilPada => $composableBuilder(
    column: $table.siapDiambilPada,
    builder: (column) => column,
  );

  GeneratedColumn<int> get diambilPada => $composableBuilder(
    column: $table.diambilPada,
    builder: (column) => column,
  );

  GeneratedColumn<String> get namaPengambil => $composableBuilder(
    column: $table.namaPengambil,
    builder: (column) => column,
  );

  GeneratedColumn<int> get dibatalkanPada => $composableBuilder(
    column: $table.dibatalkanPada,
    builder: (column) => column,
  );

  GeneratedColumn<String> get alasanBatal => $composableBuilder(
    column: $table.alasanBatal,
    builder: (column) => column,
  );

  $$PelangganTableAnnotationComposer get pelangganId {
    final $$PelangganTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pelangganId,
      referencedTable: $db.pelanggan,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PelangganTableAnnotationComposer(
            $db: $db,
            $table: $db.pelanggan,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$KelasKecepatanTableAnnotationComposer get kelasId {
    final $$KelasKecepatanTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.kelasId,
      referencedTable: $db.kelasKecepatan,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$KelasKecepatanTableAnnotationComposer(
            $db: $db,
            $table: $db.kelasKecepatan,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MesinTableAnnotationComposer get kunciMesinId {
    final $$MesinTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.kunciMesinId,
      referencedTable: $db.mesin,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MesinTableAnnotationComposer(
            $db: $db,
            $table: $db.mesin,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> itemPesananRefs<T extends Object>(
    Expression<T> Function($$ItemPesananTableAnnotationComposer a) f,
  ) {
    final $$ItemPesananTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.itemPesanan,
      getReferencedColumn: (t) => t.pesananId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ItemPesananTableAnnotationComposer(
            $db: $db,
            $table: $db.itemPesanan,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> siklusRefs<T extends Object>(
    Expression<T> Function($$SiklusTableAnnotationComposer a) f,
  ) {
    final $$SiklusTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.siklus,
      getReferencedColumn: (t) => t.pesananId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SiklusTableAnnotationComposer(
            $db: $db,
            $table: $db.siklus,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> pembayaranRefs<T extends Object>(
    Expression<T> Function($$PembayaranTableAnnotationComposer a) f,
  ) {
    final $$PembayaranTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.pembayaran,
      getReferencedColumn: (t) => t.pesananId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PembayaranTableAnnotationComposer(
            $db: $db,
            $table: $db.pembayaran,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> tindakLanjutRefs<T extends Object>(
    Expression<T> Function($$TindakLanjutTableAnnotationComposer a) f,
  ) {
    final $$TindakLanjutTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.tindakLanjut,
      getReferencedColumn: (t) => t.pesananId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TindakLanjutTableAnnotationComposer(
            $db: $db,
            $table: $db.tindakLanjut,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> riwayatPesananRefs<T extends Object>(
    Expression<T> Function($$RiwayatPesananTableAnnotationComposer a) f,
  ) {
    final $$RiwayatPesananTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.riwayatPesanan,
      getReferencedColumn: (t) => t.pesananId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RiwayatPesananTableAnnotationComposer(
            $db: $db,
            $table: $db.riwayatPesanan,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> fotoPesananRefs<T extends Object>(
    Expression<T> Function($$FotoPesananTableAnnotationComposer a) f,
  ) {
    final $$FotoPesananTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.fotoPesanan,
      getReferencedColumn: (t) => t.pesananId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FotoPesananTableAnnotationComposer(
            $db: $db,
            $table: $db.fotoPesanan,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PesananTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PesananTable,
          PesananRow,
          $$PesananTableFilterComposer,
          $$PesananTableOrderingComposer,
          $$PesananTableAnnotationComposer,
          $$PesananTableCreateCompanionBuilder,
          $$PesananTableUpdateCompanionBuilder,
          (PesananRow, $$PesananTableReferences),
          PesananRow,
          PrefetchHooks Function({
            bool pelangganId,
            bool kelasId,
            bool kunciMesinId,
            bool itemPesananRefs,
            bool siklusRefs,
            bool pembayaranRefs,
            bool tindakLanjutRefs,
            bool riwayatPesananRefs,
            bool fotoPesananRefs,
          })
        > {
  $$PesananTableTableManager(_$AppDatabase db, $PesananTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PesananTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PesananTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PesananTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> dibuatPada = const Value.absent(),
                Value<int> diubahPada = const Value.absent(),
                Value<String> noNota = const Value.absent(),
                Value<String?> pelangganId = const Value.absent(),
                Value<String> namaPelangganSnapshot = const Value.absent(),
                Value<String?> noHpSnapshot = const Value.absent(),
                Value<String> kelasId = const Value.absent(),
                Value<String> kelasNamaSnapshot = const Value.absent(),
                Value<int> prioritasSnapshot = const Value.absent(),
                Value<bool> bolehMenyalipSnapshot = const Value.absent(),
                Value<int> janjiMinimumJamSnapshot = const Value.absent(),
                Value<int> pascaCuciMenitSnapshot = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int> beratMesinG = const Value.absent(),
                Value<int?> jumlahPotong = const Value.absent(),
                Value<String?> kondisi = const Value.absent(),
                Value<String?> catatanKondisi = const Value.absent(),
                Value<int> subtotalRp = const Value.absent(),
                Value<int> biayaKelasRp = const Value.absent(),
                Value<int> diskonRp = const Value.absent(),
                Value<String?> diskonJenis = const Value.absent(),
                Value<int?> diskonNilai = const Value.absent(),
                Value<int> totalRp = const Value.absent(),
                Value<int> estimasiNotaPada = const Value.absent(),
                Value<bool> estimasiManual = const Value.absent(),
                Value<int?> estimasiTerkiniPada = const Value.absent(),
                Value<bool> berisikoTerlambat = const Value.absent(),
                Value<int?> urutManual = const Value.absent(),
                Value<String?> kunciMesinId = const Value.absent(),
                Value<int?> siapDiambilPada = const Value.absent(),
                Value<int?> diambilPada = const Value.absent(),
                Value<String?> namaPengambil = const Value.absent(),
                Value<int?> dibatalkanPada = const Value.absent(),
                Value<String?> alasanBatal = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PesananCompanion(
                id: id,
                dibuatPada: dibuatPada,
                diubahPada: diubahPada,
                noNota: noNota,
                pelangganId: pelangganId,
                namaPelangganSnapshot: namaPelangganSnapshot,
                noHpSnapshot: noHpSnapshot,
                kelasId: kelasId,
                kelasNamaSnapshot: kelasNamaSnapshot,
                prioritasSnapshot: prioritasSnapshot,
                bolehMenyalipSnapshot: bolehMenyalipSnapshot,
                janjiMinimumJamSnapshot: janjiMinimumJamSnapshot,
                pascaCuciMenitSnapshot: pascaCuciMenitSnapshot,
                status: status,
                beratMesinG: beratMesinG,
                jumlahPotong: jumlahPotong,
                kondisi: kondisi,
                catatanKondisi: catatanKondisi,
                subtotalRp: subtotalRp,
                biayaKelasRp: biayaKelasRp,
                diskonRp: diskonRp,
                diskonJenis: diskonJenis,
                diskonNilai: diskonNilai,
                totalRp: totalRp,
                estimasiNotaPada: estimasiNotaPada,
                estimasiManual: estimasiManual,
                estimasiTerkiniPada: estimasiTerkiniPada,
                berisikoTerlambat: berisikoTerlambat,
                urutManual: urutManual,
                kunciMesinId: kunciMesinId,
                siapDiambilPada: siapDiambilPada,
                diambilPada: diambilPada,
                namaPengambil: namaPengambil,
                dibatalkanPada: dibatalkanPada,
                alasanBatal: alasanBatal,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> dibuatPada = const Value.absent(),
                Value<int> diubahPada = const Value.absent(),
                required String noNota,
                Value<String?> pelangganId = const Value.absent(),
                required String namaPelangganSnapshot,
                Value<String?> noHpSnapshot = const Value.absent(),
                required String kelasId,
                required String kelasNamaSnapshot,
                required int prioritasSnapshot,
                required bool bolehMenyalipSnapshot,
                required int janjiMinimumJamSnapshot,
                required int pascaCuciMenitSnapshot,
                required String status,
                Value<int> beratMesinG = const Value.absent(),
                Value<int?> jumlahPotong = const Value.absent(),
                Value<String?> kondisi = const Value.absent(),
                Value<String?> catatanKondisi = const Value.absent(),
                required int subtotalRp,
                Value<int> biayaKelasRp = const Value.absent(),
                Value<int> diskonRp = const Value.absent(),
                Value<String?> diskonJenis = const Value.absent(),
                Value<int?> diskonNilai = const Value.absent(),
                required int totalRp,
                required int estimasiNotaPada,
                Value<bool> estimasiManual = const Value.absent(),
                Value<int?> estimasiTerkiniPada = const Value.absent(),
                Value<bool> berisikoTerlambat = const Value.absent(),
                Value<int?> urutManual = const Value.absent(),
                Value<String?> kunciMesinId = const Value.absent(),
                Value<int?> siapDiambilPada = const Value.absent(),
                Value<int?> diambilPada = const Value.absent(),
                Value<String?> namaPengambil = const Value.absent(),
                Value<int?> dibatalkanPada = const Value.absent(),
                Value<String?> alasanBatal = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PesananCompanion.insert(
                id: id,
                dibuatPada: dibuatPada,
                diubahPada: diubahPada,
                noNota: noNota,
                pelangganId: pelangganId,
                namaPelangganSnapshot: namaPelangganSnapshot,
                noHpSnapshot: noHpSnapshot,
                kelasId: kelasId,
                kelasNamaSnapshot: kelasNamaSnapshot,
                prioritasSnapshot: prioritasSnapshot,
                bolehMenyalipSnapshot: bolehMenyalipSnapshot,
                janjiMinimumJamSnapshot: janjiMinimumJamSnapshot,
                pascaCuciMenitSnapshot: pascaCuciMenitSnapshot,
                status: status,
                beratMesinG: beratMesinG,
                jumlahPotong: jumlahPotong,
                kondisi: kondisi,
                catatanKondisi: catatanKondisi,
                subtotalRp: subtotalRp,
                biayaKelasRp: biayaKelasRp,
                diskonRp: diskonRp,
                diskonJenis: diskonJenis,
                diskonNilai: diskonNilai,
                totalRp: totalRp,
                estimasiNotaPada: estimasiNotaPada,
                estimasiManual: estimasiManual,
                estimasiTerkiniPada: estimasiTerkiniPada,
                berisikoTerlambat: berisikoTerlambat,
                urutManual: urutManual,
                kunciMesinId: kunciMesinId,
                siapDiambilPada: siapDiambilPada,
                diambilPada: diambilPada,
                namaPengambil: namaPengambil,
                dibatalkanPada: dibatalkanPada,
                alasanBatal: alasanBatal,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PesananTable, PesananRow>(table),
                  $$PesananTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                pelangganId = false,
                kelasId = false,
                kunciMesinId = false,
                itemPesananRefs = false,
                siklusRefs = false,
                pembayaranRefs = false,
                tindakLanjutRefs = false,
                riwayatPesananRefs = false,
                fotoPesananRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (itemPesananRefs) db.itemPesanan,
                    if (siklusRefs) db.siklus,
                    if (pembayaranRefs) db.pembayaran,
                    if (tindakLanjutRefs) db.tindakLanjut,
                    if (riwayatPesananRefs) db.riwayatPesanan,
                    if (fotoPesananRefs) db.fotoPesanan,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (pelangganId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.pelangganId,
                            referencedTable: $$PesananTableReferences
                                ._pelangganIdTable(db),
                            referencedColumn: $$PesananTableReferences
                                ._pelangganIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (kelasId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.kelasId,
                            referencedTable: $$PesananTableReferences
                                ._kelasIdTable(db),
                            referencedColumn: $$PesananTableReferences
                                ._kelasIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (kunciMesinId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.kunciMesinId,
                            referencedTable: $$PesananTableReferences
                                ._kunciMesinIdTable(db),
                            referencedColumn: $$PesananTableReferences
                                ._kunciMesinIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (itemPesananRefs)
                        await $_getPrefetchedDataByColumns<
                          PesananRow,
                          $PesananTable,
                          ItemPesananRow,
                          $ItemPesananTable
                        >(
                          currentTable: table,
                          referencedTable: $$PesananTableReferences
                              ._itemPesananRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PesananTableReferences(
                                db,
                                table,
                                p0,
                              ).itemPesananRefs,
                          currentColumn: 'id',
                          referencedColumn: 'pesanan_id',
                          typedResults: items,
                        ),
                      if (siklusRefs)
                        await $_getPrefetchedDataByColumns<
                          PesananRow,
                          $PesananTable,
                          SiklusRow,
                          $SiklusTable
                        >(
                          currentTable: table,
                          referencedTable: $$PesananTableReferences
                              ._siklusRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PesananTableReferences(
                                db,
                                table,
                                p0,
                              ).siklusRefs,
                          currentColumn: 'id',
                          referencedColumn: 'pesanan_id',
                          typedResults: items,
                        ),
                      if (pembayaranRefs)
                        await $_getPrefetchedDataByColumns<
                          PesananRow,
                          $PesananTable,
                          PembayaranRow,
                          $PembayaranTable
                        >(
                          currentTable: table,
                          referencedTable: $$PesananTableReferences
                              ._pembayaranRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PesananTableReferences(
                                db,
                                table,
                                p0,
                              ).pembayaranRefs,
                          currentColumn: 'id',
                          referencedColumn: 'pesanan_id',
                          typedResults: items,
                        ),
                      if (tindakLanjutRefs)
                        await $_getPrefetchedDataByColumns<
                          PesananRow,
                          $PesananTable,
                          TindakLanjutRow,
                          $TindakLanjutTable
                        >(
                          currentTable: table,
                          referencedTable: $$PesananTableReferences
                              ._tindakLanjutRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PesananTableReferences(
                                db,
                                table,
                                p0,
                              ).tindakLanjutRefs,
                          currentColumn: 'id',
                          referencedColumn: 'pesanan_id',
                          typedResults: items,
                        ),
                      if (riwayatPesananRefs)
                        await $_getPrefetchedDataByColumns<
                          PesananRow,
                          $PesananTable,
                          RiwayatPesananRow,
                          $RiwayatPesananTable
                        >(
                          currentTable: table,
                          referencedTable: $$PesananTableReferences
                              ._riwayatPesananRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PesananTableReferences(
                                db,
                                table,
                                p0,
                              ).riwayatPesananRefs,
                          currentColumn: 'id',
                          referencedColumn: 'pesanan_id',
                          typedResults: items,
                        ),
                      if (fotoPesananRefs)
                        await $_getPrefetchedDataByColumns<
                          PesananRow,
                          $PesananTable,
                          FotoPesananRow,
                          $FotoPesananTable
                        >(
                          currentTable: table,
                          referencedTable: $$PesananTableReferences
                              ._fotoPesananRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PesananTableReferences(
                                db,
                                table,
                                p0,
                              ).fotoPesananRefs,
                          currentColumn: 'id',
                          referencedColumn: 'pesanan_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$PesananTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PesananTable,
      PesananRow,
      $$PesananTableFilterComposer,
      $$PesananTableOrderingComposer,
      $$PesananTableAnnotationComposer,
      $$PesananTableCreateCompanionBuilder,
      $$PesananTableUpdateCompanionBuilder,
      (PesananRow, $$PesananTableReferences),
      PesananRow,
      PrefetchHooks Function({
        bool pelangganId,
        bool kelasId,
        bool kunciMesinId,
        bool itemPesananRefs,
        bool siklusRefs,
        bool pembayaranRefs,
        bool tindakLanjutRefs,
        bool riwayatPesananRefs,
        bool fotoPesananRefs,
      })
    >;
typedef $$ItemPesananTableCreateCompanionBuilder =
    ItemPesananCompanion Function({
      Value<String> id,
      Value<int> dibuatPada,
      Value<int> diubahPada,
      required String pesananId,
      required String layananId,
      required String namaSnapshot,
      required String tipeSnapshot,
      Value<String?> satuanSnapshot,
      Value<int?> beratG,
      Value<int?> beratInputG,
      Value<int?> jumlahMilli,
      required int hargaRpSnapshot,
      required bool pakaiMesinSnapshot,
      Value<int?> bobotSetaraGSnapshot,
      Value<bool> izinkanDesimalSnapshot,
      required int subtotalRp,
      Value<int> biayaKelasRp,
      Value<String> biayaJenisSnapshot,
      Value<int> biayaNilaiSnapshot,
      Value<int> beratMinimalGSnapshot,
      Value<int> pembulatanGSnapshot,
      Value<int> urutan,
      Value<int> rowid,
    });
typedef $$ItemPesananTableUpdateCompanionBuilder =
    ItemPesananCompanion Function({
      Value<String> id,
      Value<int> dibuatPada,
      Value<int> diubahPada,
      Value<String> pesananId,
      Value<String> layananId,
      Value<String> namaSnapshot,
      Value<String> tipeSnapshot,
      Value<String?> satuanSnapshot,
      Value<int?> beratG,
      Value<int?> beratInputG,
      Value<int?> jumlahMilli,
      Value<int> hargaRpSnapshot,
      Value<bool> pakaiMesinSnapshot,
      Value<int?> bobotSetaraGSnapshot,
      Value<bool> izinkanDesimalSnapshot,
      Value<int> subtotalRp,
      Value<int> biayaKelasRp,
      Value<String> biayaJenisSnapshot,
      Value<int> biayaNilaiSnapshot,
      Value<int> beratMinimalGSnapshot,
      Value<int> pembulatanGSnapshot,
      Value<int> urutan,
      Value<int> rowid,
    });

final class $$ItemPesananTableReferences
    extends BaseReferences<_$AppDatabase, $ItemPesananTable, ItemPesananRow> {
  $$ItemPesananTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $PesananTable _pesananIdTable(_$AppDatabase db) =>
      db.pesanan.createAlias('item_pesanan__pesanan_id__pesanan__id');

  $$PesananTableProcessedTableManager get pesananId {
    final $_column = $_itemColumn<String>('pesanan_id')!;

    final manager = $$PesananTableTableManager(
      $_db,
      $_db.pesanan,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_pesananIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $LayananTable _layananIdTable(_$AppDatabase db) =>
      db.layanan.createAlias('item_pesanan__layanan_id__layanan__id');

  $$LayananTableProcessedTableManager get layananId {
    final $_column = $_itemColumn<String>('layanan_id')!;

    final manager = $$LayananTableTableManager(
      $_db,
      $_db.layanan,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_layananIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ItemPesananTableFilterComposer
    extends Composer<_$AppDatabase, $ItemPesananTable> {
  $$ItemPesananTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dibuatPada => $composableBuilder(
    column: $table.dibuatPada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get namaSnapshot => $composableBuilder(
    column: $table.namaSnapshot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tipeSnapshot => $composableBuilder(
    column: $table.tipeSnapshot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get satuanSnapshot => $composableBuilder(
    column: $table.satuanSnapshot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get beratG => $composableBuilder(
    column: $table.beratG,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get beratInputG => $composableBuilder(
    column: $table.beratInputG,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get jumlahMilli => $composableBuilder(
    column: $table.jumlahMilli,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get hargaRpSnapshot => $composableBuilder(
    column: $table.hargaRpSnapshot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get pakaiMesinSnapshot => $composableBuilder(
    column: $table.pakaiMesinSnapshot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get bobotSetaraGSnapshot => $composableBuilder(
    column: $table.bobotSetaraGSnapshot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get izinkanDesimalSnapshot => $composableBuilder(
    column: $table.izinkanDesimalSnapshot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get subtotalRp => $composableBuilder(
    column: $table.subtotalRp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get biayaKelasRp => $composableBuilder(
    column: $table.biayaKelasRp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get biayaJenisSnapshot => $composableBuilder(
    column: $table.biayaJenisSnapshot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get biayaNilaiSnapshot => $composableBuilder(
    column: $table.biayaNilaiSnapshot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get beratMinimalGSnapshot => $composableBuilder(
    column: $table.beratMinimalGSnapshot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get pembulatanGSnapshot => $composableBuilder(
    column: $table.pembulatanGSnapshot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get urutan => $composableBuilder(
    column: $table.urutan,
    builder: (column) => ColumnFilters(column),
  );

  $$PesananTableFilterComposer get pesananId {
    final $$PesananTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pesananId,
      referencedTable: $db.pesanan,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PesananTableFilterComposer(
            $db: $db,
            $table: $db.pesanan,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$LayananTableFilterComposer get layananId {
    final $$LayananTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.layananId,
      referencedTable: $db.layanan,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LayananTableFilterComposer(
            $db: $db,
            $table: $db.layanan,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ItemPesananTableOrderingComposer
    extends Composer<_$AppDatabase, $ItemPesananTable> {
  $$ItemPesananTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dibuatPada => $composableBuilder(
    column: $table.dibuatPada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get namaSnapshot => $composableBuilder(
    column: $table.namaSnapshot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tipeSnapshot => $composableBuilder(
    column: $table.tipeSnapshot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get satuanSnapshot => $composableBuilder(
    column: $table.satuanSnapshot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get beratG => $composableBuilder(
    column: $table.beratG,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get beratInputG => $composableBuilder(
    column: $table.beratInputG,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get jumlahMilli => $composableBuilder(
    column: $table.jumlahMilli,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get hargaRpSnapshot => $composableBuilder(
    column: $table.hargaRpSnapshot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get pakaiMesinSnapshot => $composableBuilder(
    column: $table.pakaiMesinSnapshot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get bobotSetaraGSnapshot => $composableBuilder(
    column: $table.bobotSetaraGSnapshot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get izinkanDesimalSnapshot => $composableBuilder(
    column: $table.izinkanDesimalSnapshot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get subtotalRp => $composableBuilder(
    column: $table.subtotalRp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get biayaKelasRp => $composableBuilder(
    column: $table.biayaKelasRp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get biayaJenisSnapshot => $composableBuilder(
    column: $table.biayaJenisSnapshot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get biayaNilaiSnapshot => $composableBuilder(
    column: $table.biayaNilaiSnapshot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get beratMinimalGSnapshot => $composableBuilder(
    column: $table.beratMinimalGSnapshot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get pembulatanGSnapshot => $composableBuilder(
    column: $table.pembulatanGSnapshot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get urutan => $composableBuilder(
    column: $table.urutan,
    builder: (column) => ColumnOrderings(column),
  );

  $$PesananTableOrderingComposer get pesananId {
    final $$PesananTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pesananId,
      referencedTable: $db.pesanan,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PesananTableOrderingComposer(
            $db: $db,
            $table: $db.pesanan,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$LayananTableOrderingComposer get layananId {
    final $$LayananTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.layananId,
      referencedTable: $db.layanan,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LayananTableOrderingComposer(
            $db: $db,
            $table: $db.layanan,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ItemPesananTableAnnotationComposer
    extends Composer<_$AppDatabase, $ItemPesananTable> {
  $$ItemPesananTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get dibuatPada => $composableBuilder(
    column: $table.dibuatPada,
    builder: (column) => column,
  );

  GeneratedColumn<int> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => column,
  );

  GeneratedColumn<String> get namaSnapshot => $composableBuilder(
    column: $table.namaSnapshot,
    builder: (column) => column,
  );

  GeneratedColumn<String> get tipeSnapshot => $composableBuilder(
    column: $table.tipeSnapshot,
    builder: (column) => column,
  );

  GeneratedColumn<String> get satuanSnapshot => $composableBuilder(
    column: $table.satuanSnapshot,
    builder: (column) => column,
  );

  GeneratedColumn<int> get beratG =>
      $composableBuilder(column: $table.beratG, builder: (column) => column);

  GeneratedColumn<int> get beratInputG => $composableBuilder(
    column: $table.beratInputG,
    builder: (column) => column,
  );

  GeneratedColumn<int> get jumlahMilli => $composableBuilder(
    column: $table.jumlahMilli,
    builder: (column) => column,
  );

  GeneratedColumn<int> get hargaRpSnapshot => $composableBuilder(
    column: $table.hargaRpSnapshot,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get pakaiMesinSnapshot => $composableBuilder(
    column: $table.pakaiMesinSnapshot,
    builder: (column) => column,
  );

  GeneratedColumn<int> get bobotSetaraGSnapshot => $composableBuilder(
    column: $table.bobotSetaraGSnapshot,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get izinkanDesimalSnapshot => $composableBuilder(
    column: $table.izinkanDesimalSnapshot,
    builder: (column) => column,
  );

  GeneratedColumn<int> get subtotalRp => $composableBuilder(
    column: $table.subtotalRp,
    builder: (column) => column,
  );

  GeneratedColumn<int> get biayaKelasRp => $composableBuilder(
    column: $table.biayaKelasRp,
    builder: (column) => column,
  );

  GeneratedColumn<String> get biayaJenisSnapshot => $composableBuilder(
    column: $table.biayaJenisSnapshot,
    builder: (column) => column,
  );

  GeneratedColumn<int> get biayaNilaiSnapshot => $composableBuilder(
    column: $table.biayaNilaiSnapshot,
    builder: (column) => column,
  );

  GeneratedColumn<int> get beratMinimalGSnapshot => $composableBuilder(
    column: $table.beratMinimalGSnapshot,
    builder: (column) => column,
  );

  GeneratedColumn<int> get pembulatanGSnapshot => $composableBuilder(
    column: $table.pembulatanGSnapshot,
    builder: (column) => column,
  );

  GeneratedColumn<int> get urutan =>
      $composableBuilder(column: $table.urutan, builder: (column) => column);

  $$PesananTableAnnotationComposer get pesananId {
    final $$PesananTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pesananId,
      referencedTable: $db.pesanan,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PesananTableAnnotationComposer(
            $db: $db,
            $table: $db.pesanan,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$LayananTableAnnotationComposer get layananId {
    final $$LayananTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.layananId,
      referencedTable: $db.layanan,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LayananTableAnnotationComposer(
            $db: $db,
            $table: $db.layanan,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ItemPesananTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ItemPesananTable,
          ItemPesananRow,
          $$ItemPesananTableFilterComposer,
          $$ItemPesananTableOrderingComposer,
          $$ItemPesananTableAnnotationComposer,
          $$ItemPesananTableCreateCompanionBuilder,
          $$ItemPesananTableUpdateCompanionBuilder,
          (ItemPesananRow, $$ItemPesananTableReferences),
          ItemPesananRow,
          PrefetchHooks Function({bool pesananId, bool layananId})
        > {
  $$ItemPesananTableTableManager(_$AppDatabase db, $ItemPesananTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ItemPesananTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ItemPesananTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ItemPesananTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> dibuatPada = const Value.absent(),
                Value<int> diubahPada = const Value.absent(),
                Value<String> pesananId = const Value.absent(),
                Value<String> layananId = const Value.absent(),
                Value<String> namaSnapshot = const Value.absent(),
                Value<String> tipeSnapshot = const Value.absent(),
                Value<String?> satuanSnapshot = const Value.absent(),
                Value<int?> beratG = const Value.absent(),
                Value<int?> beratInputG = const Value.absent(),
                Value<int?> jumlahMilli = const Value.absent(),
                Value<int> hargaRpSnapshot = const Value.absent(),
                Value<bool> pakaiMesinSnapshot = const Value.absent(),
                Value<int?> bobotSetaraGSnapshot = const Value.absent(),
                Value<bool> izinkanDesimalSnapshot = const Value.absent(),
                Value<int> subtotalRp = const Value.absent(),
                Value<int> biayaKelasRp = const Value.absent(),
                Value<String> biayaJenisSnapshot = const Value.absent(),
                Value<int> biayaNilaiSnapshot = const Value.absent(),
                Value<int> beratMinimalGSnapshot = const Value.absent(),
                Value<int> pembulatanGSnapshot = const Value.absent(),
                Value<int> urutan = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ItemPesananCompanion(
                id: id,
                dibuatPada: dibuatPada,
                diubahPada: diubahPada,
                pesananId: pesananId,
                layananId: layananId,
                namaSnapshot: namaSnapshot,
                tipeSnapshot: tipeSnapshot,
                satuanSnapshot: satuanSnapshot,
                beratG: beratG,
                beratInputG: beratInputG,
                jumlahMilli: jumlahMilli,
                hargaRpSnapshot: hargaRpSnapshot,
                pakaiMesinSnapshot: pakaiMesinSnapshot,
                bobotSetaraGSnapshot: bobotSetaraGSnapshot,
                izinkanDesimalSnapshot: izinkanDesimalSnapshot,
                subtotalRp: subtotalRp,
                biayaKelasRp: biayaKelasRp,
                biayaJenisSnapshot: biayaJenisSnapshot,
                biayaNilaiSnapshot: biayaNilaiSnapshot,
                beratMinimalGSnapshot: beratMinimalGSnapshot,
                pembulatanGSnapshot: pembulatanGSnapshot,
                urutan: urutan,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> dibuatPada = const Value.absent(),
                Value<int> diubahPada = const Value.absent(),
                required String pesananId,
                required String layananId,
                required String namaSnapshot,
                required String tipeSnapshot,
                Value<String?> satuanSnapshot = const Value.absent(),
                Value<int?> beratG = const Value.absent(),
                Value<int?> beratInputG = const Value.absent(),
                Value<int?> jumlahMilli = const Value.absent(),
                required int hargaRpSnapshot,
                required bool pakaiMesinSnapshot,
                Value<int?> bobotSetaraGSnapshot = const Value.absent(),
                Value<bool> izinkanDesimalSnapshot = const Value.absent(),
                required int subtotalRp,
                Value<int> biayaKelasRp = const Value.absent(),
                Value<String> biayaJenisSnapshot = const Value.absent(),
                Value<int> biayaNilaiSnapshot = const Value.absent(),
                Value<int> beratMinimalGSnapshot = const Value.absent(),
                Value<int> pembulatanGSnapshot = const Value.absent(),
                Value<int> urutan = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ItemPesananCompanion.insert(
                id: id,
                dibuatPada: dibuatPada,
                diubahPada: diubahPada,
                pesananId: pesananId,
                layananId: layananId,
                namaSnapshot: namaSnapshot,
                tipeSnapshot: tipeSnapshot,
                satuanSnapshot: satuanSnapshot,
                beratG: beratG,
                beratInputG: beratInputG,
                jumlahMilli: jumlahMilli,
                hargaRpSnapshot: hargaRpSnapshot,
                pakaiMesinSnapshot: pakaiMesinSnapshot,
                bobotSetaraGSnapshot: bobotSetaraGSnapshot,
                izinkanDesimalSnapshot: izinkanDesimalSnapshot,
                subtotalRp: subtotalRp,
                biayaKelasRp: biayaKelasRp,
                biayaJenisSnapshot: biayaJenisSnapshot,
                biayaNilaiSnapshot: biayaNilaiSnapshot,
                beratMinimalGSnapshot: beratMinimalGSnapshot,
                pembulatanGSnapshot: pembulatanGSnapshot,
                urutan: urutan,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ItemPesananTable, ItemPesananRow>(table),
                  $$ItemPesananTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({pesananId = false, layananId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (pesananId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.pesananId,
                        referencedTable: $$ItemPesananTableReferences
                            ._pesananIdTable(db),
                        referencedColumn: $$ItemPesananTableReferences
                            ._pesananIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (layananId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.layananId,
                        referencedTable: $$ItemPesananTableReferences
                            ._layananIdTable(db),
                        referencedColumn: $$ItemPesananTableReferences
                            ._layananIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$ItemPesananTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ItemPesananTable,
      ItemPesananRow,
      $$ItemPesananTableFilterComposer,
      $$ItemPesananTableOrderingComposer,
      $$ItemPesananTableAnnotationComposer,
      $$ItemPesananTableCreateCompanionBuilder,
      $$ItemPesananTableUpdateCompanionBuilder,
      (ItemPesananRow, $$ItemPesananTableReferences),
      ItemPesananRow,
      PrefetchHooks Function({bool pesananId, bool layananId})
    >;
typedef $$SiklusTableCreateCompanionBuilder = SiklusCompanion Function({
  Value<String> id,
  Value<int> dibuatPada,
  Value<int> diubahPada,
  required String pesananId,
  required String mesinId,
  required String status,
  required int beratG,
  required String isi,
  required int urutanAntrian,
  Value<int?> mulaiRencanaPada,
  Value<int?> selesaiRencanaPada,
  Value<int?> mulaiAktualPada,
  Value<int?> selesaiAktualPada,
  Value<bool> posisiDarurat,
  Value<int?> idNotifSelesai,
  Value<int?> idNotifPengingat,
  Value<int> rowid,
});
typedef $$SiklusTableUpdateCompanionBuilder = SiklusCompanion Function({
  Value<String> id,
  Value<int> dibuatPada,
  Value<int> diubahPada,
  Value<String> pesananId,
  Value<String> mesinId,
  Value<String> status,
  Value<int> beratG,
  Value<String> isi,
  Value<int> urutanAntrian,
  Value<int?> mulaiRencanaPada,
  Value<int?> selesaiRencanaPada,
  Value<int?> mulaiAktualPada,
  Value<int?> selesaiAktualPada,
  Value<bool> posisiDarurat,
  Value<int?> idNotifSelesai,
  Value<int?> idNotifPengingat,
  Value<int> rowid,
});

final class $$SiklusTableReferences
    extends BaseReferences<_$AppDatabase, $SiklusTable, SiklusRow> {
  $$SiklusTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $PesananTable _pesananIdTable(_$AppDatabase db) =>
      db.pesanan.createAlias('siklus__pesanan_id__pesanan__id');

  $$PesananTableProcessedTableManager get pesananId {
    final $_column = $_itemColumn<String>('pesanan_id')!;

    final manager = $$PesananTableTableManager(
      $_db,
      $_db.pesanan,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_pesananIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $MesinTable _mesinIdTable(_$AppDatabase db) =>
      db.mesin.createAlias('siklus__mesin_id__mesin__id');

  $$MesinTableProcessedTableManager get mesinId {
    final $_column = $_itemColumn<String>('mesin_id')!;

    final manager = $$MesinTableTableManager(
      $_db,
      $_db.mesin,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_mesinIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$SiklusTableFilterComposer
    extends Composer<_$AppDatabase, $SiklusTable> {
  $$SiklusTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dibuatPada => $composableBuilder(
    column: $table.dibuatPada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get beratG => $composableBuilder(
    column: $table.beratG,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get isi => $composableBuilder(
    column: $table.isi,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get urutanAntrian => $composableBuilder(
    column: $table.urutanAntrian,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get mulaiRencanaPada => $composableBuilder(
    column: $table.mulaiRencanaPada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get selesaiRencanaPada => $composableBuilder(
    column: $table.selesaiRencanaPada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get mulaiAktualPada => $composableBuilder(
    column: $table.mulaiAktualPada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get selesaiAktualPada => $composableBuilder(
    column: $table.selesaiAktualPada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get posisiDarurat => $composableBuilder(
    column: $table.posisiDarurat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get idNotifSelesai => $composableBuilder(
    column: $table.idNotifSelesai,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get idNotifPengingat => $composableBuilder(
    column: $table.idNotifPengingat,
    builder: (column) => ColumnFilters(column),
  );

  $$PesananTableFilterComposer get pesananId {
    final $$PesananTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pesananId,
      referencedTable: $db.pesanan,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PesananTableFilterComposer(
            $db: $db,
            $table: $db.pesanan,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MesinTableFilterComposer get mesinId {
    final $$MesinTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.mesinId,
      referencedTable: $db.mesin,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MesinTableFilterComposer(
            $db: $db,
            $table: $db.mesin,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SiklusTableOrderingComposer
    extends Composer<_$AppDatabase, $SiklusTable> {
  $$SiklusTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dibuatPada => $composableBuilder(
    column: $table.dibuatPada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get beratG => $composableBuilder(
    column: $table.beratG,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get isi => $composableBuilder(
    column: $table.isi,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get urutanAntrian => $composableBuilder(
    column: $table.urutanAntrian,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get mulaiRencanaPada => $composableBuilder(
    column: $table.mulaiRencanaPada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get selesaiRencanaPada => $composableBuilder(
    column: $table.selesaiRencanaPada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get mulaiAktualPada => $composableBuilder(
    column: $table.mulaiAktualPada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get selesaiAktualPada => $composableBuilder(
    column: $table.selesaiAktualPada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get posisiDarurat => $composableBuilder(
    column: $table.posisiDarurat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get idNotifSelesai => $composableBuilder(
    column: $table.idNotifSelesai,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get idNotifPengingat => $composableBuilder(
    column: $table.idNotifPengingat,
    builder: (column) => ColumnOrderings(column),
  );

  $$PesananTableOrderingComposer get pesananId {
    final $$PesananTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pesananId,
      referencedTable: $db.pesanan,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PesananTableOrderingComposer(
            $db: $db,
            $table: $db.pesanan,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MesinTableOrderingComposer get mesinId {
    final $$MesinTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.mesinId,
      referencedTable: $db.mesin,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MesinTableOrderingComposer(
            $db: $db,
            $table: $db.mesin,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SiklusTableAnnotationComposer
    extends Composer<_$AppDatabase, $SiklusTable> {
  $$SiklusTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get dibuatPada => $composableBuilder(
    column: $table.dibuatPada,
    builder: (column) => column,
  );

  GeneratedColumn<int> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<int> get beratG =>
      $composableBuilder(column: $table.beratG, builder: (column) => column);

  GeneratedColumn<String> get isi =>
      $composableBuilder(column: $table.isi, builder: (column) => column);

  GeneratedColumn<int> get urutanAntrian => $composableBuilder(
    column: $table.urutanAntrian,
    builder: (column) => column,
  );

  GeneratedColumn<int> get mulaiRencanaPada => $composableBuilder(
    column: $table.mulaiRencanaPada,
    builder: (column) => column,
  );

  GeneratedColumn<int> get selesaiRencanaPada => $composableBuilder(
    column: $table.selesaiRencanaPada,
    builder: (column) => column,
  );

  GeneratedColumn<int> get mulaiAktualPada => $composableBuilder(
    column: $table.mulaiAktualPada,
    builder: (column) => column,
  );

  GeneratedColumn<int> get selesaiAktualPada => $composableBuilder(
    column: $table.selesaiAktualPada,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get posisiDarurat => $composableBuilder(
    column: $table.posisiDarurat,
    builder: (column) => column,
  );

  GeneratedColumn<int> get idNotifSelesai => $composableBuilder(
    column: $table.idNotifSelesai,
    builder: (column) => column,
  );

  GeneratedColumn<int> get idNotifPengingat => $composableBuilder(
    column: $table.idNotifPengingat,
    builder: (column) => column,
  );

  $$PesananTableAnnotationComposer get pesananId {
    final $$PesananTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pesananId,
      referencedTable: $db.pesanan,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PesananTableAnnotationComposer(
            $db: $db,
            $table: $db.pesanan,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MesinTableAnnotationComposer get mesinId {
    final $$MesinTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.mesinId,
      referencedTable: $db.mesin,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MesinTableAnnotationComposer(
            $db: $db,
            $table: $db.mesin,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SiklusTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SiklusTable,
          SiklusRow,
          $$SiklusTableFilterComposer,
          $$SiklusTableOrderingComposer,
          $$SiklusTableAnnotationComposer,
          $$SiklusTableCreateCompanionBuilder,
          $$SiklusTableUpdateCompanionBuilder,
          (SiklusRow, $$SiklusTableReferences),
          SiklusRow,
          PrefetchHooks Function({bool pesananId, bool mesinId})
        > {
  $$SiklusTableTableManager(_$AppDatabase db, $SiklusTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SiklusTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SiklusTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SiklusTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> dibuatPada = const Value.absent(),
                Value<int> diubahPada = const Value.absent(),
                Value<String> pesananId = const Value.absent(),
                Value<String> mesinId = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int> beratG = const Value.absent(),
                Value<String> isi = const Value.absent(),
                Value<int> urutanAntrian = const Value.absent(),
                Value<int?> mulaiRencanaPada = const Value.absent(),
                Value<int?> selesaiRencanaPada = const Value.absent(),
                Value<int?> mulaiAktualPada = const Value.absent(),
                Value<int?> selesaiAktualPada = const Value.absent(),
                Value<bool> posisiDarurat = const Value.absent(),
                Value<int?> idNotifSelesai = const Value.absent(),
                Value<int?> idNotifPengingat = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SiklusCompanion(
                id: id,
                dibuatPada: dibuatPada,
                diubahPada: diubahPada,
                pesananId: pesananId,
                mesinId: mesinId,
                status: status,
                beratG: beratG,
                isi: isi,
                urutanAntrian: urutanAntrian,
                mulaiRencanaPada: mulaiRencanaPada,
                selesaiRencanaPada: selesaiRencanaPada,
                mulaiAktualPada: mulaiAktualPada,
                selesaiAktualPada: selesaiAktualPada,
                posisiDarurat: posisiDarurat,
                idNotifSelesai: idNotifSelesai,
                idNotifPengingat: idNotifPengingat,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> dibuatPada = const Value.absent(),
                Value<int> diubahPada = const Value.absent(),
                required String pesananId,
                required String mesinId,
                required String status,
                required int beratG,
                required String isi,
                required int urutanAntrian,
                Value<int?> mulaiRencanaPada = const Value.absent(),
                Value<int?> selesaiRencanaPada = const Value.absent(),
                Value<int?> mulaiAktualPada = const Value.absent(),
                Value<int?> selesaiAktualPada = const Value.absent(),
                Value<bool> posisiDarurat = const Value.absent(),
                Value<int?> idNotifSelesai = const Value.absent(),
                Value<int?> idNotifPengingat = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SiklusCompanion.insert(
                id: id,
                dibuatPada: dibuatPada,
                diubahPada: diubahPada,
                pesananId: pesananId,
                mesinId: mesinId,
                status: status,
                beratG: beratG,
                isi: isi,
                urutanAntrian: urutanAntrian,
                mulaiRencanaPada: mulaiRencanaPada,
                selesaiRencanaPada: selesaiRencanaPada,
                mulaiAktualPada: mulaiAktualPada,
                selesaiAktualPada: selesaiAktualPada,
                posisiDarurat: posisiDarurat,
                idNotifSelesai: idNotifSelesai,
                idNotifPengingat: idNotifPengingat,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SiklusTable, SiklusRow>(table),
                  $$SiklusTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({pesananId = false, mesinId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (pesananId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.pesananId,
                        referencedTable: $$SiklusTableReferences
                            ._pesananIdTable(db),
                        referencedColumn: $$SiklusTableReferences
                            ._pesananIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (mesinId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.mesinId,
                        referencedTable: $$SiklusTableReferences._mesinIdTable(
                          db,
                        ),
                        referencedColumn: $$SiklusTableReferences
                            ._mesinIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$SiklusTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SiklusTable,
      SiklusRow,
      $$SiklusTableFilterComposer,
      $$SiklusTableOrderingComposer,
      $$SiklusTableAnnotationComposer,
      $$SiklusTableCreateCompanionBuilder,
      $$SiklusTableUpdateCompanionBuilder,
      (SiklusRow, $$SiklusTableReferences),
      SiklusRow,
      PrefetchHooks Function({bool pesananId, bool mesinId})
    >;
typedef $$PembayaranTableCreateCompanionBuilder = PembayaranCompanion Function({
  Value<String> id,
  Value<int> dibuatPada,
  Value<int> diubahPada,
  required String pesananId,
  required String jenis,
  required String metode,
  required int nominalRp,
  Value<int?> diterimaRp,
  Value<int?> kembalianRp,
  required int dibayarPada,
  Value<int?> dibatalkanPada,
  Value<String?> alasanBatal,
  Value<int> rowid,
});
typedef $$PembayaranTableUpdateCompanionBuilder = PembayaranCompanion Function({
  Value<String> id,
  Value<int> dibuatPada,
  Value<int> diubahPada,
  Value<String> pesananId,
  Value<String> jenis,
  Value<String> metode,
  Value<int> nominalRp,
  Value<int?> diterimaRp,
  Value<int?> kembalianRp,
  Value<int> dibayarPada,
  Value<int?> dibatalkanPada,
  Value<String?> alasanBatal,
  Value<int> rowid,
});

final class $$PembayaranTableReferences
    extends BaseReferences<_$AppDatabase, $PembayaranTable, PembayaranRow> {
  $$PembayaranTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $PesananTable _pesananIdTable(_$AppDatabase db) =>
      db.pesanan.createAlias('pembayaran__pesanan_id__pesanan__id');

  $$PesananTableProcessedTableManager get pesananId {
    final $_column = $_itemColumn<String>('pesanan_id')!;

    final manager = $$PesananTableTableManager(
      $_db,
      $_db.pesanan,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_pesananIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PembayaranTableFilterComposer
    extends Composer<_$AppDatabase, $PembayaranTable> {
  $$PembayaranTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dibuatPada => $composableBuilder(
    column: $table.dibuatPada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get jenis => $composableBuilder(
    column: $table.jenis,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get metode => $composableBuilder(
    column: $table.metode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get nominalRp => $composableBuilder(
    column: $table.nominalRp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get diterimaRp => $composableBuilder(
    column: $table.diterimaRp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get kembalianRp => $composableBuilder(
    column: $table.kembalianRp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dibayarPada => $composableBuilder(
    column: $table.dibayarPada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dibatalkanPada => $composableBuilder(
    column: $table.dibatalkanPada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get alasanBatal => $composableBuilder(
    column: $table.alasanBatal,
    builder: (column) => ColumnFilters(column),
  );

  $$PesananTableFilterComposer get pesananId {
    final $$PesananTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pesananId,
      referencedTable: $db.pesanan,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PesananTableFilterComposer(
            $db: $db,
            $table: $db.pesanan,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PembayaranTableOrderingComposer
    extends Composer<_$AppDatabase, $PembayaranTable> {
  $$PembayaranTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dibuatPada => $composableBuilder(
    column: $table.dibuatPada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get jenis => $composableBuilder(
    column: $table.jenis,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get metode => $composableBuilder(
    column: $table.metode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get nominalRp => $composableBuilder(
    column: $table.nominalRp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get diterimaRp => $composableBuilder(
    column: $table.diterimaRp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get kembalianRp => $composableBuilder(
    column: $table.kembalianRp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dibayarPada => $composableBuilder(
    column: $table.dibayarPada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dibatalkanPada => $composableBuilder(
    column: $table.dibatalkanPada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get alasanBatal => $composableBuilder(
    column: $table.alasanBatal,
    builder: (column) => ColumnOrderings(column),
  );

  $$PesananTableOrderingComposer get pesananId {
    final $$PesananTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pesananId,
      referencedTable: $db.pesanan,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PesananTableOrderingComposer(
            $db: $db,
            $table: $db.pesanan,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PembayaranTableAnnotationComposer
    extends Composer<_$AppDatabase, $PembayaranTable> {
  $$PembayaranTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get dibuatPada => $composableBuilder(
    column: $table.dibuatPada,
    builder: (column) => column,
  );

  GeneratedColumn<int> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => column,
  );

  GeneratedColumn<String> get jenis =>
      $composableBuilder(column: $table.jenis, builder: (column) => column);

  GeneratedColumn<String> get metode =>
      $composableBuilder(column: $table.metode, builder: (column) => column);

  GeneratedColumn<int> get nominalRp =>
      $composableBuilder(column: $table.nominalRp, builder: (column) => column);

  GeneratedColumn<int> get diterimaRp => $composableBuilder(
    column: $table.diterimaRp,
    builder: (column) => column,
  );

  GeneratedColumn<int> get kembalianRp => $composableBuilder(
    column: $table.kembalianRp,
    builder: (column) => column,
  );

  GeneratedColumn<int> get dibayarPada => $composableBuilder(
    column: $table.dibayarPada,
    builder: (column) => column,
  );

  GeneratedColumn<int> get dibatalkanPada => $composableBuilder(
    column: $table.dibatalkanPada,
    builder: (column) => column,
  );

  GeneratedColumn<String> get alasanBatal => $composableBuilder(
    column: $table.alasanBatal,
    builder: (column) => column,
  );

  $$PesananTableAnnotationComposer get pesananId {
    final $$PesananTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pesananId,
      referencedTable: $db.pesanan,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PesananTableAnnotationComposer(
            $db: $db,
            $table: $db.pesanan,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PembayaranTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PembayaranTable,
          PembayaranRow,
          $$PembayaranTableFilterComposer,
          $$PembayaranTableOrderingComposer,
          $$PembayaranTableAnnotationComposer,
          $$PembayaranTableCreateCompanionBuilder,
          $$PembayaranTableUpdateCompanionBuilder,
          (PembayaranRow, $$PembayaranTableReferences),
          PembayaranRow,
          PrefetchHooks Function({bool pesananId})
        > {
  $$PembayaranTableTableManager(_$AppDatabase db, $PembayaranTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PembayaranTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PembayaranTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PembayaranTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> dibuatPada = const Value.absent(),
                Value<int> diubahPada = const Value.absent(),
                Value<String> pesananId = const Value.absent(),
                Value<String> jenis = const Value.absent(),
                Value<String> metode = const Value.absent(),
                Value<int> nominalRp = const Value.absent(),
                Value<int?> diterimaRp = const Value.absent(),
                Value<int?> kembalianRp = const Value.absent(),
                Value<int> dibayarPada = const Value.absent(),
                Value<int?> dibatalkanPada = const Value.absent(),
                Value<String?> alasanBatal = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PembayaranCompanion(
                id: id,
                dibuatPada: dibuatPada,
                diubahPada: diubahPada,
                pesananId: pesananId,
                jenis: jenis,
                metode: metode,
                nominalRp: nominalRp,
                diterimaRp: diterimaRp,
                kembalianRp: kembalianRp,
                dibayarPada: dibayarPada,
                dibatalkanPada: dibatalkanPada,
                alasanBatal: alasanBatal,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> dibuatPada = const Value.absent(),
                Value<int> diubahPada = const Value.absent(),
                required String pesananId,
                required String jenis,
                required String metode,
                required int nominalRp,
                Value<int?> diterimaRp = const Value.absent(),
                Value<int?> kembalianRp = const Value.absent(),
                required int dibayarPada,
                Value<int?> dibatalkanPada = const Value.absent(),
                Value<String?> alasanBatal = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PembayaranCompanion.insert(
                id: id,
                dibuatPada: dibuatPada,
                diubahPada: diubahPada,
                pesananId: pesananId,
                jenis: jenis,
                metode: metode,
                nominalRp: nominalRp,
                diterimaRp: diterimaRp,
                kembalianRp: kembalianRp,
                dibayarPada: dibayarPada,
                dibatalkanPada: dibatalkanPada,
                alasanBatal: alasanBatal,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PembayaranTable, PembayaranRow>(table),
                  $$PembayaranTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({pesananId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (pesananId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.pesananId,
                        referencedTable: $$PembayaranTableReferences
                            ._pesananIdTable(db),
                        referencedColumn: $$PembayaranTableReferences
                            ._pesananIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$PembayaranTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PembayaranTable,
      PembayaranRow,
      $$PembayaranTableFilterComposer,
      $$PembayaranTableOrderingComposer,
      $$PembayaranTableAnnotationComposer,
      $$PembayaranTableCreateCompanionBuilder,
      $$PembayaranTableUpdateCompanionBuilder,
      (PembayaranRow, $$PembayaranTableReferences),
      PembayaranRow,
      PrefetchHooks Function({bool pesananId})
    >;
typedef $$PengeluaranTableCreateCompanionBuilder =
    PengeluaranCompanion Function({
      Value<String> id,
      Value<int> dibuatPada,
      Value<int> diubahPada,
      required String tanggal,
      required String kategoriId,
      required int nominalRp,
      Value<String?> catatan,
      Value<int?> dibatalkanPada,
      Value<String?> alasanBatal,
      Value<int> rowid,
    });
typedef $$PengeluaranTableUpdateCompanionBuilder =
    PengeluaranCompanion Function({
      Value<String> id,
      Value<int> dibuatPada,
      Value<int> diubahPada,
      Value<String> tanggal,
      Value<String> kategoriId,
      Value<int> nominalRp,
      Value<String?> catatan,
      Value<int?> dibatalkanPada,
      Value<String?> alasanBatal,
      Value<int> rowid,
    });

final class $$PengeluaranTableReferences
    extends BaseReferences<_$AppDatabase, $PengeluaranTable, PengeluaranRow> {
  $$PengeluaranTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $KategoriPengeluaranTable _kategoriIdTable(_$AppDatabase db) => db
      .kategoriPengeluaran
      .createAlias('pengeluaran__kategori_id__kategori_pengeluaran__id');

  $$KategoriPengeluaranTableProcessedTableManager get kategoriId {
    final $_column = $_itemColumn<String>('kategori_id')!;

    final manager = $$KategoriPengeluaranTableTableManager(
      $_db,
      $_db.kategoriPengeluaran,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_kategoriIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PengeluaranTableFilterComposer
    extends Composer<_$AppDatabase, $PengeluaranTable> {
  $$PengeluaranTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dibuatPada => $composableBuilder(
    column: $table.dibuatPada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tanggal => $composableBuilder(
    column: $table.tanggal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get nominalRp => $composableBuilder(
    column: $table.nominalRp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get catatan => $composableBuilder(
    column: $table.catatan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dibatalkanPada => $composableBuilder(
    column: $table.dibatalkanPada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get alasanBatal => $composableBuilder(
    column: $table.alasanBatal,
    builder: (column) => ColumnFilters(column),
  );

  $$KategoriPengeluaranTableFilterComposer get kategoriId {
    final $$KategoriPengeluaranTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.kategoriId,
      referencedTable: $db.kategoriPengeluaran,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$KategoriPengeluaranTableFilterComposer(
            $db: $db,
            $table: $db.kategoriPengeluaran,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PengeluaranTableOrderingComposer
    extends Composer<_$AppDatabase, $PengeluaranTable> {
  $$PengeluaranTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dibuatPada => $composableBuilder(
    column: $table.dibuatPada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tanggal => $composableBuilder(
    column: $table.tanggal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get nominalRp => $composableBuilder(
    column: $table.nominalRp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get catatan => $composableBuilder(
    column: $table.catatan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dibatalkanPada => $composableBuilder(
    column: $table.dibatalkanPada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get alasanBatal => $composableBuilder(
    column: $table.alasanBatal,
    builder: (column) => ColumnOrderings(column),
  );

  $$KategoriPengeluaranTableOrderingComposer get kategoriId {
    final $$KategoriPengeluaranTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.kategoriId,
          referencedTable: $db.kategoriPengeluaran,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$KategoriPengeluaranTableOrderingComposer(
                $db: $db,
                $table: $db.kategoriPengeluaran,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$PengeluaranTableAnnotationComposer
    extends Composer<_$AppDatabase, $PengeluaranTable> {
  $$PengeluaranTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get dibuatPada => $composableBuilder(
    column: $table.dibuatPada,
    builder: (column) => column,
  );

  GeneratedColumn<int> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => column,
  );

  GeneratedColumn<String> get tanggal =>
      $composableBuilder(column: $table.tanggal, builder: (column) => column);

  GeneratedColumn<int> get nominalRp =>
      $composableBuilder(column: $table.nominalRp, builder: (column) => column);

  GeneratedColumn<String> get catatan =>
      $composableBuilder(column: $table.catatan, builder: (column) => column);

  GeneratedColumn<int> get dibatalkanPada => $composableBuilder(
    column: $table.dibatalkanPada,
    builder: (column) => column,
  );

  GeneratedColumn<String> get alasanBatal => $composableBuilder(
    column: $table.alasanBatal,
    builder: (column) => column,
  );

  $$KategoriPengeluaranTableAnnotationComposer get kategoriId {
    final $$KategoriPengeluaranTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.kategoriId,
          referencedTable: $db.kategoriPengeluaran,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$KategoriPengeluaranTableAnnotationComposer(
                $db: $db,
                $table: $db.kategoriPengeluaran,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$PengeluaranTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PengeluaranTable,
          PengeluaranRow,
          $$PengeluaranTableFilterComposer,
          $$PengeluaranTableOrderingComposer,
          $$PengeluaranTableAnnotationComposer,
          $$PengeluaranTableCreateCompanionBuilder,
          $$PengeluaranTableUpdateCompanionBuilder,
          (PengeluaranRow, $$PengeluaranTableReferences),
          PengeluaranRow,
          PrefetchHooks Function({bool kategoriId})
        > {
  $$PengeluaranTableTableManager(_$AppDatabase db, $PengeluaranTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PengeluaranTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PengeluaranTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PengeluaranTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> dibuatPada = const Value.absent(),
                Value<int> diubahPada = const Value.absent(),
                Value<String> tanggal = const Value.absent(),
                Value<String> kategoriId = const Value.absent(),
                Value<int> nominalRp = const Value.absent(),
                Value<String?> catatan = const Value.absent(),
                Value<int?> dibatalkanPada = const Value.absent(),
                Value<String?> alasanBatal = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PengeluaranCompanion(
                id: id,
                dibuatPada: dibuatPada,
                diubahPada: diubahPada,
                tanggal: tanggal,
                kategoriId: kategoriId,
                nominalRp: nominalRp,
                catatan: catatan,
                dibatalkanPada: dibatalkanPada,
                alasanBatal: alasanBatal,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> dibuatPada = const Value.absent(),
                Value<int> diubahPada = const Value.absent(),
                required String tanggal,
                required String kategoriId,
                required int nominalRp,
                Value<String?> catatan = const Value.absent(),
                Value<int?> dibatalkanPada = const Value.absent(),
                Value<String?> alasanBatal = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PengeluaranCompanion.insert(
                id: id,
                dibuatPada: dibuatPada,
                diubahPada: diubahPada,
                tanggal: tanggal,
                kategoriId: kategoriId,
                nominalRp: nominalRp,
                catatan: catatan,
                dibatalkanPada: dibatalkanPada,
                alasanBatal: alasanBatal,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PengeluaranTable, PengeluaranRow>(table),
                  $$PengeluaranTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({kategoriId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (kategoriId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.kategoriId,
                        referencedTable: $$PengeluaranTableReferences
                            ._kategoriIdTable(db),
                        referencedColumn: $$PengeluaranTableReferences
                            ._kategoriIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$PengeluaranTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PengeluaranTable,
      PengeluaranRow,
      $$PengeluaranTableFilterComposer,
      $$PengeluaranTableOrderingComposer,
      $$PengeluaranTableAnnotationComposer,
      $$PengeluaranTableCreateCompanionBuilder,
      $$PengeluaranTableUpdateCompanionBuilder,
      (PengeluaranRow, $$PengeluaranTableReferences),
      PengeluaranRow,
      PrefetchHooks Function({bool kategoriId})
    >;
typedef $$TindakLanjutTableCreateCompanionBuilder =
    TindakLanjutCompanion Function({
      Value<String> id,
      Value<int> dibuatPada,
      Value<int> diubahPada,
      required String pesananId,
      required int tanggalPada,
      Value<String?> catatan,
      Value<String?> janjiAmbilTanggal,
      Value<int> rowid,
    });
typedef $$TindakLanjutTableUpdateCompanionBuilder =
    TindakLanjutCompanion Function({
      Value<String> id,
      Value<int> dibuatPada,
      Value<int> diubahPada,
      Value<String> pesananId,
      Value<int> tanggalPada,
      Value<String?> catatan,
      Value<String?> janjiAmbilTanggal,
      Value<int> rowid,
    });

final class $$TindakLanjutTableReferences
    extends BaseReferences<_$AppDatabase, $TindakLanjutTable, TindakLanjutRow> {
  $$TindakLanjutTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $PesananTable _pesananIdTable(_$AppDatabase db) =>
      db.pesanan.createAlias('tindak_lanjut__pesanan_id__pesanan__id');

  $$PesananTableProcessedTableManager get pesananId {
    final $_column = $_itemColumn<String>('pesanan_id')!;

    final manager = $$PesananTableTableManager(
      $_db,
      $_db.pesanan,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_pesananIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$TindakLanjutTableFilterComposer
    extends Composer<_$AppDatabase, $TindakLanjutTable> {
  $$TindakLanjutTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dibuatPada => $composableBuilder(
    column: $table.dibuatPada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get tanggalPada => $composableBuilder(
    column: $table.tanggalPada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get catatan => $composableBuilder(
    column: $table.catatan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get janjiAmbilTanggal => $composableBuilder(
    column: $table.janjiAmbilTanggal,
    builder: (column) => ColumnFilters(column),
  );

  $$PesananTableFilterComposer get pesananId {
    final $$PesananTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pesananId,
      referencedTable: $db.pesanan,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PesananTableFilterComposer(
            $db: $db,
            $table: $db.pesanan,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TindakLanjutTableOrderingComposer
    extends Composer<_$AppDatabase, $TindakLanjutTable> {
  $$TindakLanjutTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dibuatPada => $composableBuilder(
    column: $table.dibuatPada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get tanggalPada => $composableBuilder(
    column: $table.tanggalPada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get catatan => $composableBuilder(
    column: $table.catatan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get janjiAmbilTanggal => $composableBuilder(
    column: $table.janjiAmbilTanggal,
    builder: (column) => ColumnOrderings(column),
  );

  $$PesananTableOrderingComposer get pesananId {
    final $$PesananTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pesananId,
      referencedTable: $db.pesanan,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PesananTableOrderingComposer(
            $db: $db,
            $table: $db.pesanan,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TindakLanjutTableAnnotationComposer
    extends Composer<_$AppDatabase, $TindakLanjutTable> {
  $$TindakLanjutTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get dibuatPada => $composableBuilder(
    column: $table.dibuatPada,
    builder: (column) => column,
  );

  GeneratedColumn<int> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => column,
  );

  GeneratedColumn<int> get tanggalPada => $composableBuilder(
    column: $table.tanggalPada,
    builder: (column) => column,
  );

  GeneratedColumn<String> get catatan =>
      $composableBuilder(column: $table.catatan, builder: (column) => column);

  GeneratedColumn<String> get janjiAmbilTanggal => $composableBuilder(
    column: $table.janjiAmbilTanggal,
    builder: (column) => column,
  );

  $$PesananTableAnnotationComposer get pesananId {
    final $$PesananTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pesananId,
      referencedTable: $db.pesanan,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PesananTableAnnotationComposer(
            $db: $db,
            $table: $db.pesanan,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TindakLanjutTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TindakLanjutTable,
          TindakLanjutRow,
          $$TindakLanjutTableFilterComposer,
          $$TindakLanjutTableOrderingComposer,
          $$TindakLanjutTableAnnotationComposer,
          $$TindakLanjutTableCreateCompanionBuilder,
          $$TindakLanjutTableUpdateCompanionBuilder,
          (TindakLanjutRow, $$TindakLanjutTableReferences),
          TindakLanjutRow,
          PrefetchHooks Function({bool pesananId})
        > {
  $$TindakLanjutTableTableManager(_$AppDatabase db, $TindakLanjutTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TindakLanjutTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TindakLanjutTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TindakLanjutTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> dibuatPada = const Value.absent(),
                Value<int> diubahPada = const Value.absent(),
                Value<String> pesananId = const Value.absent(),
                Value<int> tanggalPada = const Value.absent(),
                Value<String?> catatan = const Value.absent(),
                Value<String?> janjiAmbilTanggal = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TindakLanjutCompanion(
                id: id,
                dibuatPada: dibuatPada,
                diubahPada: diubahPada,
                pesananId: pesananId,
                tanggalPada: tanggalPada,
                catatan: catatan,
                janjiAmbilTanggal: janjiAmbilTanggal,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> dibuatPada = const Value.absent(),
                Value<int> diubahPada = const Value.absent(),
                required String pesananId,
                required int tanggalPada,
                Value<String?> catatan = const Value.absent(),
                Value<String?> janjiAmbilTanggal = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TindakLanjutCompanion.insert(
                id: id,
                dibuatPada: dibuatPada,
                diubahPada: diubahPada,
                pesananId: pesananId,
                tanggalPada: tanggalPada,
                catatan: catatan,
                janjiAmbilTanggal: janjiAmbilTanggal,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TindakLanjutTable, TindakLanjutRow>(table),
                  $$TindakLanjutTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({pesananId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (pesananId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.pesananId,
                        referencedTable: $$TindakLanjutTableReferences
                            ._pesananIdTable(db),
                        referencedColumn: $$TindakLanjutTableReferences
                            ._pesananIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$TindakLanjutTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TindakLanjutTable,
      TindakLanjutRow,
      $$TindakLanjutTableFilterComposer,
      $$TindakLanjutTableOrderingComposer,
      $$TindakLanjutTableAnnotationComposer,
      $$TindakLanjutTableCreateCompanionBuilder,
      $$TindakLanjutTableUpdateCompanionBuilder,
      (TindakLanjutRow, $$TindakLanjutTableReferences),
      TindakLanjutRow,
      PrefetchHooks Function({bool pesananId})
    >;
typedef $$RiwayatPesananTableCreateCompanionBuilder =
    RiwayatPesananCompanion Function({
      Value<String> id,
      Value<int> dibuatPada,
      Value<int> diubahPada,
      required String pesananId,
      required int terjadiPada,
      required String jenis,
      Value<String?> sebelum,
      Value<String?> sesudah,
      Value<String?> alasan,
      Value<int> rowid,
    });
typedef $$RiwayatPesananTableUpdateCompanionBuilder =
    RiwayatPesananCompanion Function({
      Value<String> id,
      Value<int> dibuatPada,
      Value<int> diubahPada,
      Value<String> pesananId,
      Value<int> terjadiPada,
      Value<String> jenis,
      Value<String?> sebelum,
      Value<String?> sesudah,
      Value<String?> alasan,
      Value<int> rowid,
    });

final class $$RiwayatPesananTableReferences
    extends
        BaseReferences<_$AppDatabase, $RiwayatPesananTable, RiwayatPesananRow> {
  $$RiwayatPesananTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $PesananTable _pesananIdTable(_$AppDatabase db) =>
      db.pesanan.createAlias('riwayat_pesanan__pesanan_id__pesanan__id');

  $$PesananTableProcessedTableManager get pesananId {
    final $_column = $_itemColumn<String>('pesanan_id')!;

    final manager = $$PesananTableTableManager(
      $_db,
      $_db.pesanan,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_pesananIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$RiwayatPesananTableFilterComposer
    extends Composer<_$AppDatabase, $RiwayatPesananTable> {
  $$RiwayatPesananTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dibuatPada => $composableBuilder(
    column: $table.dibuatPada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get terjadiPada => $composableBuilder(
    column: $table.terjadiPada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get jenis => $composableBuilder(
    column: $table.jenis,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sebelum => $composableBuilder(
    column: $table.sebelum,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sesudah => $composableBuilder(
    column: $table.sesudah,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get alasan => $composableBuilder(
    column: $table.alasan,
    builder: (column) => ColumnFilters(column),
  );

  $$PesananTableFilterComposer get pesananId {
    final $$PesananTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pesananId,
      referencedTable: $db.pesanan,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PesananTableFilterComposer(
            $db: $db,
            $table: $db.pesanan,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RiwayatPesananTableOrderingComposer
    extends Composer<_$AppDatabase, $RiwayatPesananTable> {
  $$RiwayatPesananTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dibuatPada => $composableBuilder(
    column: $table.dibuatPada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get terjadiPada => $composableBuilder(
    column: $table.terjadiPada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get jenis => $composableBuilder(
    column: $table.jenis,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sebelum => $composableBuilder(
    column: $table.sebelum,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sesudah => $composableBuilder(
    column: $table.sesudah,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get alasan => $composableBuilder(
    column: $table.alasan,
    builder: (column) => ColumnOrderings(column),
  );

  $$PesananTableOrderingComposer get pesananId {
    final $$PesananTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pesananId,
      referencedTable: $db.pesanan,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PesananTableOrderingComposer(
            $db: $db,
            $table: $db.pesanan,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RiwayatPesananTableAnnotationComposer
    extends Composer<_$AppDatabase, $RiwayatPesananTable> {
  $$RiwayatPesananTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get dibuatPada => $composableBuilder(
    column: $table.dibuatPada,
    builder: (column) => column,
  );

  GeneratedColumn<int> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => column,
  );

  GeneratedColumn<int> get terjadiPada => $composableBuilder(
    column: $table.terjadiPada,
    builder: (column) => column,
  );

  GeneratedColumn<String> get jenis =>
      $composableBuilder(column: $table.jenis, builder: (column) => column);

  GeneratedColumn<String> get sebelum =>
      $composableBuilder(column: $table.sebelum, builder: (column) => column);

  GeneratedColumn<String> get sesudah =>
      $composableBuilder(column: $table.sesudah, builder: (column) => column);

  GeneratedColumn<String> get alasan =>
      $composableBuilder(column: $table.alasan, builder: (column) => column);

  $$PesananTableAnnotationComposer get pesananId {
    final $$PesananTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pesananId,
      referencedTable: $db.pesanan,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PesananTableAnnotationComposer(
            $db: $db,
            $table: $db.pesanan,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RiwayatPesananTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RiwayatPesananTable,
          RiwayatPesananRow,
          $$RiwayatPesananTableFilterComposer,
          $$RiwayatPesananTableOrderingComposer,
          $$RiwayatPesananTableAnnotationComposer,
          $$RiwayatPesananTableCreateCompanionBuilder,
          $$RiwayatPesananTableUpdateCompanionBuilder,
          (RiwayatPesananRow, $$RiwayatPesananTableReferences),
          RiwayatPesananRow,
          PrefetchHooks Function({bool pesananId})
        > {
  $$RiwayatPesananTableTableManager(
    _$AppDatabase db,
    $RiwayatPesananTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RiwayatPesananTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RiwayatPesananTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RiwayatPesananTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> dibuatPada = const Value.absent(),
                Value<int> diubahPada = const Value.absent(),
                Value<String> pesananId = const Value.absent(),
                Value<int> terjadiPada = const Value.absent(),
                Value<String> jenis = const Value.absent(),
                Value<String?> sebelum = const Value.absent(),
                Value<String?> sesudah = const Value.absent(),
                Value<String?> alasan = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RiwayatPesananCompanion(
                id: id,
                dibuatPada: dibuatPada,
                diubahPada: diubahPada,
                pesananId: pesananId,
                terjadiPada: terjadiPada,
                jenis: jenis,
                sebelum: sebelum,
                sesudah: sesudah,
                alasan: alasan,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> dibuatPada = const Value.absent(),
                Value<int> diubahPada = const Value.absent(),
                required String pesananId,
                required int terjadiPada,
                required String jenis,
                Value<String?> sebelum = const Value.absent(),
                Value<String?> sesudah = const Value.absent(),
                Value<String?> alasan = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RiwayatPesananCompanion.insert(
                id: id,
                dibuatPada: dibuatPada,
                diubahPada: diubahPada,
                pesananId: pesananId,
                terjadiPada: terjadiPada,
                jenis: jenis,
                sebelum: sebelum,
                sesudah: sesudah,
                alasan: alasan,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$RiwayatPesananTable, RiwayatPesananRow>(table),
                  $$RiwayatPesananTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({pesananId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (pesananId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.pesananId,
                        referencedTable: $$RiwayatPesananTableReferences
                            ._pesananIdTable(db),
                        referencedColumn: $$RiwayatPesananTableReferences
                            ._pesananIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$RiwayatPesananTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RiwayatPesananTable,
      RiwayatPesananRow,
      $$RiwayatPesananTableFilterComposer,
      $$RiwayatPesananTableOrderingComposer,
      $$RiwayatPesananTableAnnotationComposer,
      $$RiwayatPesananTableCreateCompanionBuilder,
      $$RiwayatPesananTableUpdateCompanionBuilder,
      (RiwayatPesananRow, $$RiwayatPesananTableReferences),
      RiwayatPesananRow,
      PrefetchHooks Function({bool pesananId})
    >;
typedef $$FotoPesananTableCreateCompanionBuilder =
    FotoPesananCompanion Function({
      Value<String> id,
      Value<int> dibuatPada,
      Value<int> diubahPada,
      required String pesananId,
      required String path,
      Value<int> rowid,
    });
typedef $$FotoPesananTableUpdateCompanionBuilder =
    FotoPesananCompanion Function({
      Value<String> id,
      Value<int> dibuatPada,
      Value<int> diubahPada,
      Value<String> pesananId,
      Value<String> path,
      Value<int> rowid,
    });

final class $$FotoPesananTableReferences
    extends BaseReferences<_$AppDatabase, $FotoPesananTable, FotoPesananRow> {
  $$FotoPesananTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $PesananTable _pesananIdTable(_$AppDatabase db) =>
      db.pesanan.createAlias('foto_pesanan__pesanan_id__pesanan__id');

  $$PesananTableProcessedTableManager get pesananId {
    final $_column = $_itemColumn<String>('pesanan_id')!;

    final manager = $$PesananTableTableManager(
      $_db,
      $_db.pesanan,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_pesananIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$FotoPesananTableFilterComposer
    extends Composer<_$AppDatabase, $FotoPesananTable> {
  $$FotoPesananTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dibuatPada => $composableBuilder(
    column: $table.dibuatPada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get path => $composableBuilder(
    column: $table.path,
    builder: (column) => ColumnFilters(column),
  );

  $$PesananTableFilterComposer get pesananId {
    final $$PesananTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pesananId,
      referencedTable: $db.pesanan,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PesananTableFilterComposer(
            $db: $db,
            $table: $db.pesanan,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FotoPesananTableOrderingComposer
    extends Composer<_$AppDatabase, $FotoPesananTable> {
  $$FotoPesananTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dibuatPada => $composableBuilder(
    column: $table.dibuatPada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get path => $composableBuilder(
    column: $table.path,
    builder: (column) => ColumnOrderings(column),
  );

  $$PesananTableOrderingComposer get pesananId {
    final $$PesananTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pesananId,
      referencedTable: $db.pesanan,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PesananTableOrderingComposer(
            $db: $db,
            $table: $db.pesanan,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FotoPesananTableAnnotationComposer
    extends Composer<_$AppDatabase, $FotoPesananTable> {
  $$FotoPesananTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get dibuatPada => $composableBuilder(
    column: $table.dibuatPada,
    builder: (column) => column,
  );

  GeneratedColumn<int> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => column,
  );

  GeneratedColumn<String> get path =>
      $composableBuilder(column: $table.path, builder: (column) => column);

  $$PesananTableAnnotationComposer get pesananId {
    final $$PesananTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pesananId,
      referencedTable: $db.pesanan,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PesananTableAnnotationComposer(
            $db: $db,
            $table: $db.pesanan,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FotoPesananTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FotoPesananTable,
          FotoPesananRow,
          $$FotoPesananTableFilterComposer,
          $$FotoPesananTableOrderingComposer,
          $$FotoPesananTableAnnotationComposer,
          $$FotoPesananTableCreateCompanionBuilder,
          $$FotoPesananTableUpdateCompanionBuilder,
          (FotoPesananRow, $$FotoPesananTableReferences),
          FotoPesananRow,
          PrefetchHooks Function({bool pesananId})
        > {
  $$FotoPesananTableTableManager(_$AppDatabase db, $FotoPesananTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FotoPesananTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FotoPesananTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FotoPesananTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> dibuatPada = const Value.absent(),
                Value<int> diubahPada = const Value.absent(),
                Value<String> pesananId = const Value.absent(),
                Value<String> path = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FotoPesananCompanion(
                id: id,
                dibuatPada: dibuatPada,
                diubahPada: diubahPada,
                pesananId: pesananId,
                path: path,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> dibuatPada = const Value.absent(),
                Value<int> diubahPada = const Value.absent(),
                required String pesananId,
                required String path,
                Value<int> rowid = const Value.absent(),
              }) => FotoPesananCompanion.insert(
                id: id,
                dibuatPada: dibuatPada,
                diubahPada: diubahPada,
                pesananId: pesananId,
                path: path,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$FotoPesananTable, FotoPesananRow>(table),
                  $$FotoPesananTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({pesananId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (pesananId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.pesananId,
                        referencedTable: $$FotoPesananTableReferences
                            ._pesananIdTable(db),
                        referencedColumn: $$FotoPesananTableReferences
                            ._pesananIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$FotoPesananTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FotoPesananTable,
      FotoPesananRow,
      $$FotoPesananTableFilterComposer,
      $$FotoPesananTableOrderingComposer,
      $$FotoPesananTableAnnotationComposer,
      $$FotoPesananTableCreateCompanionBuilder,
      $$FotoPesananTableUpdateCompanionBuilder,
      (FotoPesananRow, $$FotoPesananTableReferences),
      FotoPesananRow,
      PrefetchHooks Function({bool pesananId})
    >;
typedef $$PenghitungNotaTableCreateCompanionBuilder =
    PenghitungNotaCompanion Function({
      Value<int> dibuatPada,
      Value<int> diubahPada,
      required String tanggal,
      required int terakhir,
      Value<int> rowid,
    });
typedef $$PenghitungNotaTableUpdateCompanionBuilder =
    PenghitungNotaCompanion Function({
      Value<int> dibuatPada,
      Value<int> diubahPada,
      Value<String> tanggal,
      Value<int> terakhir,
      Value<int> rowid,
    });

class $$PenghitungNotaTableFilterComposer
    extends Composer<_$AppDatabase, $PenghitungNotaTable> {
  $$PenghitungNotaTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get dibuatPada => $composableBuilder(
    column: $table.dibuatPada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tanggal => $composableBuilder(
    column: $table.tanggal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get terakhir => $composableBuilder(
    column: $table.terakhir,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PenghitungNotaTableOrderingComposer
    extends Composer<_$AppDatabase, $PenghitungNotaTable> {
  $$PenghitungNotaTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get dibuatPada => $composableBuilder(
    column: $table.dibuatPada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tanggal => $composableBuilder(
    column: $table.tanggal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get terakhir => $composableBuilder(
    column: $table.terakhir,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PenghitungNotaTableAnnotationComposer
    extends Composer<_$AppDatabase, $PenghitungNotaTable> {
  $$PenghitungNotaTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get dibuatPada => $composableBuilder(
    column: $table.dibuatPada,
    builder: (column) => column,
  );

  GeneratedColumn<int> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => column,
  );

  GeneratedColumn<String> get tanggal =>
      $composableBuilder(column: $table.tanggal, builder: (column) => column);

  GeneratedColumn<int> get terakhir =>
      $composableBuilder(column: $table.terakhir, builder: (column) => column);
}

class $$PenghitungNotaTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PenghitungNotaTable,
          PenghitungNotaRow,
          $$PenghitungNotaTableFilterComposer,
          $$PenghitungNotaTableOrderingComposer,
          $$PenghitungNotaTableAnnotationComposer,
          $$PenghitungNotaTableCreateCompanionBuilder,
          $$PenghitungNotaTableUpdateCompanionBuilder,
          (
            PenghitungNotaRow,
            BaseReferences<
              _$AppDatabase,
              $PenghitungNotaTable,
              PenghitungNotaRow
            >,
          ),
          PenghitungNotaRow,
          PrefetchHooks Function()
        > {
  $$PenghitungNotaTableTableManager(
    _$AppDatabase db,
    $PenghitungNotaTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PenghitungNotaTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PenghitungNotaTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PenghitungNotaTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> dibuatPada = const Value.absent(),
                Value<int> diubahPada = const Value.absent(),
                Value<String> tanggal = const Value.absent(),
                Value<int> terakhir = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PenghitungNotaCompanion(
                dibuatPada: dibuatPada,
                diubahPada: diubahPada,
                tanggal: tanggal,
                terakhir: terakhir,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<int> dibuatPada = const Value.absent(),
                Value<int> diubahPada = const Value.absent(),
                required String tanggal,
                required int terakhir,
                Value<int> rowid = const Value.absent(),
              }) => PenghitungNotaCompanion.insert(
                dibuatPada: dibuatPada,
                diubahPada: diubahPada,
                tanggal: tanggal,
                terakhir: terakhir,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PenghitungNotaTable, PenghitungNotaRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $PenghitungNotaTable,
                    PenghitungNotaRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PenghitungNotaTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PenghitungNotaTable,
      PenghitungNotaRow,
      $$PenghitungNotaTableFilterComposer,
      $$PenghitungNotaTableOrderingComposer,
      $$PenghitungNotaTableAnnotationComposer,
      $$PenghitungNotaTableCreateCompanionBuilder,
      $$PenghitungNotaTableUpdateCompanionBuilder,
      (
        PenghitungNotaRow,
        BaseReferences<_$AppDatabase, $PenghitungNotaTable, PenghitungNotaRow>,
      ),
      PenghitungNotaRow,
      PrefetchHooks Function()
    >;
typedef $$LisensiTableCreateCompanionBuilder = LisensiCompanion Function({
  Value<int> dibuatPada,
  Value<int> diubahPada,
  Value<String> id,
  required String noLisensi,
  Value<String?> email,
  required String idPerangkat,
  required String kodeAktivasi,
  required int versiMayor,
  required int diaktifkanPada,
  Value<int> rowid,
});
typedef $$LisensiTableUpdateCompanionBuilder = LisensiCompanion Function({
  Value<int> dibuatPada,
  Value<int> diubahPada,
  Value<String> id,
  Value<String> noLisensi,
  Value<String?> email,
  Value<String> idPerangkat,
  Value<String> kodeAktivasi,
  Value<int> versiMayor,
  Value<int> diaktifkanPada,
  Value<int> rowid,
});

class $$LisensiTableFilterComposer
    extends Composer<_$AppDatabase, $LisensiTable> {
  $$LisensiTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get dibuatPada => $composableBuilder(
    column: $table.dibuatPada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get noLisensi => $composableBuilder(
    column: $table.noLisensi,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get idPerangkat => $composableBuilder(
    column: $table.idPerangkat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kodeAktivasi => $composableBuilder(
    column: $table.kodeAktivasi,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get versiMayor => $composableBuilder(
    column: $table.versiMayor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get diaktifkanPada => $composableBuilder(
    column: $table.diaktifkanPada,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LisensiTableOrderingComposer
    extends Composer<_$AppDatabase, $LisensiTable> {
  $$LisensiTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get dibuatPada => $composableBuilder(
    column: $table.dibuatPada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get noLisensi => $composableBuilder(
    column: $table.noLisensi,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get idPerangkat => $composableBuilder(
    column: $table.idPerangkat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kodeAktivasi => $composableBuilder(
    column: $table.kodeAktivasi,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get versiMayor => $composableBuilder(
    column: $table.versiMayor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get diaktifkanPada => $composableBuilder(
    column: $table.diaktifkanPada,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LisensiTableAnnotationComposer
    extends Composer<_$AppDatabase, $LisensiTable> {
  $$LisensiTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get dibuatPada => $composableBuilder(
    column: $table.dibuatPada,
    builder: (column) => column,
  );

  GeneratedColumn<int> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => column,
  );

  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get noLisensi =>
      $composableBuilder(column: $table.noLisensi, builder: (column) => column);

  GeneratedColumn<String> get email =>
      $composableBuilder(column: $table.email, builder: (column) => column);

  GeneratedColumn<String> get idPerangkat => $composableBuilder(
    column: $table.idPerangkat,
    builder: (column) => column,
  );

  GeneratedColumn<String> get kodeAktivasi => $composableBuilder(
    column: $table.kodeAktivasi,
    builder: (column) => column,
  );

  GeneratedColumn<int> get versiMayor => $composableBuilder(
    column: $table.versiMayor,
    builder: (column) => column,
  );

  GeneratedColumn<int> get diaktifkanPada => $composableBuilder(
    column: $table.diaktifkanPada,
    builder: (column) => column,
  );
}

class $$LisensiTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LisensiTable,
          LisensiRow,
          $$LisensiTableFilterComposer,
          $$LisensiTableOrderingComposer,
          $$LisensiTableAnnotationComposer,
          $$LisensiTableCreateCompanionBuilder,
          $$LisensiTableUpdateCompanionBuilder,
          (
            LisensiRow,
            BaseReferences<_$AppDatabase, $LisensiTable, LisensiRow>,
          ),
          LisensiRow,
          PrefetchHooks Function()
        > {
  $$LisensiTableTableManager(_$AppDatabase db, $LisensiTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LisensiTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LisensiTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LisensiTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> dibuatPada = const Value.absent(),
                Value<int> diubahPada = const Value.absent(),
                Value<String> id = const Value.absent(),
                Value<String> noLisensi = const Value.absent(),
                Value<String?> email = const Value.absent(),
                Value<String> idPerangkat = const Value.absent(),
                Value<String> kodeAktivasi = const Value.absent(),
                Value<int> versiMayor = const Value.absent(),
                Value<int> diaktifkanPada = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LisensiCompanion(
                dibuatPada: dibuatPada,
                diubahPada: diubahPada,
                id: id,
                noLisensi: noLisensi,
                email: email,
                idPerangkat: idPerangkat,
                kodeAktivasi: kodeAktivasi,
                versiMayor: versiMayor,
                diaktifkanPada: diaktifkanPada,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<int> dibuatPada = const Value.absent(),
                Value<int> diubahPada = const Value.absent(),
                Value<String> id = const Value.absent(),
                required String noLisensi,
                Value<String?> email = const Value.absent(),
                required String idPerangkat,
                required String kodeAktivasi,
                required int versiMayor,
                required int diaktifkanPada,
                Value<int> rowid = const Value.absent(),
              }) => LisensiCompanion.insert(
                dibuatPada: dibuatPada,
                diubahPada: diubahPada,
                id: id,
                noLisensi: noLisensi,
                email: email,
                idPerangkat: idPerangkat,
                kodeAktivasi: kodeAktivasi,
                versiMayor: versiMayor,
                diaktifkanPada: diaktifkanPada,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LisensiTable, LisensiRow>(table),
                  BaseReferences<_$AppDatabase, $LisensiTable, LisensiRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LisensiTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LisensiTable,
      LisensiRow,
      $$LisensiTableFilterComposer,
      $$LisensiTableOrderingComposer,
      $$LisensiTableAnnotationComposer,
      $$LisensiTableCreateCompanionBuilder,
      $$LisensiTableUpdateCompanionBuilder,
      (LisensiRow, BaseReferences<_$AppDatabase, $LisensiTable, LisensiRow>),
      LisensiRow,
      PrefetchHooks Function()
    >;
typedef $$PrinterTableCreateCompanionBuilder = PrinterCompanion Function({
  Value<int> dibuatPada,
  Value<int> diubahPada,
  Value<String> id,
  required String nama,
  required String alamatMac,
  Value<int> lebarMm,
  Value<int> rowid,
});
typedef $$PrinterTableUpdateCompanionBuilder = PrinterCompanion Function({
  Value<int> dibuatPada,
  Value<int> diubahPada,
  Value<String> id,
  Value<String> nama,
  Value<String> alamatMac,
  Value<int> lebarMm,
  Value<int> rowid,
});

class $$PrinterTableFilterComposer
    extends Composer<_$AppDatabase, $PrinterTable> {
  $$PrinterTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get dibuatPada => $composableBuilder(
    column: $table.dibuatPada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nama => $composableBuilder(
    column: $table.nama,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get alamatMac => $composableBuilder(
    column: $table.alamatMac,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lebarMm => $composableBuilder(
    column: $table.lebarMm,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PrinterTableOrderingComposer
    extends Composer<_$AppDatabase, $PrinterTable> {
  $$PrinterTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get dibuatPada => $composableBuilder(
    column: $table.dibuatPada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nama => $composableBuilder(
    column: $table.nama,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get alamatMac => $composableBuilder(
    column: $table.alamatMac,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lebarMm => $composableBuilder(
    column: $table.lebarMm,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PrinterTableAnnotationComposer
    extends Composer<_$AppDatabase, $PrinterTable> {
  $$PrinterTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get dibuatPada => $composableBuilder(
    column: $table.dibuatPada,
    builder: (column) => column,
  );

  GeneratedColumn<int> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => column,
  );

  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nama =>
      $composableBuilder(column: $table.nama, builder: (column) => column);

  GeneratedColumn<String> get alamatMac =>
      $composableBuilder(column: $table.alamatMac, builder: (column) => column);

  GeneratedColumn<int> get lebarMm =>
      $composableBuilder(column: $table.lebarMm, builder: (column) => column);
}

class $$PrinterTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PrinterTable,
          PrinterRow,
          $$PrinterTableFilterComposer,
          $$PrinterTableOrderingComposer,
          $$PrinterTableAnnotationComposer,
          $$PrinterTableCreateCompanionBuilder,
          $$PrinterTableUpdateCompanionBuilder,
          (
            PrinterRow,
            BaseReferences<_$AppDatabase, $PrinterTable, PrinterRow>,
          ),
          PrinterRow,
          PrefetchHooks Function()
        > {
  $$PrinterTableTableManager(_$AppDatabase db, $PrinterTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PrinterTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PrinterTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PrinterTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> dibuatPada = const Value.absent(),
                Value<int> diubahPada = const Value.absent(),
                Value<String> id = const Value.absent(),
                Value<String> nama = const Value.absent(),
                Value<String> alamatMac = const Value.absent(),
                Value<int> lebarMm = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PrinterCompanion(
                dibuatPada: dibuatPada,
                diubahPada: diubahPada,
                id: id,
                nama: nama,
                alamatMac: alamatMac,
                lebarMm: lebarMm,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<int> dibuatPada = const Value.absent(),
                Value<int> diubahPada = const Value.absent(),
                Value<String> id = const Value.absent(),
                required String nama,
                required String alamatMac,
                Value<int> lebarMm = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PrinterCompanion.insert(
                dibuatPada: dibuatPada,
                diubahPada: diubahPada,
                id: id,
                nama: nama,
                alamatMac: alamatMac,
                lebarMm: lebarMm,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PrinterTable, PrinterRow>(table),
                  BaseReferences<_$AppDatabase, $PrinterTable, PrinterRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PrinterTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PrinterTable,
      PrinterRow,
      $$PrinterTableFilterComposer,
      $$PrinterTableOrderingComposer,
      $$PrinterTableAnnotationComposer,
      $$PrinterTableCreateCompanionBuilder,
      $$PrinterTableUpdateCompanionBuilder,
      (PrinterRow, BaseReferences<_$AppDatabase, $PrinterTable, PrinterRow>),
      PrinterRow,
      PrefetchHooks Function()
    >;
typedef $$LogBackupTableCreateCompanionBuilder = LogBackupCompanion Function({
  Value<String> id,
  Value<int> dibuatPada,
  Value<int> diubahPada,
  required String path,
  required int ukuran,
  Value<int?> dibagikanPada,
  Value<int> rowid,
});
typedef $$LogBackupTableUpdateCompanionBuilder = LogBackupCompanion Function({
  Value<String> id,
  Value<int> dibuatPada,
  Value<int> diubahPada,
  Value<String> path,
  Value<int> ukuran,
  Value<int?> dibagikanPada,
  Value<int> rowid,
});

class $$LogBackupTableFilterComposer
    extends Composer<_$AppDatabase, $LogBackupTable> {
  $$LogBackupTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dibuatPada => $composableBuilder(
    column: $table.dibuatPada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get path => $composableBuilder(
    column: $table.path,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get ukuran => $composableBuilder(
    column: $table.ukuran,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dibagikanPada => $composableBuilder(
    column: $table.dibagikanPada,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LogBackupTableOrderingComposer
    extends Composer<_$AppDatabase, $LogBackupTable> {
  $$LogBackupTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dibuatPada => $composableBuilder(
    column: $table.dibuatPada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get path => $composableBuilder(
    column: $table.path,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get ukuran => $composableBuilder(
    column: $table.ukuran,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dibagikanPada => $composableBuilder(
    column: $table.dibagikanPada,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LogBackupTableAnnotationComposer
    extends Composer<_$AppDatabase, $LogBackupTable> {
  $$LogBackupTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get dibuatPada => $composableBuilder(
    column: $table.dibuatPada,
    builder: (column) => column,
  );

  GeneratedColumn<int> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => column,
  );

  GeneratedColumn<String> get path =>
      $composableBuilder(column: $table.path, builder: (column) => column);

  GeneratedColumn<int> get ukuran =>
      $composableBuilder(column: $table.ukuran, builder: (column) => column);

  GeneratedColumn<int> get dibagikanPada => $composableBuilder(
    column: $table.dibagikanPada,
    builder: (column) => column,
  );
}

class $$LogBackupTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LogBackupTable,
          LogBackupRow,
          $$LogBackupTableFilterComposer,
          $$LogBackupTableOrderingComposer,
          $$LogBackupTableAnnotationComposer,
          $$LogBackupTableCreateCompanionBuilder,
          $$LogBackupTableUpdateCompanionBuilder,
          (
            LogBackupRow,
            BaseReferences<_$AppDatabase, $LogBackupTable, LogBackupRow>,
          ),
          LogBackupRow,
          PrefetchHooks Function()
        > {
  $$LogBackupTableTableManager(_$AppDatabase db, $LogBackupTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LogBackupTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LogBackupTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LogBackupTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> dibuatPada = const Value.absent(),
                Value<int> diubahPada = const Value.absent(),
                Value<String> path = const Value.absent(),
                Value<int> ukuran = const Value.absent(),
                Value<int?> dibagikanPada = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LogBackupCompanion(
                id: id,
                dibuatPada: dibuatPada,
                diubahPada: diubahPada,
                path: path,
                ukuran: ukuran,
                dibagikanPada: dibagikanPada,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> dibuatPada = const Value.absent(),
                Value<int> diubahPada = const Value.absent(),
                required String path,
                required int ukuran,
                Value<int?> dibagikanPada = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LogBackupCompanion.insert(
                id: id,
                dibuatPada: dibuatPada,
                diubahPada: diubahPada,
                path: path,
                ukuran: ukuran,
                dibagikanPada: dibagikanPada,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LogBackupTable, LogBackupRow>(table),
                  BaseReferences<_$AppDatabase, $LogBackupTable, LogBackupRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LogBackupTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LogBackupTable,
      LogBackupRow,
      $$LogBackupTableFilterComposer,
      $$LogBackupTableOrderingComposer,
      $$LogBackupTableAnnotationComposer,
      $$LogBackupTableCreateCompanionBuilder,
      $$LogBackupTableUpdateCompanionBuilder,
      (
        LogBackupRow,
        BaseReferences<_$AppDatabase, $LogBackupTable, LogBackupRow>,
      ),
      LogBackupRow,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$PengaturanTableTableManager get pengaturan =>
      $$PengaturanTableTableManager(_db, _db.pengaturan);
  $$JamOperasionalTableTableManager get jamOperasional =>
      $$JamOperasionalTableTableManager(_db, _db.jamOperasional);
  $$HariLiburTableTableManager get hariLibur =>
      $$HariLiburTableTableManager(_db, _db.hariLibur);
  $$KelasKecepatanTableTableManager get kelasKecepatan =>
      $$KelasKecepatanTableTableManager(_db, _db.kelasKecepatan);
  $$SatuanHitungTableTableManager get satuanHitung =>
      $$SatuanHitungTableTableManager(_db, _db.satuanHitung);
  $$LayananTableTableManager get layanan =>
      $$LayananTableTableManager(_db, _db.layanan);
  $$LayananPascaCuciTableTableManager get layananPascaCuci =>
      $$LayananPascaCuciTableTableManager(_db, _db.layananPascaCuci);
  $$LayananBiayaKelasTableTableManager get layananBiayaKelas =>
      $$LayananBiayaKelasTableTableManager(_db, _db.layananBiayaKelas);
  $$MesinTableTableManager get mesin =>
      $$MesinTableTableManager(_db, _db.mesin);
  $$KategoriPengeluaranTableTableManager get kategoriPengeluaran =>
      $$KategoriPengeluaranTableTableManager(_db, _db.kategoriPengeluaran);
  $$PelangganTableTableManager get pelanggan =>
      $$PelangganTableTableManager(_db, _db.pelanggan);
  $$PesananTableTableManager get pesanan =>
      $$PesananTableTableManager(_db, _db.pesanan);
  $$ItemPesananTableTableManager get itemPesanan =>
      $$ItemPesananTableTableManager(_db, _db.itemPesanan);
  $$SiklusTableTableManager get siklus =>
      $$SiklusTableTableManager(_db, _db.siklus);
  $$PembayaranTableTableManager get pembayaran =>
      $$PembayaranTableTableManager(_db, _db.pembayaran);
  $$PengeluaranTableTableManager get pengeluaran =>
      $$PengeluaranTableTableManager(_db, _db.pengeluaran);
  $$TindakLanjutTableTableManager get tindakLanjut =>
      $$TindakLanjutTableTableManager(_db, _db.tindakLanjut);
  $$RiwayatPesananTableTableManager get riwayatPesanan =>
      $$RiwayatPesananTableTableManager(_db, _db.riwayatPesanan);
  $$FotoPesananTableTableManager get fotoPesanan =>
      $$FotoPesananTableTableManager(_db, _db.fotoPesanan);
  $$PenghitungNotaTableTableManager get penghitungNota =>
      $$PenghitungNotaTableTableManager(_db, _db.penghitungNota);
  $$LisensiTableTableManager get lisensi =>
      $$LisensiTableTableManager(_db, _db.lisensi);
  $$PrinterTableTableManager get printer =>
      $$PrinterTableTableManager(_db, _db.printer);
  $$LogBackupTableTableManager get logBackup =>
      $$LogBackupTableTableManager(_db, _db.logBackup);
}
