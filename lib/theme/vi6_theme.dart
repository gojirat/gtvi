import 'package:flutter/material.dart';

/// Exact VI6 dark color system and typography extracted from the original app.
abstract final class Vi6Colors {
  static const Color bg = Color(0xFF000000);
  static const Color bgElevated = Color(0xFF0A0B0D);
  static const Color surface = Color(0xFF12141A);
  static const Color surfaceHigh = Color(0xFF1A1D26);
  static const Color surfaceCard = Color(0xFF101218);
  static const Color border = Color(0xFF242834);
  static const Color borderSubtle = Color(0xFF1B1E28);

  static const Color textPrimary = Color(0xFFF4F6FA);
  static const Color textSecondary = Color(0xFFA6AEBE);
  static const Color textMuted = Color(0xFF6B7280);

  // Vice City pastel-neon accent palette from VI6 bundle
  static const Color vicePink = Color(0xFFD68AB5);
  static const Color viceLavender = Color(0xFFC0A1F1);
  static const Color oceanCyan = Color(0xFF73C7F1);
  static const Color viceMint = Color(0xFF6EE5CE);
  static const Color leonidaGreen = Color(0xFF8ED581);
  static const Color sunsetGold = Color(0xFFF8D676);
  static const Color blushCoral = Color(0xFFF9DBD6);
  static const Color cobalt = Color(0xFF576CDB);
  static const Color periwinkle = Color(0xFFA3B5EF);
  static const Color wantedRed = Color(0xFFD32F2F);
  static const Color dangerCrimson = Color(0xFFB0171F);

  static const LinearGradient viceGradient = LinearGradient(
    colors: [Color(0xFF576CDB), Color(0xFFD68AB5), Color(0xFFF8D676)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient sunsetRibbon = LinearGradient(
    colors: [Color(0xFF73C7F1), Color(0xFFC0A1F1), Color(0xFFD68AB5), Color(0xFFF8D676)],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );

  static const List<Color> pinSwatches = [
    vicePink,
    oceanCyan,
    sunsetGold,
    viceMint,
    viceLavender,
    leonidaGreen,
    wantedRed,
    cobalt,
  ];
}

abstract final class Vi6Theme {
  static TextStyle display(
    double size, {
    Color color = Vi6Colors.textPrimary,
    double letterSpacing = 1.1,
    double? height,
  }) {
    return TextStyle(
      fontFamily: 'BebasNeue',
      fontSize: size,
      color: color,
      letterSpacing: letterSpacing,
      height: height,
    );
  }

  static ThemeData darkTheme({String? fontFamily}) {
    const scheme = ColorScheme.dark(
      primary: Vi6Colors.vicePink,
      secondary: Vi6Colors.oceanCyan,
      tertiary: Vi6Colors.sunsetGold,
      surface: Vi6Colors.surface,
      error: Vi6Colors.wantedRed,
      onPrimary: Color(0xFF0A0A0C),
      onSecondary: Color(0xFF0A0A0C),
      onSurface: Vi6Colors.textPrimary,
      onError: Colors.white,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      fontFamily: fontFamily,
      colorScheme: scheme,
      scaffoldBackgroundColor: Vi6Colors.bg,
      canvasColor: Vi6Colors.bg,
      cardColor: Vi6Colors.surface,
      dividerColor: Vi6Colors.borderSubtle,
      appBarTheme: const AppBarTheme(
        backgroundColor: Vi6Colors.bg,
        foregroundColor: Vi6Colors.textPrimary,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: Vi6Colors.bgElevated,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: Vi6Colors.surfaceHigh,
        contentTextStyle: const TextStyle(color: Vi6Colors.textPrimary, fontSize: 13),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: const BorderSide(color: Vi6Colors.border),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Vi6Colors.surface,
        hintStyle: const TextStyle(color: Vi6Colors.textMuted, fontSize: 14),
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Vi6Colors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Vi6Colors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Vi6Colors.vicePink, width: 1.4),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: Vi6Colors.surface,
        selectedColor: Vi6Colors.vicePink.withValues(alpha: 0.22),
        side: const BorderSide(color: Vi6Colors.border),
        labelStyle: TextStyle(
          fontFamily: fontFamily,
          color: Vi6Colors.textPrimary,
          fontSize: 12,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
    );
  }
}
