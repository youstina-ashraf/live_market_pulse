import 'package:material_ui/material_ui.dart';

/// Centralized Material 3 Light and Dark theme definitions.
///
/// All UI widgets across features should read colors and typography via
/// `Theme.of(context)` instead of hardcoding values.
class AppTheme {
  AppTheme._();

  static const Color _seedColor = Color.fromARGB(255, 0, 33, 71);

  /// Default Light Material 3 theme.
  static ThemeData get lightTheme => _buildTheme(Brightness.light);

  /// Default Dark Material 3 theme.
  static ThemeData get darkTheme => _buildTheme(Brightness.dark);

  static ThemeData _buildTheme(Brightness brightness) {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: _seedColor,
      brightness: brightness,
    );

    return ThemeData(
      useMaterial3: true,
      extensions: [
        MarketColors(
          positive: brightness == Brightness.light
              ? const Color(0xFF15803D)
              : const Color(0xFF4ADE80),
          negative: brightness == Brightness.light
              ? const Color(0xFFB91C1C)
              : const Color(0xFFF87171),
          reconnecting: brightness == Brightness.light
              ? const Color(0xFFB45309)
              : const Color(0xFFFBBF24),
        ),
      ],
      colorScheme: colorScheme,
      scaffoldBackgroundColor: colorScheme.surface,
      appBarTheme: AppBarTheme(
        centerTitle: true,
        elevation: 0,
        scrolledUnderElevation: 1,
        backgroundColor: colorScheme.surface,
        foregroundColor: colorScheme.onSurface,
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: colorScheme.outlineVariant),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }
}

class MarketColors extends ThemeExtension<MarketColors> {
  const MarketColors({
    required this.positive,
    required this.negative,
    required this.reconnecting,
  });

  final Color positive;
  final Color negative;
  final Color reconnecting;

  @override
  MarketColors copyWith({
    Color? positive,
    Color? negative,
    Color? reconnecting,
  }) {
    return MarketColors(
      positive: positive ?? this.positive,
      negative: negative ?? this.negative,
      reconnecting: reconnecting ?? this.reconnecting,
    );
  }

  @override
  MarketColors lerp(MarketColors? other, double t) {
    if (other == null) return this;
    return MarketColors(
      positive: Color.lerp(positive, other.positive, t)!,
      negative: Color.lerp(negative, other.negative, t)!,
      reconnecting: Color.lerp(reconnecting, other.reconnecting, t)!,
    );
  }
}
