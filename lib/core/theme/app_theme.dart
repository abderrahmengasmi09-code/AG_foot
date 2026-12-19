import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const live = Color(0xFF00C853);
  static const darkBg = Color(0xFF0E1013);
  static const darkCard = Color(0xFF1A1D22);
  static const lightBg = Color(0xFFF2F4F7);
  static const lightCard = Colors.white;
}

class AppTheme {
  static ThemeData dark() => _build(Brightness.dark);
  static ThemeData light() => _build(Brightness.light);

  static ThemeData _build(Brightness b) {
    final isDark = b == Brightness.dark;
    final base = ThemeData(
      brightness: b,
      useMaterial3: true,
      colorSchemeSeed: AppColors.live,
      scaffoldBackgroundColor: isDark ? AppColors.darkBg : AppColors.lightBg,
      cardColor: isDark ? AppColors.darkCard : AppColors.lightCard,
    );
    return base.copyWith(
      textTheme: GoogleFonts.cairoTextTheme(base.textTheme),
      appBarTheme: AppBarTheme(
        backgroundColor: isDark ? AppColors.darkBg : AppColors.lightBg,
        elevation: 0,
        centerTitle: true,
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: isDark ? AppColors.darkCard : Colors.white,
        indicatorColor: AppColors.live.withOpacity(0.2),
      ),
    );
  }
}
