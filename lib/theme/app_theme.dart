import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const Color surface = Color(0xFF131315);
  static const Color surfaceDim = Color(0xFF131315);
  static const Color surfaceBright = Color(0xFF39393b);
  static const Color surfaceContainerLowest = Color(0xFF0e0e10);
  static const Color surfaceContainerLow = Color(0xFF1b1b1d);
  static const Color surfaceContainer = Color(0xFF201f21);
  static const Color surfaceContainerHigh = Color(0xFF2a2a2c);
  static const Color surfaceContainerHighest = Color(0xFF353437);
  static const Color onSurface = Color(0xFFe5e1e4);
  static const Color onSurfaceVariant = Color(0xFFd4c4b1);
  static const Color inverseSurface = Color(0xFFe5e1e4);
  static const Color inverseOnSurface = Color(0xFF313032);
  static const Color outline = Color(0xFF9c8f7d);
  static const Color outlineVariant = Color(0xFF504537);
  static const Color surfaceTint = Color(0xFFf8bc5f);
  static const Color primary = Color(0xFFf8bc5f);
  static const Color onPrimary = Color(0xFF442c00);
  static const Color primaryContainer = Color(0xFFc9933a);
  static const Color onPrimaryContainer = Color(0xFF492f00);
  static const Color inversePrimary = Color(0xFF805600);
  static const Color secondary = Color(0xFF5cdbbc);
  static const Color onSecondary = Color(0xFF00382d);
  static const Color secondaryContainer = Color(0xFF00a487);
  static const Color onSecondaryContainer = Color(0xFF003026);
  static const Color tertiary = Color(0xFFc8c5ca);
  static const Color onTertiary = Color(0xFF303033);
  static const Color tertiaryContainer = Color(0xFF9e9ca0);
  static const Color onTertiaryContainer = Color(0xFF343437);
  static const Color error = Color(0xFFffb4ab);
  static const Color onError = Color(0xFF690005);
  static const Color errorContainer = Color(0xFF93000a);
  static const Color onErrorContainer = Color(0xFFffdad6);
  static const Color primaryFixed = Color(0xFFffddb0);
  static const Color primaryFixedDim = Color(0xFFf8bc5f);
  static const Color onPrimaryFixed = Color(0xFF281800);
  static const Color onPrimaryFixedVariant = Color(0xFF614000);
  static const Color secondaryFixed = Color(0xFF7bf8d7);
  static const Color secondaryFixedDim = Color(0xFF5cdbbc);
  static const Color onSecondaryFixed = Color(0xFF002019);
  static const Color onSecondaryFixedVariant = Color(0xFF005141);
  static const Color tertiaryFixed = Color(0xFFe4e1e6);
  static const Color tertiaryFixedDim = Color(0xFFc8c5ca);
  static const Color onTertiaryFixed = Color(0xFF1b1b1e);
  static const Color onTertiaryFixedVariant = Color(0xFF47464a);
  static const Color background = Color(0xFF131315);
  static const Color onBackground = Color(0xFFe5e1e4);
  static const Color surfaceVariant = Color(0xFF353437);
  static const Color cardBorder = Color(0x12FFFFFF);
  static const Color cardBg = Color(0xFF151518);
}

class AppTheme {
  static ThemeData get darkTheme {
    const colorScheme = ColorScheme.dark(
      surface: AppColors.surface,
      onSurface: AppColors.onSurface,
      primary: AppColors.primary,
      onPrimary: AppColors.onPrimary,
      primaryContainer: AppColors.primaryContainer,
      onPrimaryContainer: AppColors.onPrimaryContainer,
      secondary: AppColors.secondary,
      onSecondary: AppColors.onSecondary,
      secondaryContainer: AppColors.secondaryContainer,
      onSecondaryContainer: AppColors.onSecondaryContainer,
      tertiary: AppColors.tertiary,
      onTertiary: AppColors.onTertiary,
      tertiaryContainer: AppColors.tertiaryContainer,
      onTertiaryContainer: AppColors.onTertiaryContainer,
      error: AppColors.error,
      onError: AppColors.onError,
      errorContainer: AppColors.errorContainer,
      onErrorContainer: AppColors.onErrorContainer,
      outline: AppColors.outline,
      surfaceContainerHighest: AppColors.surfaceContainerHighest,
      inverseSurface: AppColors.inverseSurface,
      inversePrimary: AppColors.inversePrimary,
    );

    final textTheme = GoogleFonts.interTextTheme().copyWith(
      displayLarge: GoogleFonts.inter(
        fontSize: 32,
        fontWeight: FontWeight.w700,
        height: 1.25,
        letterSpacing: -0.02,
        color: AppColors.onSurface,
      ),
      displayMedium: GoogleFonts.inter(
        fontSize: 24,
        fontWeight: FontWeight.w600,
        height: 1.33,
        color: AppColors.onSurface,
      ),
      headlineSmall: GoogleFonts.inter(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: AppColors.onSurface,
      ),
      titleLarge: GoogleFonts.inter(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        height: 1.25,
        color: AppColors.onSurface,
      ),
      bodyLarge: GoogleFonts.inter(
        fontSize: 15,
        fontWeight: FontWeight.w400,
        height: 1.47,
        color: AppColors.onSurface,
      ),
      bodyMedium: GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        height: 1.4,
        color: AppColors.onSurfaceVariant,
      ),
      labelLarge: GoogleFonts.inter(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        height: 1.25,
        color: AppColors.onSurface,
      ),
      labelSmall: GoogleFonts.inter(
        fontSize: 10,
        fontWeight: FontWeight.w600,
        height: 1.6,
        letterSpacing: 0.1,
        color: AppColors.onSurfaceVariant,
      ),
      bodySmall: GoogleFonts.inter(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: AppColors.onSurfaceVariant,
      ),
    );

    final bibleTextTheme = GoogleFonts.literataTextTheme();

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppColors.background,
      textTheme: textTheme,
      extensions: [BibleTextTheme(bibleTextTheme)],
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.background,
        foregroundColor: AppColors.onSurface,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: AppColors.surfaceContainerLowest.withValues(alpha: 0.8),
        indicatorColor: Colors.transparent,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return GoogleFonts.inter(
              fontSize: 10,
              fontWeight: FontWeight.w600,
              height: 1.6,
              letterSpacing: 0.1,
              color: AppColors.primaryContainer,
            );
          }
          return GoogleFonts.inter(
            fontSize: 10,
            fontWeight: FontWeight.w600,
            height: 1.6,
            letterSpacing: 0.1,
            color: AppColors.onTertiaryFixedVariant,
          );
        }),
      ),
    );
  }
}

class BibleTextTheme extends ThemeExtension<BibleTextTheme> {
  final TextTheme textTheme;

  BibleTextTheme(this.textTheme);

  @override
  ThemeExtension<BibleTextTheme> copyWith({TextTheme? textTheme}) {
    return BibleTextTheme(textTheme ?? this.textTheme);
  }

  @override
  ThemeExtension<BibleTextTheme> lerp(
    covariant ThemeExtension<BibleTextTheme>? other,
    double t,
  ) {
    if (other is! BibleTextTheme) return this;
    return BibleTextTheme(TextTheme.lerp(textTheme, other.textTheme, t));
  }
}
