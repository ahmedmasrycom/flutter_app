import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// هوية مصريكو من globals.css في الموقع بالظبط:
/// كحلي منتصف الليل #0B1730 + أزرق #2563EB + سماوي #38BDF8 + أزرق فاتح #60A5FA.
class AppColors {
  const AppColors._();

  static const Color navy = Color(0xFF0B1730);
  static const Color navyDeep = Color(0xFF071226);
  static const Color surfaceMuted = Color(0xFF112240);
  static const Color surface = Color(0xFF172B4D);
  static const Color surfaceElevated = Color(0xFF1E355E);
  static const Color surfaceHigh = Color(0xFF274375);
  static const Color blue = Color(0xFF2563EB);
  static const Color blueDark = Color(0xFF1D4ED8);
  static const Color sky = Color(0xFF38BDF8);
  static const Color lightBlue = Color(0xFF60A5FA);
  static const Color softBlue = Color(0xFF93C5FD);
  static const Color cloudWhite = Color(0xFFF3F7FC);
  static const Color textSecondary = Color(0xFFCBD5E1);
  static const Color textMuted = Color(0xFF94A3B8);
  static const Color warning = Color(0xFFFBBF24);

  static const Color navySurface = surfaceMuted;
  static const Color navyCard = surface;
  static const Color border = Color(0xFF274375);

  /// --gradient-hero-text
  static const LinearGradient heroTextGradient = LinearGradient(
    colors: [Colors.white, Color(0xFFE0F4FE), lightBlue],
    stops: [0.14, 0.56, 0.96],
    begin: Alignment.topRight,
    end: Alignment.bottomLeft,
  );

  /// --color-gradient-primary
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [blue, sky],
    begin: Alignment.topRight,
    end: Alignment.bottomLeft,
  );

  /// --gradient-brand-sheen
  static const LinearGradient brandSheen = LinearGradient(
    colors: [navy, surface, blue, sky],
    stops: [0, 0.34, 0.74, 1],
    begin: Alignment.topRight,
    end: Alignment.bottomLeft,
  );
}

/// خطوط الموقع الثلاثة: Alexandria للعناوين، Readex Pro للهوك،
/// IBM Plex Sans Arabic للنصوص.
class AppFonts {
  const AppFonts._();

  static TextStyle display(TextStyle base) =>
      GoogleFonts.alexandria(textStyle: base);
  static TextStyle hook(TextStyle base) =>
      GoogleFonts.readexPro(textStyle: base);
  static TextStyle body(TextStyle base) =>
      GoogleFonts.ibmPlexSansArabic(textStyle: base);
}

Color colorFromHex(String hex, {Color fallback = AppColors.sky}) {
  final cleaned = hex.replaceAll('#', '');
  if (cleaned.length != 6) return fallback;
  final value = int.tryParse(cleaned, radix: 16);
  if (value == null) return fallback;
  return Color(0xFF000000 | value);
}

ThemeData buildAppTheme() {
  const scheme = ColorScheme.dark(
    primary: AppColors.sky,
    secondary: AppColors.blue,
    surface: AppColors.surfaceMuted,
    onSurface: Colors.white,
    onPrimary: AppColors.navy,
  );
  final baseText = ThemeData.dark().textTheme;
  return ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    scaffoldBackgroundColor: AppColors.navy,
    textTheme: GoogleFonts.ibmPlexSansArabicTextTheme(baseText).copyWith(
      headlineMedium: AppFonts.display(const TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.w700,
        height: 1.3,
        color: Colors.white,
      )),
      headlineSmall: AppFonts.display(const TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.w700,
        height: 1.35,
        color: Colors.white,
      )),
      titleLarge: AppFonts.hook(const TextStyle(
        fontSize: 19,
        fontWeight: FontWeight.w600,
        height: 1.45,
        color: Colors.white,
      )),
      titleMedium: AppFonts.body(const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w700,
        height: 1.5,
        color: Colors.white,
      )),
      bodyLarge: AppFonts.body(const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        height: 1.78,
        color: Colors.white,
      )),
      bodyMedium: AppFonts.body(const TextStyle(
        fontSize: 14.5,
        fontWeight: FontWeight.w500,
        height: 1.75,
        color: AppColors.textSecondary,
      )),
      bodySmall: AppFonts.body(const TextStyle(
        fontSize: 12.5,
        height: 1.6,
        color: AppColors.textMuted,
      )),
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.navy.withValues(alpha: 0.72),
      foregroundColor: Colors.white,
      elevation: 0,
      centerTitle: false,
      titleTextStyle: AppFonts.display(const TextStyle(
        fontSize: 19,
        fontWeight: FontWeight.w700,
        color: Colors.white,
      )),
    ),
    cardTheme: CardThemeData(
      color: AppColors.surface.withValues(alpha: 0.82),
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(color: AppColors.lightBlue.withValues(alpha: 0.2)),
      ),
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: AppColors.navy.withValues(alpha: 0.82),
      indicatorColor: AppColors.blue.withValues(alpha: 0.4),
      labelTextStyle: WidgetStateProperty.all(
        AppFonts.body(
          const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
        ),
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: AppColors.blue,
        foregroundColor: Colors.white,
        minimumSize: const Size(48, 52),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(999),
        ),
        textStyle: AppFonts.body(
          const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
        shadowColor: AppColors.blue.withValues(alpha: 0.55),
        elevation: 8,
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: Colors.white,
        backgroundColor: Colors.white.withValues(alpha: 0.04),
        side: BorderSide(color: Colors.white.withValues(alpha: 0.15)),
        minimumSize: const Size(48, 52),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(999),
        ),
        textStyle: AppFonts.body(
          const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.surfaceMuted.withValues(alpha: 0.72),
      labelStyle: const TextStyle(color: AppColors.textMuted),
      hintStyle: const TextStyle(color: AppColors.textMuted),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(
          color: AppColors.lightBlue.withValues(alpha: 0.2),
        ),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(
          color: AppColors.lightBlue.withValues(alpha: 0.2),
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppColors.sky, width: 1.6),
      ),
    ),
    chipTheme: ChipThemeData(
      backgroundColor: AppColors.surfaceMuted.withValues(alpha: 0.82),
      selectedColor: AppColors.blue,
      labelStyle: AppFonts.body(
        const TextStyle(color: Colors.white, fontSize: 13),
      ),
      side: BorderSide(color: AppColors.lightBlue.withValues(alpha: 0.28)),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
    ),
  );
}
