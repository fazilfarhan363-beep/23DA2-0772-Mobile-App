import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Colors
  static const Color background = Color(0xFFFCF8FA);
  static const Color surfaceContainerLow = Color(0xFFF6F3F5);
  static const Color onSecondaryFixedVariant = Color(0xFF444749);
  static const Color surface = Color(0xFFFCF8FA);
  static const Color secondary = Color(0xFF5C5F61);
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color onSecondaryFixed = Color(0xFF191C1E);
  static const Color tertiary = Color(0xFF000000);
  static const Color onPrimaryFixed = Color(0xFF131B2E);
  static const Color onTertiary = Color(0xFFFFFFFF);
  static const Color surfaceContainerLowest = Color(0xFFFFFFFF);
  static const Color onSecondary = Color(0xFFFFFFFF);
  static const Color onPrimaryFixedVariant = Color(0xFF3F465C);
  static const Color onSurfaceVariant = Color(0xFF45464D);
  static const Color tertiaryContainer = Color(0xFF161C22);
  static const Color onSurface = Color(0xFF1B1B1D);
  static const Color secondaryContainer = Color(0xFFE0E3E5);
  static const Color inverseOnSurface = Color(0xFFF3F0F2);
  static const Color surfaceContainer = Color(0xFFF0EDEF);
  static const Color onTertiaryFixedVariant = Color(0xFF41474E);
  static const Color outline = Color(0xFF76777D);
  static const Color surfaceTint = Color(0xFF565E74);
  static const Color onTertiaryContainer = Color(0xFF7E848C);
  static const Color surfaceDim = Color(0xFFDCD9DB);
  static const Color onPrimaryContainer = Color(0xFF7C839B);
  static const Color secondaryFixed = Color(0xFFE0E3E5);
  static const Color tertiaryFixed = Color(0xFFDDE3EB);
  static const Color surfaceVariant = Color(0xFFE4E2E4);
  static const Color outlineVariant = Color(0xFFC6C6CD);
  static const Color errorContainer = Color(0xFFFFDAD6);
  static const Color inverseSurface = Color(0xFF303032);
  static const Color error = Color(0xFFBA1A1A);
  static const Color onSecondaryContainer = Color(0xFF626567);
  static const Color primary = Color(0xFF000000);
  static const Color primaryFixed = Color(0xFFDAE2FD);
  static const Color surfaceContainerHigh = Color(0xFFEAE7E9);
  static const Color primaryContainer = Color(0xFF131B2E);
  static const Color onErrorContainer = Color(0xFF93000A);
  static const Color onTertiaryFixed = Color(0xFF161C22);
  static const Color primaryFixedDim = Color(0xFFBEC6E0);
  static const Color onError = Color(0xFFFFFFFF);
  static const Color surfaceContainerHighest = Color(0xFFE4E2E4);
  static const Color surfaceBright = Color(0xFFFCF8FA);
  static const Color onBackground = Color(0xFF1B1B1D);
  static const Color inversePrimary = Color(0xFFBEC6E0);
  static const Color secondaryFixedDim = Color(0xFFC4C7C9);
  static const Color tertiaryFixedDim = Color(0xFFC1C7CF);

  // Theme Data
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: background,
      colorScheme: const ColorScheme.light(
        primary: primary,
        onPrimary: onPrimary,
        secondary: secondary,
        onSecondary: onSecondary,
        surface: surface,
        onSurface: onSurface,
        error: error,
        onError: onError,
      ),
      textTheme: TextTheme(
        // h1
        displayLarge: GoogleFonts.epilogue(
          fontSize: 36,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.02 * 36,
          height: 1.1,
          color: onBackground,
        ),
        // h2
        displayMedium: GoogleFonts.epilogue(
          fontSize: 28,
          fontWeight: FontWeight.w700,
          height: 1.2,
          color: onBackground,
        ),
        // h3
        displaySmall: GoogleFonts.epilogue(
          fontSize: 22,
          fontWeight: FontWeight.w600,
          height: 1.3,
          color: onBackground,
        ),
        // body-lg
        bodyLarge: GoogleFonts.manrope(
          fontSize: 18,
          fontWeight: FontWeight.w400,
          height: 1.6,
          color: onBackground,
        ),
        // body-md
        bodyMedium: GoogleFonts.manrope(
          fontSize: 16,
          fontWeight: FontWeight.w400,
          height: 1.5,
          color: onBackground,
        ),
        // label-md
        labelLarge: GoogleFonts.manrope(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          height: 1.2,
          color: onBackground,
        ),
        // caption
        labelSmall: GoogleFonts.manrope(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          height: 1.4,
          color: onBackground,
        ),
      ),
    );
  }
}
