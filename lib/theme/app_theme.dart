import 'package:flutter/material.dart';

/// App-wide design tokens and theme definitions.
/// Aesthetic direction: "Refined Luxury" — warm off-whites, deep charcoal,
/// gold accents, generous spacing, soft shadows, elegant serif-influenced feel.
class AppTheme {
  // ── Brand Colors ──────────────────────────────────────────────────────────
  static const Color _gold = Color(0xFFB8963E);
  static const Color _goldLight = Color(0xFFD4AF6A);
  static const Color _goldDark = Color(0xFF8A6E2F);

  // Light palette
  static const Color _lightBg = Color(0xFFF8F6F1);
  static const Color _lightSurface = Color(0xFFFFFFFF);
  static const Color _lightSurface2 = Color(0xFFF0EDE6);
  static const Color _lightText = Color(0xFF1C1A17);
  static const Color _lightTextSub = Color(0xFF6B6560);
  static const Color _lightBorder = Color(0xFFE2DDD6);

  // Dark palette
  static const Color _darkBg = Color(0xFF141210);
  static const Color _darkSurface = Color(0xFF1E1B18);
  static const Color _darkSurface2 = Color(0xFF2A2520);
  static const Color _darkText = Color(0xFFF0EDE6);
  static const Color _darkTextSub = Color(0xFF9E9890);
  static const Color _darkBorder = Color(0xFF3A342C);

  static ThemeData light() {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: _lightBg,
      colorScheme: const ColorScheme.light(
        primary: _gold,
        onPrimary: Colors.white,
        secondary: _goldLight,
        onSecondary: _lightText,
        surface: _lightSurface,
        onSurface: _lightText,
        surfaceContainerHighest: _lightSurface2,
        outline: _lightBorder,
        error: Color(0xFFB00020),
      ),
      textTheme: _textTheme(_lightText, _lightTextSub),
      inputDecorationTheme: _inputTheme(
        fillColor: _lightSurface,
        borderColor: _lightBorder,
        focusColor: _gold,
        textColor: _lightText,
        hintColor: _lightTextSub,
      ),
      elevatedButtonTheme: _elevatedButtonTheme(_gold, Colors.white),
      outlinedButtonTheme: _outlinedButtonTheme(_gold, _lightBorder),
      cardTheme: _cardTheme(_lightSurface, _lightBorder),
      appBarTheme: _appBarTheme(_lightBg, _lightText),
      dividerTheme: const DividerThemeData(color: _lightBorder, thickness: 1),
      iconTheme: const IconThemeData(color: _gold),
    );
  }

  static ThemeData dark() {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: _darkBg,
      colorScheme: const ColorScheme.dark(
        primary: _goldLight,
        onPrimary: _darkBg,
        secondary: _gold,
        onSecondary: _darkText,
        surface: _darkSurface,
        onSurface: _darkText,
        surfaceContainerHighest: _darkSurface2,
        outline: _darkBorder,
        error: Color(0xFFCF6679),
      ),
      textTheme: _textTheme(_darkText, _darkTextSub),
      inputDecorationTheme: _inputTheme(
        fillColor: _darkSurface,
        borderColor: _darkBorder,
        focusColor: _goldLight,
        textColor: _darkText,
        hintColor: _darkTextSub,
      ),
      elevatedButtonTheme: _elevatedButtonTheme(_goldLight, _darkBg),
      outlinedButtonTheme: _outlinedButtonTheme(_goldLight, _darkBorder),
      cardTheme: _cardTheme(_darkSurface, _darkBorder),
      appBarTheme: _appBarTheme(_darkBg, _darkText),
      dividerTheme: const DividerThemeData(color: _darkBorder, thickness: 1),
      iconTheme: const IconThemeData(color: _goldLight),
    );
  }

  // ── Component theme helpers ───────────────────────────────────────────────

  static TextTheme _textTheme(Color primary, Color secondary) {
    return TextTheme(
      displayLarge: TextStyle(
          fontFamily: 'Georgia',
          fontSize: 32,
          fontWeight: FontWeight.w700,
          color: primary,
          letterSpacing: -0.5),
      displayMedium: TextStyle(
          fontFamily: 'Georgia',
          fontSize: 26,
          fontWeight: FontWeight.w700,
          color: primary),
      headlineLarge: TextStyle(
          fontFamily: 'Georgia',
          fontSize: 22,
          fontWeight: FontWeight.w600,
          color: primary),
      headlineMedium: TextStyle(
          fontFamily: 'Georgia',
          fontSize: 19,
          fontWeight: FontWeight.w600,
          color: primary),
      titleLarge: TextStyle(
          fontSize: 17,
          fontWeight: FontWeight.w600,
          color: primary,
          letterSpacing: 0.2),
      titleMedium: TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w500,
          color: primary),
      bodyLarge: TextStyle(fontSize: 16, color: primary, height: 1.5),
      bodyMedium: TextStyle(fontSize: 14, color: secondary, height: 1.5),
      labelLarge: TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w600,
          color: primary,
          letterSpacing: 0.8),
      labelSmall: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w500,
          color: secondary,
          letterSpacing: 1.2),
    );
  }

  static InputDecorationTheme _inputTheme({
    required Color fillColor,
    required Color borderColor,
    required Color focusColor,
    required Color textColor,
    required Color hintColor,
  }) {
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: BorderSide(color: borderColor, width: 1.5),
    );
    final focusBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: BorderSide(color: focusColor, width: 2),
    );
    return InputDecorationTheme(
      filled: true,
      fillColor: fillColor,
      border: border,
      enabledBorder: border,
      focusedBorder: focusBorder,
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Color(0xFFB00020), width: 1.5),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Color(0xFFB00020), width: 2),
      ),
      contentPadding:
          const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      hintStyle: TextStyle(color: hintColor, fontSize: 14),
      labelStyle: TextStyle(color: hintColor, fontSize: 14),
      floatingLabelStyle: TextStyle(
          color: focusColor, fontSize: 13, fontWeight: FontWeight.w500),
      prefixIconColor: hintColor,
      suffixIconColor: hintColor,
    );
  }

  static ElevatedButtonThemeData _elevatedButtonTheme(
      Color bg, Color fg) {
    return ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: bg,
        foregroundColor: fg,
        minimumSize: const Size.fromHeight(54),
        elevation: 0,
        shadowColor: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        textStyle: const TextStyle(
            fontSize: 15, fontWeight: FontWeight.w600, letterSpacing: 0.5),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      ),
    );
  }

  static OutlinedButtonThemeData _outlinedButtonTheme(
      Color fg, Color border) {
    return OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: fg,
        minimumSize: const Size.fromHeight(54),
        side: BorderSide(color: border, width: 1.5),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        textStyle: const TextStyle(
            fontSize: 15, fontWeight: FontWeight.w600, letterSpacing: 0.5),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      ),
    );
  }

  static CardThemeData _cardTheme(Color surface, Color border) {
    return CardThemeData(
      color: surface,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: border, width: 1),
      ),
      margin: EdgeInsets.zero,
    );
  }

  static AppBarTheme _appBarTheme(Color bg, Color fg) {
    return AppBarTheme(
      backgroundColor: bg,
      foregroundColor: fg,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
      titleTextStyle: TextStyle(
        fontFamily: 'Georgia',
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: fg,
      ),
    );
  }
}