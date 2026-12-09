import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../platform/printer_bluetooth.dart';
import '../umum/widget_umum.dart';

/// Lainnya › Printer (US-1101, USERFLOW F13). ID: `printer.izin`,
/// `printer.pengaturan_bt`, `printer.muat_ulang`, `printer.item_<alamat>`,
/// `printer.lebar`, `printer.tes`, `printer.simpan`, `printer.lupakan`,
/// `printer.cetak_otomatis`.
class PrinterPage extends ConsumerStatefulWidget {
  const PrinterPage({super.key});

  @override
  ConsumerState<PrinterPage> createState() => _PrinterPageState();
}

class _PrinterPageState extends ConsumerState<PrinterPage> {
  bool? _izin;
  bool? _aktif;
  List<PerangkatPrinter>? _daftar;
  PerangkatPrinter? _pilih;
  int _lebarMm = 58;
  var _sibuk = false;

  @override
  void initState() {
    super.initState();
    final p = ref.read(printerProvider).value;
    if (p != null) {
      _pilih = PerangkatPrinter(nama: p.nama, alamat: p.alamatMac);
      _lebarMm = p.lebarMm;
    }
    _muat();
  }

  LayananPrinter get _printer => ref.read(layananPrinterProvider);

  Future<void> _muat() async {
    final izin = await _printer.izinDiberikan();
    final aktif = izin && await _printer.aktif();
    final daftar = izin ? await _printer.daftar() : const <PerangkatPrinter>[];
    if (!mounted) return;
    setState(() {
      _izin = izin;
      _aktif = aktif;
      _daftar = daftar;
    });
  }

  Future<void> _mintaIzin() async {
    await _printer.mintaIzin();
    await _muat();
  }

  Future<void> _tes() async {
    final p = _pilih;
    if (p == null) return;
    setState(() => _sibuk = true);
    try {
      await ref.read(notaRepositoryProvider).tesCetak(p.alamat, _lebarMm);
      if (mounted) {
        tampilkanPesan(
          context,
          'Tes cetak terkirim. Bila tulisan rapi, tekan Simpan.',
        );
      }
    } on GalatPrinter catch (e) {
      if (mounted) {
        await showDialog<void>(
          context: context,
          builder: (d) => AlertDialog(
            title: const Text('Tes cetak gagal'),
            content: Text(
              '${e.pesan}\n\nPeriksa: printer menyala & baterai cukup, '
              'kertas terpasang (sisi mengkilap menghadap kepala cetak), '
              'jarak dekat dengan HP, dan printer tidak sedang tersambung ke '
              'HP lain.',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(d),
                child: const Text('OK'),
              ),
            ],
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _sibuk = false);
    }
  }

  Future<void> _simpan() async {
    final p = _pilih;
    if (p == null) return;
    final ok = await jalankanAksi(
      context,
      () => ref
          .read(notaRepositoryProvider)
          .simpanPrinter(nama: p.nama, alamat: p.alamat, lebarMm: _lebarMm),
      pesanBerhasil: 'Printer ${p.nama} disimpan',
    );
    if (ok && mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final tersimpan = ref.watch(printerProvider).value;
    final pengaturan = ref.watch(pengaturanProvider).value;
    final t = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Printer'),
        actions: [
          IconButton(
            key: const ValueKey('printer.muat_ulang'),
            tooltip: 'Muat ulang',
            icon: const Icon(Icons.refresh),
            onPressed: _muat,
          ),
        ],
      ),
      body: _izin == null
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                if (tersimpan != null)
                  Card(
                    child: ListTile(
                      leading: const Icon(Icons.print),
                      title: Text('Tersimpan: ${tersimpan.nama}'),
                      subtitle: Text(
                        'Kertas ${tersimpan.lebarMm} mm · tersambung otomatis '
                        'saat mencetak',
                      ),
                      trailing: TextButton(
                        key: const ValueKey('printer.lupakan'),
                        onPressed: () async {
                          await ref
                              .read(notaRepositoryProvider)
                              .lupakanPrinter();
                          if (mounted) setState(() => _pilih = null);
                        },
                        child: const Text('Lupakan'),
                      ),
                    ),
                  ),
                if (_izin == false) ...[
                  const KotakPeringatan(
                    'Izinkan aplikasi memakai Bluetooth untuk mencetak nota.',
                  ),
                  FilledButton(
                    key: const ValueKey('printer.izin'),
                    onPressed: _mintaIzin,
                    child: const Text('Izinkan Bluetooth'),
                  ),
                ] else if (_aktif == false) ...[
                  const KotakPeringatan('Bluetooth HP mati. Nyalakan dulu.'),
                  OutlinedButton(
                    key: const ValueKey('printer.pengaturan_bt'),
                    onPressed: () async {
                      await _printer.bukaPengaturanBluetooth();
                    },
                    child: const Text('Buka pengaturan Bluetooth'),
                  ),
                ] else ...[
                  const JudulBagian('Pilih printer'),
                  if (_daftar!.isEmpty)
                    const Text('Belum ada printer yang dipasangkan.'),
                  RadioGroup<String>(
                    groupValue: _pilih?.alamat,
                    onChanged: (a) => setState(
                      () => _pilih = _daftar!.firstWhere((x) => x.alamat == a),
                    ),
                    child: Column(
                      children: [
                        for (final p in _daftar!)
                          RadioListTile<String>(
                            key: ValueKey('printer.item_${p.alamat}'),
                            contentPadding: EdgeInsets.zero,
                            value: p.alamat,
                            title: Text(p.nama),
                            subtitle: Text(p.alamat),
                          ),
                      ],
                    ),
                  ),
                  Text(
                    'Printer tidak ada di daftar? Nyalakan printer, lalu '
                    'pasangkan (pair) di Pengaturan Bluetooth HP — PIN '
                    'biasanya 0000 atau 1234 — kemudian kembali dan tekan '
                    'muat ulang.',
                    style: t.textTheme.bodySmall,
                  ),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: TextButton(
                      key: const ValueKey('printer.pengaturan_bt'),
                      onPressed: () async {
                        await _printer.bukaPengaturanBluetooth();
                      },
                      child: const Text('Buka pengaturan Bluetooth'),
                    ),
                  ),
                  const JudulBagian('Lebar kertas'),
                  SegmentedButton<int>(
                    key: const ValueKey('printer.lebar'),
                    segments: const [
                      ButtonSegment(value: 58, label: Text('58 mm')),
                      ButtonSegment(value: 80, label: Text('80 mm')),
                    ],
                    selected: {_lebarMm},
                    onSelectionChanged: (s) =>
                        setState(() => _lebarMm = s.first),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          key: const ValueKey('printer.tes'),
                          onPressed: _pilih == null || _sibuk ? null : _tes,
                          child: const Text('Tes Cetak'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: FilledButton(
                          key: const ValueKey('printer.simpan'),
                          onPressed: _pilih == null ? null : _simpan,
                          child: const Text('Simpan'),
                        ),
                      ),
                    ],
                  ),
                ],
                const JudulBagian('Pengaturan cetak'),
                SwitchListTile(
                  key: const ValueKey('printer.cetak_otomatis'),
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Cetak nota pengambilan otomatis'),
                  subtitle: const Text('Saat cucian ditandai diambil'),
                  value: pengaturan?.cetakOtomatisPengambilan ?? true,
                  onChanged: (v) =>
                      ref.read(notaRepositoryProvider).simpanCetakOtomatis(v),
                ),
              ],
            ),
    );
  }
}
