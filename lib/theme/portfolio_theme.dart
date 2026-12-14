import 'package:material_ui/material_ui.dart';

abstract final class PortfolioColors {
  static const Color background = Color(0xFF060911);
  static const Color surface = Color(0xFF0E1525);
  static const Color surfaceElevated = Color(0xFF141E33);
  static const Color codeSurface = Color(0xFF0A101D);

  static const Color border = Color(0xFF1C273D);
  static const Color borderStrong = Color(0xFF2B3B59);

  static const Color primary = Color(0xFF38BDF8);
  static const Color primaryDim = Color(0xFF0EA5E9);
  static const Color indigo = Color(0xFF818CF8);
  static const Color accent = Color(0xFF10B981);
  static const Color purple = Color(0xFFA78BFA);
  static const Color amber = Color(0xFFFBBF24);

  static const Color textPrimary = Color(0xFFF8FAFC);
  static const Color textSecondary = Color(0xFFCBD5E1);
  static const Color textMuted = Color(0xFF94A3B8);

  static const LinearGradient brandGradient = LinearGradient(
    colors: [primary, indigo],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}

abstract final class PortfolioLayout {
  static const double maxWidth = 1140;

  static bool isMobile(double width) => width < 680;
  static bool isTablet(double width) => width >= 680 && width < 1000;
  static bool isDesktop(double width) => width >= 1000;

  static double horizontalPadding(double width) {
    if (width >= 1000) return 40;
    if (width >= 680) return 28;
    return 18;
  }
}

abstract final class PortfolioTheme {
  static ThemeData get darkTheme {
    final base = ThemeData.dark(useMaterial3: true);
    return base.copyWith(
      scaffoldBackgroundColor: PortfolioColors.background,
      colorScheme: const ColorScheme.dark(
        primary: PortfolioColors.primary,
        secondary: PortfolioColors.accent,
        surface: PortfolioColors.surface,
        onPrimary: PortfolioColors.background,
        onSecondary: PortfolioColors.background,
        onSurface: PortfolioColors.textPrimary,
      ),
      textTheme: base.textTheme.apply(
        fontFamily: 'Inter',
        bodyColor: PortfolioColors.textSecondary,
        displayColor: PortfolioColors.textPrimary,
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: PortfolioColors.surfaceElevated,
        contentTextStyle: const TextStyle(
          fontFamily: 'Inter',
          color: PortfolioColors.textPrimary,
          fontSize: 13.5,
          fontWeight: FontWeight.w500,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(
            color: PortfolioColors.primary.withValues(alpha: 0.45),
          ),
        ),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}
