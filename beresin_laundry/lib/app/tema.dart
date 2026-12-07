import 'package:material_ui/material_ui.dart';

/// Tema BeresIn (NFR-07): tombol ≥ 48 dp, teks ≥ 14 sp, kontras tinggi
/// agar terbaca di bawah sinar terang.
class TemaBeresin {
  const TemaBeresin._();

  static const warnaUtama = Color(0xFF0B6E79);
  static const warnaPeringatan = Color(0xFFF9A825);
  static const warnaBahaya = Color(0xFFC62828);

  static ThemeData terang() {
    final skema = ColorScheme.fromSeed(seedColor: warnaUtama);
    final dasar = ThemeData(colorScheme: skema, useMaterial3: true);
    return dasar.copyWith(
      visualDensity: VisualDensity.standard,
      materialTapTargetSize: MaterialTapTargetSize.padded,
      textTheme: dasar.textTheme.copyWith(
        bodyMedium: dasar.textTheme.bodyMedium?.copyWith(fontSize: 15),
        bodySmall: dasar.textTheme.bodySmall?.copyWith(fontSize: 14),
        labelLarge: dasar.textTheme.labelLarge?.copyWith(fontSize: 16),
      ),
      inputDecorationTheme: const InputDecorationTheme(
        border: OutlineInputBorder(),
        filled: true,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size.fromHeight(52),
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(minimumSize: const Size(48, 52)),
      ),
      listTileTheme: const ListTileThemeData(minVerticalPadding: 12),
      snackBarTheme: const SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}
