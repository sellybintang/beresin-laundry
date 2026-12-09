import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show ProviderListenable;
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../core/format.dart';
import '../../data/db/app_database.dart';
import '../../data/repository/antrian_repository.dart' show StatusMesin;
import '../../data/repository/master_repository.dart';
import '../../domain/harga/harga_order.dart';
import '../umum/widget_umum.dart';
import 'dialog_master.dart';

// ===================================================================== menu

/// Lainnya › Master data (USERFLOW F15).
class MasterPage extends ConsumerWidget {
  const MasterPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final layanan = ref.watch(layananDetailProvider).value ?? const [];
    final kelas = ref.watch(kelasProvider).value ?? const [];
    final mesin = ref.watch(mesinProvider).value ?? const [];
    Widget menu(String kunci, IconData ikon, String judul, String info) =>
        ListTile(
          key: ValueKey('master.$kunci'),
          leading: Icon(ikon),
          title: Text(judul),
          subtitle: Text(info),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => context.go('/lainnya/master/$kunci'),
        );
    return Scaffold(
      appBar: AppBar(title: const Text('Master data')),
      body: ListView(
        children: [
          menu(
            'layanan',
            Icons.local_offer_outlined,
            'Layanan & harga',
            '${layanan.where((l) => !l.layanan.nonaktif).length} layanan aktif',
          ),
          menu(
            'kelas',
            Icons.speed_outlined,
            'Kelas kecepatan',
            kelas.where((k) => !k.nonaktif).map((k) => k.nama).join(' · '),
          ),
          menu(
            'mesin',
            Icons.local_laundry_service_outlined,
            'Mesin cuci',
            '${mesin.length} mesin',
          ),
          menu(
            'satuan',
            Icons.straighten,
            'Satuan hitung',
            'pcs, pasang, m², …',
          ),
          menu(
            'kategori',
            Icons.category_outlined,
            'Kategori pengeluaran',
            'Deterjen, listrik, gaji, …',
          ),
        ],
      ),
    );
  }
}

// ============================================================ US-301/302

/// SCR-21 daftar layanan.
class LayananListPage extends ConsumerWidget {
  const LayananListPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final data = ref.watch(layananDetailProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Layanan & harga')),
      floatingActionButton: FloatingActionButton.extended(
        key: const ValueKey('layanan.tambah'),
        onPressed: () => _pilihTipeBaru(context),
        icon: const Icon(Icons.add),
        label: const Text('Layanan'),
      ),
      body: data.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('$e')),
        data: (semua) => ListView(
          padding: const EdgeInsets.only(bottom: 88),
          children: [
            for (final tipe in ['kiloan', 'satuan']) ...[
              JudulBagian(tipe == 'kiloan' ? 'Kiloan' : 'Satuan'),
              for (final l in semua.where((x) => x.layanan.tipe == tipe))
                ListTile(
                  key: ValueKey('layanan.item_${l.layanan.id}'),
                  title: Text(
                    l.layanan.nama,
                    style: l.layanan.nonaktif
                        ? TextStyle(color: Theme.of(context).disabledColor)
                        : null,
                  ),
                  subtitle: Text(
                    l.layanan.nonaktif
                        ? 'Nonaktif'
                        : ringkasanLayanan(
                            LayananDenganSatuan(l.layanan, l.satuan),
                          ),
                  ),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () =>
                      context.go('/lainnya/master/layanan/${l.layanan.id}'),
                ),
            ],
          ],
        ),
      ),
    );
  }

  Future<void> _pilihTipeBaru(BuildContext context) async {
    final tipe = await showModalBottomSheet<String>(
      context: context,
      builder: (c) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              key: const ValueKey('layanan.baru_kiloan'),
              leading: const Icon(Icons.scale_outlined),
              title: const Text('Kiloan'),
              subtitle: const Text('Harga per kg, mis. Cuci Setrika'),
              onTap: () => Navigator.pop(c, 'kiloan'),
            ),
            ListTile(
              key: const ValueKey('layanan.baru_satuan'),
              leading: const Icon(Icons.checkroom_outlined),
              title: const Text('Satuan'),
              subtitle: const Text('Harga per pcs/pasang/m², mis. Bed Cover'),
              onTap: () => Navigator.pop(c, 'satuan'),
            ),
          ],
        ),
      ),
    );
    if (tipe != null && context.mounted) {
      context.go('/lainnya/master/layanan/baru-$tipe');
    }
  }
}

/// Isian biaya kelas satu baris (P-16): persen atau nominal.
class IsianBiaya {
  IsianBiaya(BiayaKelas b)
    : jenis = b.jenis,
      nilai = TextEditingController(
        text: b.nilai == 0
            ? '0'
            : b.jenis == JenisBiaya.persen
            ? formatJumlahMilli(b.nilai * 10)
            : formatRupiah(b.nilai).replaceFirst('Rp ', ''),
      );

  JenisBiaya jenis;
  final TextEditingController nilai;

  /// `null` bila isian tidak valid.
  BiayaKelas? baca() {
    if (jenis == JenisBiaya.persen) {
      final m = parseDesimalMilli(nilai.text.isEmpty ? '0' : nilai.text);
      if (m == null || m % 10 != 0) return null;
      return BiayaKelas(jenis, m ~/ 10);
    }
    final r = parseRupiah(nilai.text.isEmpty ? '0' : nilai.text);
    return r == null ? null : BiayaKelas(jenis, r);
  }
}

/// Pilihan persen/nominal + nilai (dipakai form layanan & kelas).
class EditorBiaya extends StatefulWidget {
  const EditorBiaya({
    super.key,
    required this.kunci,
    required this.isian,
    required this.per,
    this.hargaNormal,
  });

  final String kunci;
  final IsianBiaya isian;
  final String per;

  /// Untuk contoh hitung (mis. Rp 7.000/kg → +50% = Rp 3.500/kg).
  final int? hargaNormal;

  @override
  State<EditorBiaya> createState() => _EditorBiayaState();
}

class _EditorBiayaState extends State<EditorBiaya> {
  IsianBiaya get _i => widget.isian;

  @override
  Widget build(BuildContext context) {
    final b = _i.baca();
    String? contoh;
    if (b != null && widget.hargaNormal != null && b.nilai > 0) {
      final tambah = b.jenis == JenisBiaya.persen
          ? HargaOrder.bagiBulat(widget.hargaNormal! * b.nilai, 10000)
          : b.nilai;
      contoh =
          '${formatRupiah(widget.hargaNormal!)} + ${formatRupiah(tambah)} = '
          '${formatRupiah(widget.hargaNormal! + tambah)}/${widget.per}';
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SegmentedButton<JenisBiaya>(
          key: ValueKey('${widget.kunci}.jenis'),
          segments: [
            const ButtonSegment(
              value: JenisBiaya.persen,
              label: Text('Persen'),
            ),
            ButtonSegment(
              value: JenisBiaya.nominal,
              label: Text('Rp per ${widget.per}'),
            ),
          ],
          selected: {_i.jenis},
          onSelectionChanged: (s) => setState(() {
            _i.jenis = s.first;
            _i.nilai.text = '0';
          }),
        ),
        const SizedBox(height: 8),
        TextFormField(
          key: ValueKey('${widget.kunci}.nilai'),
          controller: _i.nilai,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          onChanged: (_) => setState(() {}),
          decoration: InputDecoration(
            labelText: 'Biaya tambahan',
            prefixText: _i.jenis == JenisBiaya.nominal ? 'Rp ' : null,
            suffixText: _i.jenis == JenisBiaya.persen ? '%' : '/${widget.per}',
            helperText: contoh,
          ),
          validator: (_) {
            final x = _i.baca();
            if (x == null) return 'Angka tidak valid';
            return BiayaKelas.validasi(x.jenis, x.nilai);
          },
        ),
      ],
    );
  }
}

/// Form layanan kiloan/satuan (US-301 KP1, US-302 KP1) termasuk biaya
/// kelas per layanan (P-16) dan durasi pasca-cuci per kelas.
class LayananFormPage extends ConsumerStatefulWidget {
  const LayananFormPage({super.key, this.id, this.tipeBaru});

  /// `null` untuk layanan baru.
  final String? id;
  final TipeLayanan? tipeBaru;

  @override
  ConsumerState<LayananFormPage> createState() => _LayananFormPageState();
}

class _LayananFormPageState extends ConsumerState<LayananFormPage> {
  final _form = GlobalKey<FormState>();
  final _nama = TextEditingController();
  final _kategori = TextEditingController();
  final _harga = TextEditingController();
  final _minimal = TextEditingController(text: '0');
  final _bobot = TextEditingController();
  late TipeLayanan _tipe;
  int _pembulatan = 100;
  String? _satuanId;
  bool _desimal = false;
  bool _pakaiMesin = true;
  bool _nonaktif = false;
  final _biaya = <String, IsianBiaya>{};
  final _pasca = <String, TextEditingController>{};
  bool _siap = false;

  @override
  void dispose() {
    for (final c in [_nama, _kategori, _harga, _minimal, _bobot]) {
      c.dispose();
    }
    for (final b in _biaya.values) {
      b.nilai.dispose();
    }
    for (final c in _pasca.values) {
      c.dispose();
    }
    super.dispose();
  }

  void _isiAwal(List<LayananDetail> semua, List<KelasKecepatanRow> kelas) {
    if (_siap) return;
    final d = widget.id == null
        ? null
        : semua.where((x) => x.layanan.id == widget.id).firstOrNull;
    _tipe = d == null
        ? (widget.tipeBaru ?? TipeLayanan.kiloan)
        : TipeLayanan.dariKode(d.layanan.tipe);
    if (d != null) {
      final l = d.layanan;
      _nama.text = l.nama;
      _kategori.text = l.kategori;
      _harga.text = formatRupiah(l.hargaRp).replaceFirst('Rp ', '');
      _minimal.text = formatJumlahMilli(l.beratMinimalG);
      _pembulatan = l.pembulatanG;
      _satuanId = l.satuanHitungId;
      _desimal = l.izinkanDesimal;
      _pakaiMesin = l.pakaiMesin;
      _bobot.text = l.bobotSetaraG == null
          ? ''
          : formatJumlahMilli(l.bobotSetaraG!);
      _nonaktif = l.nonaktif;
    } else {
      _pakaiMesin = true;
      _minimal.text = _tipe == TipeLayanan.kiloan ? '3' : '0';
      _satuanId = _tipe == TipeLayanan.satuan ? 'satuan-pcs' : null;
    }
    for (final k in kelas) {
      _biaya[k.id] = IsianBiaya(
        d?.biayaUntuk(k) ?? MasterRepository.biayaBawaan(k),
      );
      final menit = d?.pascaCuciMenit[k.id] ?? 0;
      _pasca[k.id] = TextEditingController(
        text: formatJumlahMilli(menit * 1000 ~/ 60),
      );
    }
    _siap = true;
  }

  Future<void> _simpan(List<KelasKecepatanRow> kelas) async {
    if (!_form.currentState!.validate()) return;
    final kiloan = _tipe == TipeLayanan.kiloan;
    final data = DataLayanan(
      id: widget.id,
      nama: _nama.text,
      kategori: _kategori.text,
      tipe: _tipe,
      hargaRp: parseRupiah(_harga.text) ?? 0,
      beratMinimalG: kiloan ? (parseDesimalMilli(_minimal.text) ?? 0) : 0,
      pembulatanG: _pembulatan,
      satuanHitungId: _satuanId,
      izinkanDesimal: _desimal,
      pakaiMesin: _pakaiMesin,
      bobotSetaraG: parseDesimalMilli(_bobot.text),
      pascaCuciMenit: {
        for (final k in kelas)
          k.id: (parseDesimalMilli(_pasca[k.id]!.text) ?? 0) * 60 ~/ 1000,
      },
      biaya: {for (final k in kelas) k.id: _biaya[k.id]!.baca()!},
    );
    final repo = ref.read(masterRepositoryProvider);
    final ok = await jalankanAksi(context, () async {
      final id = await repo.simpanLayanan(data);
      await repo.aturLayananAktif(id, aktif: !_nonaktif);
    }, pesanBerhasil: 'Layanan tersimpan. Berlaku untuk order baru.');
    if (ok && mounted) context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final semua = ref.watch(layananDetailProvider).value;
    final kelas = ref.watch(kelasProvider).value;
    final satuan = ref.watch(satuanProvider).value;
    if (semua == null || kelas == null || satuan == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    _isiAwal(semua, kelas);
    final kiloan = _tipe == TipeLayanan.kiloan;
    final per = kiloan
        ? 'kg'
        : (satuan.where((s) => s.id == _satuanId).firstOrNull?.nama ??
              'satuan');
    final harga = parseRupiah(_harga.text);
    final kelasAktif = kelas.where((k) => !k.nonaktif).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.id == null
              ? 'Layanan ${kiloan ? 'kiloan' : 'satuan'} baru'
              : 'Ubah layanan',
        ),
      ),
      body: SafeArea(
        child: Form(
          key: _form,
          child: Column(
            children: [
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    TextFormField(
                      key: const ValueKey('layanan.nama'),
                      controller: _nama,
                      decoration: InputDecoration(
                        labelText: kiloan ? 'Nama layanan' : 'Nama item',
                      ),
                      validator: (v) =>
                          (v ?? '').trim().isEmpty ? 'Wajib diisi' : null,
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      key: const ValueKey('layanan.kategori'),
                      controller: _kategori,
                      decoration: const InputDecoration(
                        labelText: 'Kategori (opsional)',
                        helperText: 'Mis. Cuci Setrika, Cuci Satuan, Dry Clean',
                      ),
                    ),
                    if (!kiloan) ...[
                      const SizedBox(height: 12),
                      DropdownButtonFormField<String>(
                        key: const ValueKey('layanan.satuan'),
                        initialValue: _satuanId,
                        decoration: const InputDecoration(
                          labelText: 'Satuan hitung',
                        ),
                        items: [
                          for (final s in satuan.where(
                            (s) => !s.nonaktif || s.id == _satuanId,
                          ))
                            DropdownMenuItem(value: s.id, child: Text(s.nama)),
                        ],
                        onChanged: (v) => setState(() => _satuanId = v),
                        validator: (v) => v == null ? 'Pilih satuan' : null,
                      ),
                    ],
                    const SizedBox(height: 12),
                    TextFormField(
                      key: const ValueKey('layanan.harga'),
                      controller: _harga,
                      keyboardType: TextInputType.number,
                      onChanged: (_) => setState(() {}),
                      decoration: InputDecoration(
                        labelText: 'Harga normal',
                        prefixText: 'Rp ',
                        suffixText: '/$per',
                      ),
                      validator: (v) {
                        final h = parseRupiah(v ?? '');
                        if (h == null || h <= 0) {
                          return 'Harga harus lebih dari Rp 0';
                        }
                        return null;
                      },
                    ),
                    if (kiloan) ...[
                      const SizedBox(height: 12),
                      KolomAngka(
                        key: const ValueKey('layanan.berat_minimal'),
                        controller: _minimal,
                        label: 'Berat minimal',
                        akhiran: 'kg',
                        desimal: true,
                        bantuan:
                            'Cucian lebih ringan tetap ditagih seberat ini',
                        validator: (v) => parseDesimalMilli(v ?? '') == null
                            ? 'Isi 0 atau lebih'
                            : null,
                      ),
                      const SizedBox(height: 12),
                      DropdownButtonFormField<int>(
                        key: const ValueKey('layanan.pembulatan'),
                        initialValue: _pembulatan,
                        decoration: const InputDecoration(
                          labelText: 'Pembulatan berat ke atas',
                        ),
                        items: const [
                          DropdownMenuItem(value: 100, child: Text('0,1 kg')),
                          DropdownMenuItem(value: 500, child: Text('0,5 kg')),
                          DropdownMenuItem(value: 1000, child: Text('1 kg')),
                        ],
                        onChanged: (v) => setState(() => _pembulatan = v!),
                      ),
                    ] else
                      SwitchListTile(
                        key: const ValueKey('layanan.desimal'),
                        contentPadding: EdgeInsets.zero,
                        title: const Text('Jumlah boleh desimal'),
                        subtitle: const Text('Mis. karpet 3,5 m²'),
                        value: _desimal,
                        onChanged: (v) => setState(() => _desimal = v),
                      ),
                    SwitchListTile(
                      key: const ValueKey('layanan.pakai_mesin'),
                      contentPadding: EdgeInsets.zero,
                      title: const Text('Pakai mesin cuci'),
                      subtitle: Text(
                        _pakaiMesin
                            ? 'Masuk antrian mesin'
                            : 'Tidak masuk antrian mesin',
                      ),
                      value: _pakaiMesin,
                      onChanged: (v) => setState(() => _pakaiMesin = v),
                    ),
                    if (!kiloan && _pakaiMesin)
                      KolomAngka(
                        key: const ValueKey('layanan.bobot_setara'),
                        controller: _bobot,
                        label: 'Bobot setara di mesin',
                        akhiran: 'kg per $per',
                        desimal: true,
                        bantuan:
                            'Dipakai menghitung kapasitas mesin (BR-SVC-07)',
                        validator: (v) {
                          final g = parseDesimalMilli(v ?? '');
                          if (g == null || g <= 0) return 'Isi lebih dari 0';
                          return null;
                        },
                      ),
                    for (final k in kelasAktif) ...[
                      JudulBagian('Kelas ${k.nama}'),
                      EditorBiaya(
                        key: ValueKey('layanan.biaya_${k.id}'),
                        kunci: 'layanan.biaya_${k.id}',
                        isian: _biaya[k.id]!,
                        per: per,
                        hargaNormal: harga,
                      ),
                      const SizedBox(height: 8),
                      KolomAngka(
                        key: ValueKey('layanan.pasca_${k.id}'),
                        controller: _pasca[k.id]!,
                        label: 'Pasca-cuci (jemur, setrika, kemas)',
                        akhiran: 'jam',
                        desimal: true,
                        validator: (v) {
                          final m = parseDesimalMilli(v ?? '');
                          if (m == null || m > 168000) {
                            return '0 sampai 168 jam';
                          }
                          return null;
                        },
                      ),
                    ],
                    const SizedBox(height: 8),
                    const Text(
                      'Perubahan hanya berlaku untuk order baru. Order lama '
                      'tetap memakai harga saat dibuat.',
                    ),
                    if (widget.id != null)
                      SwitchListTile(
                        key: const ValueKey('layanan.aktif'),
                        contentPadding: EdgeInsets.zero,
                        title: const Text('Aktif'),
                        subtitle: const Text(
                          'Layanan nonaktif tidak muncul di Order Baru',
                        ),
                        value: !_nonaktif,
                        onChanged: (v) => setState(() => _nonaktif = !v),
                      ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                child: FilledButton(
                  key: const ValueKey('layanan.simpan'),
                  onPressed: () => _simpan(kelas),
                  child: const Text('Simpan'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ================================================================ US-303

/// SCR-22 kelas kecepatan: urutan prioritas diatur dengan seret.
class KelasListPage extends ConsumerWidget {
  const KelasListPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final kelas = ref.watch(kelasProvider).value;
    return Scaffold(
      appBar: AppBar(title: const Text('Kelas kecepatan')),
      floatingActionButton: FloatingActionButton.extended(
        key: const ValueKey('kelas.tambah'),
        onPressed: () => context.go('/lainnya/master/kelas/baru'),
        icon: const Icon(Icons.add),
        label: const Text('Kelas'),
      ),
      body: kelas == null
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                const Padding(
                  padding: EdgeInsets.fromLTRB(16, 12, 16, 4),
                  child: Text(
                    'Urutan atas = prioritas tertinggi. Tahan ≡ lalu seret '
                    'untuk mengubah urutan. Perubahan hanya berlaku untuk '
                    'order baru.',
                  ),
                ),
                Expanded(
                  child: ReorderableListView(
                    buildDefaultDragHandles: false,
                    padding: const EdgeInsets.only(bottom: 88),
                    onReorderItem: (dari, ke) {
                      final urut = [for (final k in kelas) k.id];
                      final id = urut.removeAt(dari);
                      urut.insert(ke, id);
                      jalankanAksi(
                        context,
                        () => ref
                            .read(masterRepositoryProvider)
                            .urutkanKelas(urut),
                      );
                    },
                    children: [
                      for (final (i, k) in kelas.indexed)
                        ListTile(
                          key: ValueKey('kelas.item_${k.id}'),
                          leading: CircleAvatar(
                            backgroundColor: warnaDariHex(k.warna),
                            foregroundColor: Colors.white,
                            child: Text('${k.prioritas}'),
                          ),
                          title: Text(
                            k.nonaktif ? '${k.nama} (nonaktif)' : k.nama,
                          ),
                          subtitle: Text(ringkasanKelas(k)),
                          onTap: () =>
                              context.go('/lainnya/master/kelas/${k.id}'),
                          trailing: ReorderableDragStartListener(
                            index: i,
                            child: const Padding(
                              padding: EdgeInsets.all(12),
                              child: Icon(Icons.drag_handle),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}

String ringkasanBiaya(BiayaKelas b, {String per = 'kg/satuan'}) =>
    switch (b.jenis) {
      _ when b.nilai == 0 => 'tanpa biaya tambahan',
      JenisBiaya.persen => '+${formatJumlahMilli(b.nilai * 10)}%',
      JenisBiaya.nominal => '+${formatRupiah(b.nilai)}/$per',
    };

String ringkasanKelas(KelasKecepatanRow k) =>
    '${ringkasanBiaya(MasterRepository.biayaBawaan(k))} · janji '
    '${k.janjiMinimumJam} jam${k.bolehMenyalip ? ' · boleh menyalip' : ''}';

Color? warnaDariHex(String? hex) {
  if (hex == null || !RegExp(r'^#[0-9A-Fa-f]{6}$').hasMatch(hex)) return null;
  return Color(int.parse('FF${hex.substring(1)}', radix: 16));
}

const _pilihanWarna = [
  '#C62828',
  '#EF6C00',
  '#1565C0',
  '#2E7D32',
  '#6A1B9A',
  '#00838F',
  '#5D4037',
];

/// Form kelas (US-303 KP1). Biaya di sini adalah **nilai bawaan** untuk
/// layanan yang belum diatur sendiri (P-16).
class KelasFormPage extends ConsumerStatefulWidget {
  const KelasFormPage({super.key, this.id});
  final String? id;

  @override
  ConsumerState<KelasFormPage> createState() => _KelasFormPageState();
}

class _KelasFormPageState extends ConsumerState<KelasFormPage> {
  final _form = GlobalKey<FormState>();
  final _nama = TextEditingController();
  final _janji = TextEditingController(text: '24');
  IsianBiaya _biaya = IsianBiaya(BiayaKelas.nol);
  bool _menyalip = false;
  bool _nonaktif = false;
  String _warna = _pilihanWarna[3];
  bool _siap = false;

  @override
  void dispose() {
    _nama.dispose();
    _janji.dispose();
    _biaya.nilai.dispose();
    super.dispose();
  }

  void _isiAwal(List<KelasKecepatanRow> kelas) {
    if (_siap) return;
    final k = kelas.where((x) => x.id == widget.id).firstOrNull;
    if (k != null) {
      _nama.text = k.nama;
      _janji.text = '${k.janjiMinimumJam}';
      _biaya = IsianBiaya(MasterRepository.biayaBawaan(k));
      _menyalip = k.bolehMenyalip;
      _nonaktif = k.nonaktif;
      _warna = k.warna ?? _warna;
    }
    _siap = true;
  }

  Future<void> _simpan() async {
    if (!_form.currentState!.validate()) return;
    final repo = ref.read(masterRepositoryProvider);
    final ok = await jalankanAksi(context, () async {
      final id = await repo.simpanKelas(
        id: widget.id,
        nama: _nama.text,
        biaya: _biaya.baca()!,
        janjiJam: int.tryParse(_janji.text) ?? 0,
        bolehMenyalip: _menyalip,
        warna: _warna,
      );
      if (widget.id != null) await repo.aturKelasAktif(id, aktif: !_nonaktif);
    }, pesanBerhasil: 'Kelas tersimpan. Berlaku untuk order baru.');
    if (ok && mounted) context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final kelas = ref.watch(kelasProvider).value;
    if (kelas == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    _isiAwal(kelas);
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.id == null ? 'Kelas baru' : 'Ubah kelas'),
      ),
      body: SafeArea(
        child: Form(
          key: _form,
          child: Column(
            children: [
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    TextFormField(
                      key: const ValueKey('kelas.nama'),
                      controller: _nama,
                      decoration: const InputDecoration(
                        labelText: 'Nama kelas',
                      ),
                      validator: (v) =>
                          (v ?? '').trim().isEmpty ? 'Wajib diisi' : null,
                    ),
                    const SizedBox(height: 12),
                    KolomAngka(
                      key: const ValueKey('kelas.janji'),
                      controller: _janji,
                      label: 'Janji minimum',
                      akhiran: 'jam',
                      bantuan:
                          'Estimasi di nota tidak lebih cepat dari ini. Hari '
                          'libur tidak dihitung.',
                      validator: (v) {
                        final j = int.tryParse(v ?? '');
                        if (j == null ||
                            j < 1 ||
                            j > MasterRepository.janjiMaksJam) {
                          return '1 sampai ${MasterRepository.janjiMaksJam} jam';
                        }
                        return null;
                      },
                    ),
                    const JudulBagian('Biaya tambahan bawaan'),
                    const Text(
                      'Dipakai layanan yang belum diatur sendiri. Biaya per '
                      'layanan diatur di Master › Layanan.',
                    ),
                    const SizedBox(height: 8),
                    EditorBiaya(
                      kunci: 'kelas.biaya',
                      isian: _biaya,
                      per: 'kg/satuan',
                    ),
                    SwitchListTile(
                      key: const ValueKey('kelas.menyalip'),
                      contentPadding: EdgeInsets.zero,
                      title: const Text('Boleh menyalip antrian'),
                      subtitle: const Text(
                        'Order kelas ini dicuci lebih dulu dari kelas di '
                        'bawahnya',
                      ),
                      value: _menyalip,
                      onChanged: (v) => setState(() => _menyalip = v),
                    ),
                    const JudulBagian('Warna kartu antrian'),
                    Wrap(
                      spacing: 8,
                      children: [
                        for (final w in _pilihanWarna)
                          ChoiceChip(
                            key: ValueKey('kelas.warna_$w'),
                            label: const SizedBox(width: 16, height: 16),
                            avatar: CircleAvatar(
                              backgroundColor: warnaDariHex(w),
                            ),
                            selected: _warna == w,
                            onSelected: (_) => setState(() => _warna = w),
                          ),
                      ],
                    ),
                    if (widget.id != null)
                      SwitchListTile(
                        key: const ValueKey('kelas.aktif'),
                        contentPadding: EdgeInsets.zero,
                        title: const Text('Aktif'),
                        subtitle: const Text('Minimal 1 kelas harus aktif'),
                        value: !_nonaktif,
                        onChanged: (v) => setState(() => _nonaktif = !v),
                      ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                child: FilledButton(
                  key: const ValueKey('kelas.simpan'),
                  onPressed: _simpan,
                  child: const Text('Simpan'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ================================================= satuan & kategori & mesin

/// Daftar master sederhana dengan nama + aktif/nonaktif
/// (satuan hitung US-302 KP3, kategori pengeluaran US-305).
class _DaftarNamaPage<R> extends ConsumerWidget {
  const _DaftarNamaPage({
    required this.judul,
    required this.kunci,
    required this.label,
    required this.data,
    required this.id,
    required this.nama,
    required this.nonaktif,
    required this.simpan,
    required this.aturAktif,
  });

  final String judul;
  final String kunci;
  final String label;
  final ProviderListenable<AsyncValue<List<R>>> data;
  final String Function(R) id;
  final String Function(R) nama;
  final bool Function(R) nonaktif;
  final Future<void> Function(WidgetRef, String? id, String nama) simpan;
  final Future<void> Function(WidgetRef, String id, bool aktif) aturAktif;

  Future<void> _dialog(BuildContext context, WidgetRef ref, [R? baris]) {
    final c = TextEditingController(text: baris == null ? '' : nama(baris));
    return showDialog<void>(
      context: context,
      builder: (d) => AlertDialog(
        title: Text(baris == null ? 'Tambah $label' : 'Ubah $label'),
        content: TextField(
          key: ValueKey('$kunci.nama'),
          controller: c,
          autofocus: true,
          decoration: InputDecoration(labelText: 'Nama $label'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(d),
            child: const Text('Batal'),
          ),
          FilledButton(
            style: gayaTombolRingkas,
            key: ValueKey('$kunci.simpan'),
            onPressed: () async {
              final ok = await jalankanAksi(
                d,
                () => simpan(ref, baris == null ? null : id(baris), c.text),
              );
              if (ok && d.mounted) Navigator.pop(d);
            },
            child: const Text('Simpan'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final daftar = ref.watch(data).value;
    return Scaffold(
      appBar: AppBar(title: Text(judul)),
      floatingActionButton: FloatingActionButton.extended(
        key: ValueKey('$kunci.tambah'),
        onPressed: () => _dialog(context, ref),
        icon: const Icon(Icons.add),
        label: Text(label),
      ),
      body: daftar == null
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.only(bottom: 88),
              children: [
                for (final r in daftar)
                  SwitchListTile(
                    key: ValueKey('$kunci.item_${id(r)}'),
                    title: Text(nama(r)),
                    subtitle: Text(nonaktif(r) ? 'Nonaktif' : 'Aktif'),
                    value: !nonaktif(r),
                    onChanged: (v) =>
                        jalankanAksi(context, () => aturAktif(ref, id(r), v)),
                    secondary: IconButton(
                      tooltip: 'Ubah nama',
                      icon: const Icon(Icons.edit_outlined),
                      onPressed: () => _dialog(context, ref, r),
                    ),
                  ),
              ],
            ),
    );
  }
}

class SatuanPage extends StatelessWidget {
  const SatuanPage({super.key});

  @override
  Widget build(BuildContext context) => _DaftarNamaPage<SatuanHitungRow>(
    judul: 'Satuan hitung',
    kunci: 'satuan',
    label: 'satuan',
    data: satuanProvider,
    id: (r) => r.id,
    nama: (r) => r.nama,
    nonaktif: (r) => r.nonaktif,
    simpan: (ref, id, nama) =>
        ref.read(masterRepositoryProvider).simpanSatuan(id: id, nama: nama),
    aturAktif: (ref, id, aktif) =>
        ref.read(masterRepositoryProvider).aturSatuanAktif(id, aktif: aktif),
  );
}

class KategoriPengeluaranPage extends StatelessWidget {
  const KategoriPengeluaranPage({super.key});

  @override
  Widget build(BuildContext context) => _DaftarNamaPage<KategoriPengeluaranRow>(
    judul: 'Kategori pengeluaran',
    kunci: 'kategori',
    label: 'kategori',
    data: kategoriPengeluaranProvider,
    id: (r) => r.id,
    nama: (r) => r.nama,
    nonaktif: (r) => r.nonaktif,
    simpan: (ref, id, nama) => ref
        .read(masterRepositoryProvider)
        .simpanKategoriPengeluaran(id: id, nama: nama),
    aturAktif: (ref, id, aktif) =>
        ref.read(masterRepositoryProvider).aturKategoriAktif(id, aktif: aktif),
  );
}

/// Daftar mesin sederhana (status Rusak/Perawatan & master lengkap US-304
/// di Sprint 3).
class MesinListPage extends ConsumerWidget {
  const MesinListPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mesin = ref.watch(mesinProvider).value ?? const [];
    return Scaffold(
      appBar: AppBar(title: const Text('Mesin cuci')),
      floatingActionButton: FloatingActionButton.extended(
        key: const ValueKey('mesin.tambah'),
        onPressed: () => dialogMesin(context, ref),
        icon: const Icon(Icons.add),
        label: const Text('Mesin'),
      ),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 88),
        children: [
          for (final m in mesin)
            ListTile(
              key: ValueKey('mesin.item_${m.id}'),
              leading: const Icon(Icons.local_laundry_service_outlined),
              title: Text(m.nama),
              subtitle: Text(
                '${formatBerat(m.kapasitasG)} · ${m.durasiSiklusMenit} '
                'menit/siklus · ${StatusMesin.label(m.status)}',
              ),
              trailing: const Icon(Icons.edit_outlined),
              onTap: () => dialogMesin(context, ref, mesin: m),
            ),
        ],
      ),
    );
  }
}
