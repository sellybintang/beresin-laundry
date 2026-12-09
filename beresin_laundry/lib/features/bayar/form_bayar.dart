import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../core/format.dart';
import '../../data/db/app_database.dart';
import '../../domain/bayar/aturan_bayar.dart';
import '../umum/widget_umum.dart';

/// Isian satu pembayaran: metode, nominal, uang diterima & kembalian
/// (US-801 KP2–KP3, BR-PAY-02..03).
///
/// [nominalTetap] = nominal selalu sebesar [tagihanRp] (Lunas, pelunasan).
/// Selain itu owner mengetik nominal (DP, pembayaran tambahan).
class PanelBayar extends StatefulWidget {
  const PanelBayar({
    super.key,
    required this.kunci,
    required this.tagihanRp,
    required this.nominalTetap,
    required this.onBerubah,
    this.labelNominal = 'Nominal',
  });

  /// Awalan ID elemen, mis. `bayar` → `bayar.metode_tunai`.
  final String kunci;
  final int tagihanRp;
  final bool nominalTetap;
  final String labelNominal;

  /// Isian terbaru, atau `null` bila belum lengkap.
  final ValueChanged<InputBayar?> onBerubah;

  @override
  State<PanelBayar> createState() => _PanelBayarState();
}

class _PanelBayarState extends State<PanelBayar> {
  var _metode = MetodeBayar.tunai;
  final _nominal = TextEditingController();
  final _diterima = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _kabari());
  }

  @override
  void didUpdateWidget(PanelBayar old) {
    super.didUpdateWidget(old);
    if (old.tagihanRp != widget.tagihanRp ||
        old.nominalTetap != widget.nominalTetap) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _kabari());
    }
  }

  @override
  void dispose() {
    _nominal.dispose();
    _diterima.dispose();
    super.dispose();
  }

  int? get _nominalRp =>
      widget.nominalTetap ? widget.tagihanRp : parseRupiah(_nominal.text);

  InputBayar? get _input {
    final n = _nominalRp;
    if (n == null || n <= 0) return null;
    final d = _diterima.text.trim().isEmpty
        ? null
        : parseRupiah(_diterima.text);
    if (_diterima.text.trim().isNotEmpty && d == null) return null;
    return InputBayar(
      metode: _metode,
      nominalRp: n,
      diterimaRp: _metode == MetodeBayar.tunai ? d : null,
    );
  }

  void _kabari() {
    if (!mounted) return;
    setState(() {});
    widget.onBerubah(_input);
  }

  @override
  Widget build(BuildContext context) {
    final k = widget.kunci;
    final i = _input;
    final kurang =
        i != null &&
        i.metode == MetodeBayar.tunai &&
        i.diterimaRp != null &&
        i.diterimaRp! < i.nominalRp;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Wrap(
          spacing: 8,
          children: [
            for (final m in MetodeBayar.values)
              ChoiceChip(
                key: ValueKey('$k.metode_${m.kode}'),
                label: Text(m.label),
                selected: _metode == m,
                onSelected: (_) {
                  _metode = m;
                  _kabari();
                },
              ),
          ],
        ),
        const SizedBox(height: 8),
        if (!widget.nominalTetap)
          TextField(
            key: ValueKey('$k.nominal'),
            controller: _nominal,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              labelText: widget.labelNominal,
              prefixText: 'Rp ',
              helperText: 'Tagihan ${formatRupiah(widget.tagihanRp)}',
            ),
            onChanged: (_) => _kabari(),
          ),
        if (_metode == MetodeBayar.tunai) ...[
          const SizedBox(height: 8),
          TextField(
            key: ValueKey('$k.diterima'),
            controller: _diterima,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              labelText: 'Uang diterima (kosongkan bila pas)',
              prefixText: 'Rp ',
              errorText: kurang ? 'Kurang dari nominal' : null,
            ),
            onChanged: (_) => _kabari(),
          ),
          if (i != null && i.kembalianRp > 0)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(
                'Kembalian ${formatRupiah(i.kembalianRp)}',
                key: ValueKey('$k.kembalian'),
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
        ],
      ],
    );
  }
}

/// US-802 KP1: catat pembayaran tambahan / pelunasan dari detail order.
Future<void> dialogTambahBayar(
  BuildContext context,
  WidgetRef ref,
  PesananRow o,
  int sisaRp,
) async {
  InputBayar? input;
  final hasil = await showModalBottomSheet<InputBayar>(
    context: context,
    isScrollControlled: true,
    useRootNavigator: true,
    builder: (c) => StatefulBuilder(
      builder: (c, setS) => Padding(
        padding: EdgeInsets.fromLTRB(
          16,
          16,
          16,
          16 + MediaQuery.viewInsetsOf(c).bottom,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Tambah pembayaran · sisa ${formatRupiah(sisaRp)}',
              style: Theme.of(c).textTheme.titleMedium,
            ),
            const SizedBox(height: 12),
            PanelBayar(
              kunci: 'tambah_bayar',
              tagihanRp: sisaRp,
              nominalTetap: false,
              onBerubah: (v) => setS(() => input = v),
            ),
            const SizedBox(height: 16),
            FilledButton(
              key: const ValueKey('tambah_bayar.simpan'),
              onPressed:
                  input == null ||
                      AturanBayar.validasiTambahan(input!, sisaRp) != null
                  ? null
                  : () => Navigator.pop(c, input),
              child: Text(
                input == null
                    ? 'Simpan'
                    : input!.nominalRp >= sisaRp
                    ? 'Simpan (lunas)'
                    : 'Simpan',
              ),
            ),
            if (input != null &&
                AturanBayar.validasiTambahan(input!, sisaRp) != null)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  AturanBayar.validasiTambahan(input!, sisaRp)!,
                  style: TextStyle(color: Theme.of(c).colorScheme.error),
                ),
              ),
          ],
        ),
      ),
    ),
  );
  if (hasil == null || !context.mounted) return;
  await jalankanAksi(
    context,
    () => ref.read(pembayaranRepositoryProvider).catatTambahan(o.id, hasil),
    pesanBerhasil:
        'Pembayaran ${formatRupiah(hasil.nominalRp)} tercatat'
        '${hasil.kembalianRp > 0 ? ' · kembalian ${formatRupiah(hasil.kembalianRp)}' : ''}',
  );
}

/// Hasil dialog pengembalian dana saat membatalkan order (P-23).
class Pengembalian {
  const Pengembalian(this.alasan, this.nominalRp, this.metode);
  final String alasan;
  final int nominalRp;
  final MetodeBayar metode;
}

/// F08 + P-23: alasan batal, lalu uang yang dikembalikan (terisi sebesar yang
/// sudah dibayar, boleh diubah sampai Rp 0).
Future<Pengembalian?> dialogBatalDibayar(
  BuildContext context, {
  required String noNota,
  required int dibayarRp,
}) {
  final alasan = TextEditingController();
  final nominal = TextEditingController(
    text: formatRupiah(dibayarRp).replaceFirst('Rp ', ''),
  );
  var metode = MetodeBayar.tunai;
  final form = GlobalKey<FormState>();
  return showDialog<Pengembalian>(
    context: context,
    builder: (d) => StatefulBuilder(
      builder: (d, setD) => AlertDialog(
        title: Text('Batalkan order $noNota?'),
        content: SingleChildScrollView(
          child: Form(
            key: form,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextFormField(
                  key: const ValueKey('batal_order.alasan'),
                  controller: alasan,
                  autofocus: true,
                  maxLines: 2,
                  decoration: const InputDecoration(
                    labelText: 'Alasan pembatalan',
                  ),
                  validator: (v) => (v ?? '').trim().length < 3
                      ? 'Alasan wajib diisi (min. 3 huruf)'
                      : null,
                ),
                const SizedBox(height: 12),
                Text('Sudah dibayar ${formatRupiah(dibayarRp)}'),
                TextFormField(
                  key: const ValueKey('batal_order.kembali'),
                  controller: nominal,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Uang dikembalikan',
                    prefixText: 'Rp ',
                    helperText: 'Isi 0 bila tidak dikembalikan',
                  ),
                  validator: (v) {
                    final n =
                        parseRupiah(v ?? '') ?? (v!.trim().isEmpty ? 0 : null);
                    if (n == null) return 'Angka tidak valid';
                    return AturanBayar.validasiPengembalian(n, dibayarRp);
                  },
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  children: [
                    for (final m in MetodeBayar.values)
                      ChoiceChip(
                        key: ValueKey('batal_order.metode_${m.kode}'),
                        label: Text(m.label),
                        selected: metode == m,
                        onSelected: (_) => setD(() => metode = m),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(d),
            child: const Text('Kembali'),
          ),
          FilledButton(
            style: gayaTombolRingkas,
            key: const ValueKey('batal_order.konfirmasi'),
            onPressed: () {
              if (!form.currentState!.validate()) return;
              Navigator.pop(
                d,
                Pengembalian(
                  alasan.text.trim(),
                  parseRupiah(nominal.text) ?? 0,
                  metode,
                ),
              );
            },
            child: const Text('Batalkan order'),
          ),
        ],
      ),
    ),
  );
}
