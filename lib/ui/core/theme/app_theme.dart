import 'package:material_ui/material_ui.dart';

/// Einzige Stelle für die Farben der App.
abstract final class AppTheme {
  /// Punkte für den Zustand einer Verbindung, in Hell und Dunkel erkennbar.
  static const online = Color(0xFF1D9E75);
  static const offline = Color(0xFFE24B4A);
  static const busy = Color(0xFFD07C00);

  /// Fläche und Schrift für „Alles in Ordnung“.
  static (Color, Color) success(Brightness brightness) => switch (brightness) {
    Brightness.light => (const Color(0xFFD8F0E8), const Color(0xFF04342C)),
    Brightness.dark => (const Color(0xFF173F35), const Color(0xFFBDEBDB)),
  };

  static final ThemeData light = _build(
    const ColorScheme.light(
      primary: Color(0xFF1557B0),
      primaryContainer: Color(0xFFDCEBFC),
      onPrimaryContainer: Color(0xFF06214A),
      secondary: Color(0xFF1557B0),
      onSecondary: Color(0xFFFFFFFF),
      secondaryContainer: Color(0xFFDCEBFC),
      onSecondaryContainer: Color(0xFF06214A),
      error: Color(0xFFA32D2D),
      errorContainer: Color(0xFFFCEBEB),
      onErrorContainer: Color(0xFF501313),
      onSurface: Color(0xFF1B1D21),
      onSurfaceVariant: Color(0xFF5E636B),
      surfaceContainerLow: Color(0xFFF7F8F9),
      surfaceContainer: Color(0xFFF1F3F5),
      surfaceContainerHigh: Color(0xFFE9ECEF),
      surfaceContainerHighest: Color(0xFFE1E4E8),
      outline: Color(0xFFB4BAC2),
      outlineVariant: Color(0xFFE1E4E8),
    ),
  );

  static final ThemeData dark = _build(
    const ColorScheme.dark(
      primary: Color(0xFF7CC0FA),
      onPrimary: Color(0xFF06214A),
      primaryContainer: Color(0xFF173A66),
      onPrimaryContainer: Color(0xFFCFE6FD),
      secondary: Color(0xFF7CC0FA),
      onSecondary: Color(0xFF06214A),
      secondaryContainer: Color(0xFF173A66),
      onSecondaryContainer: Color(0xFFCFE6FD),
      error: Color(0xFFF09595),
      onError: Color(0xFF501313),
      errorContainer: Color(0xFF4A2024),
      onErrorContainer: Color(0xFFFCEBEB),
      surface: Color(0xFF15181D),
      onSurface: Color(0xFFE8EBEF),
      onSurfaceVariant: Color(0xFF98A0AB),
      surfaceContainerLow: Color(0xFF1A1E24),
      surfaceContainer: Color(0xFF22272E),
      surfaceContainerHigh: Color(0xFF2A3038),
      surfaceContainerHighest: Color(0xFF323943),
      outline: Color(0xFF5A636F),
      outlineVariant: Color(0xFF2C323B),
    ),
  );

  static ThemeData _build(ColorScheme colors) => ThemeData(
    colorScheme: colors,
    scaffoldBackgroundColor: colors.surface,
    splashFactory: InkSparkle.splashFactory,
    appBarTheme: AppBarTheme(
      backgroundColor: colors.surface,
      scrolledUnderElevation: 0,
      centerTitle: false,
    ),
    cardTheme: CardThemeData(
      color: colors.surfaceContainer,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: colors.surface,
      elevation: 0,
      height: 64,
      indicatorColor: colors.primaryContainer,
    ),
    dividerTheme: DividerThemeData(
      color: colors.outlineVariant,
      thickness: 1,
      space: 1,
    ),
    // Schwebend, sonst verdeckt eine Meldung die Leiste unten.
    snackBarTheme: const SnackBarThemeData(behavior: SnackBarBehavior.floating),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: colors.surfaceContainer,
      isDense: true,
      // Unterstrich-Form ohne Strich: So steht die Beschriftung im Feld und
      // nicht auf dessen Kante.
      border: UnderlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
    ),
  );
}
