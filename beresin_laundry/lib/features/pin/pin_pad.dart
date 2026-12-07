import 'package:material_ui/material_ui.dart';

import '../../domain/pin/pin.dart';

/// Papan angka PIN 6 digit (SCR-02). Tombol besar untuk dipakai satu tangan.
///
/// ID elemen: `pin.titik_N`, `pin.tombol_0`..`pin.tombol_9`, `pin.hapus`.
class PinPad extends StatefulWidget {
  const PinPad({super.key, required this.onLengkap, this.aktif = true});

  /// Dipanggil saat 6 digit sudah dimasukkan. Isian dikosongkan sesudahnya.
  final Future<void> Function(String pin) onLengkap;
  final bool aktif;

  @override
  State<PinPad> createState() => _PinPadState();
}

class _PinPadState extends State<PinPad> {
  String _isi = '';
  bool _memproses = false;

  Future<void> _tekan(String digit) async {
    if (!widget.aktif || _memproses || _isi.length >= PinHasher.panjangPin) {
      return;
    }
    setState(() => _isi += digit);
    if (_isi.length == PinHasher.panjangPin) {
      setState(() => _memproses = true);
      final pin = _isi;
      try {
        await widget.onLengkap(pin);
      } finally {
        if (mounted) {
          setState(() {
            _isi = '';
            _memproses = false;
          });
        }
      }
    }
  }

  void _hapus() {
    if (_isi.isEmpty || _memproses) return;
    setState(() => _isi = _isi.substring(0, _isi.length - 1));
  }

  @override
  Widget build(BuildContext context) {
    final warna = Theme.of(context).colorScheme;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Semantics(
          label: '${_isi.length} dari 6 digit terisi',
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              for (var i = 0; i < PinHasher.panjangPin; i++)
                Container(
                  key: ValueKey('pin.titik_$i'),
                  margin: const EdgeInsets.symmetric(horizontal: 8),
                  width: 18,
                  height: 18,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: i < _isi.length ? warna.primary : Colors.transparent,
                    border: Border.all(color: warna.primary, width: 2),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        for (final baris in const [
          ['1', '2', '3'],
          ['4', '5', '6'],
          ['7', '8', '9'],
          ['', '0', '<'],
        ])
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [for (final k in baris) _tombol(k)],
          ),
      ],
    );
  }

  Widget _tombol(String k) {
    const ukuran = 76.0;
    if (k.isEmpty) {
      return const SizedBox(width: ukuran + 16, height: ukuran + 8);
    }
    final hapus = k == '<';
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: SizedBox(
        width: ukuran,
        height: ukuran,
        child: hapus
            ? IconButton(
                key: const ValueKey('pin.hapus'),
                tooltip: 'Hapus',
                onPressed: widget.aktif ? _hapus : null,
                icon: const Icon(Icons.backspace_outlined, size: 28),
              )
            : OutlinedButton(
                key: ValueKey('pin.tombol_$k'),
                style: OutlinedButton.styleFrom(
                  shape: const CircleBorder(),
                  padding: EdgeInsets.zero,
                ),
                onPressed: widget.aktif ? () => _tekan(k) : null,
                child: Text(k, style: const TextStyle(fontSize: 28)),
              ),
      ),
    );
  }
}
