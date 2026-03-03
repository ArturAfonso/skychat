import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// ─── Cores ────────────────────────────────────────────────────────────────────
class SkyColors {
  SkyColors._();

  static const background = Color(0xFF080B10);
  static const foreground = Color(0xFFD4D6DA);
  static const card = Color(0xFF111722);
  static const panel = Color(0xFF111722);
  static const secondary = Color(0xFF1F2533);
  static const muted = Color(0xFF1A1F2B);
  static const mutedForeground = Color(0xFF737A85);
  static const border = Color(0xFF232A3A);
  static const primary = Color(0xFFEC1313);
  static const primaryForeground = Color(0xFFFFFFFF);
  static const skynetRedGlow = Color(0xFFFF3333);
  static const terminalGreen = Color(0xFF33CC33);
  static const chrome = Color(0xFF969BA6);
  static const destructive = Color(0xFFEF4444);
  static const sectionCartd = Color(0xFF111318);

  // Variantes de opacidade para glow e grid
  static const glowSoft = Color(0x4DEC1313); // 30%
  static const glowStrong = Color(0x80EC1313); // 50%
  static const gridColor = Color(0x4D232A3A); // border 30%
}

// ─── Gradientes ───────────────────────────────────────────────────────────────
class SkyGradients {
  SkyGradients._();

  static const skynet = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFEC1313), Color(0xFFB30000)],
  );

  static const dark = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF0D1117), Color(0xFF050709)],
  );
}

// ─── Sombras / Glow ───────────────────────────────────────────────────────────
class SkyShadows {
  SkyShadows._();

  static const glowSoft = [
    BoxShadow(
      color: SkyColors.glowSoft,
      blurRadius: 12,
      spreadRadius: 2,
      offset: Offset(0, 0),
    ),
  ];

  static const glowStrong = [
    BoxShadow(
      color: SkyColors.glowStrong,
      blurRadius: 20,
      spreadRadius: 4,
      offset: Offset(0, 0),
    ),
  ];
}

// ─── Tipografia ───────────────────────────────────────────────────────────────
class SkyTextStyles {
  SkyTextStyles._();

  static TextStyle orbitron({
    double fontSize = 18,
    FontWeight fontWeight = FontWeight.w700,
    Color color = SkyColors.foreground,
    double letterSpacing = 2.0,
  }) =>
      GoogleFonts.orbitron(
        fontSize: fontSize,
        fontWeight: fontWeight,
        color: color,
        letterSpacing: letterSpacing,
      );

  static TextStyle mono({
    double fontSize = 14,
    Color color = SkyColors.foreground,
    FontWeight fontWeight = FontWeight.w400,
    double letterSpacing = 1.5,
  }) =>
      GoogleFonts.shareTechMono(
        fontSize: fontSize,
        color: color,
        fontWeight: fontWeight,
        letterSpacing: letterSpacing,
      );

  static TextStyle body({
    double fontSize = 14,
    FontWeight fontWeight = FontWeight.w400,
    Color color = SkyColors.foreground,
  }) =>
      GoogleFonts.inter(
        fontSize: fontSize,
        fontWeight: fontWeight,
        color: color,
      );
}

// ─── ThemeData ────────────────────────────────────────────────────────────────
class AppTheme {
  AppTheme._();

  static ThemeData get darkTheme => ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: SkyColors.background,
        colorScheme: const ColorScheme.dark(
          primary: SkyColors.primary,
          onPrimary: SkyColors.primaryForeground,
          secondary: SkyColors.secondary,
          onSecondary: SkyColors.foreground,
          surface: SkyColors.card,
          onSurface: SkyColors.foreground,
          error: SkyColors.destructive,
        ),
        textTheme: TextTheme(
          displayLarge: SkyTextStyles.orbitron(fontSize: 32),
          displayMedium: SkyTextStyles.orbitron(fontSize: 24),
          displaySmall: SkyTextStyles.orbitron(fontSize: 18),
          titleLarge: SkyTextStyles.orbitron(fontSize: 16),
          titleMedium: SkyTextStyles.body(fontSize: 16, fontWeight: FontWeight.w600),
          titleSmall: SkyTextStyles.body(fontSize: 14, fontWeight: FontWeight.w500),
          bodyLarge: SkyTextStyles.body(fontSize: 16),
          bodyMedium: SkyTextStyles.body(fontSize: 14),
          bodySmall: SkyTextStyles.body(fontSize: 12, color: SkyColors.mutedForeground),
          labelLarge: SkyTextStyles.mono(fontSize: 13),
          labelMedium: SkyTextStyles.mono(fontSize: 11),
          labelSmall: SkyTextStyles.mono(fontSize: 10, color: SkyColors.mutedForeground),
        ),
        dividerColor: SkyColors.border,
        dividerTheme: const DividerThemeData(
          color: SkyColors.border,
          thickness: 1,
        ),
        iconTheme: const IconThemeData(color: SkyColors.chrome),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: SkyColors.secondary,
          hintStyle: SkyTextStyles.body(color: SkyColors.mutedForeground),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: SkyColors.border),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: SkyColors.border),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: SkyColors.primary, width: 1.5),
          ),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: SkyColors.primary,
            foregroundColor: SkyColors.primaryForeground,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            textStyle: SkyTextStyles.body(fontWeight: FontWeight.w600),
          ),
        ),
        scrollbarTheme: ScrollbarThemeData(
          thumbColor: WidgetStateProperty.all(SkyColors.border),
          trackColor: WidgetStateProperty.all(SkyColors.muted),
        ),
        useMaterial3: true,
      );
}
