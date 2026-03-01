// lib/core/app_theme.dart
// ─────────────────────────────────────────────────────────────
//  Sahel — Global Design System
//  Primary  : #FFD700  (Sahel Yellow)
//  Background: #FFFFFF (White)
//  Accent   : #000000  (Black)
//  Border Radius: 16px on all cards/buttons
// ─────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';

// ── Colors ──────────────────────────────────────────────────
class SahelColors {
  SahelColors._();

  static const Color primary    = Color(0xFFFFD700); // Sahel Yellow
  static const Color background = Color(0xFFFFFFFF); // White
  static const Color accent     = Color(0xFF000000); // Black
  static const Color surface    = Color(0xFFFAFAFA);
  static const Color surfaceVar = Color(0xFFF5F5F5);
  static const Color border     = Color(0xFFE8E8E8);
  static const Color textPrimary    = Color(0xFF111111);
  static const Color textSecondary  = Color(0xFF6B6B6B);
  static const Color textHint       = Color(0xFFAAAAAA);
  static const Color success        = Color(0xFF2ECC71);
  static const Color error          = Color(0xFFE74C3C);
  static const Color warning        = Color(0xFFF39C12);

  // Yellow tints for containers
  static const Color primaryLight  = Color(0xFFFFF8CC);
  static const Color primaryDark   = Color(0xFFCCAB00);
}

// ── Spacing ──────────────────────────────────────────────────
class SahelSpacing {
  SahelSpacing._();

  static const double xs  =  4.0;
  static const double sm  =  8.0;
  static const double md  = 16.0;
  static const double lg  = 24.0;
  static const double xl  = 32.0;
  static const double xxl = 48.0;
}

// ── Border Radius ────────────────────────────────────────────
class SahelRadius {
  SahelRadius._();

  /// 16 px — mandatory on all cards & buttons
  static const double card   = 16.0;
  static const double button = 16.0;
  static const double input  = 12.0;
  static const double chip   = 24.0;
  static const double circle = 999.0;
}

// ── Text Styles ──────────────────────────────────────────────
class SahelTextStyles {
  SahelTextStyles._();

  static const TextStyle displayLarge = TextStyle(
    fontSize: 32,
    fontWeight: FontWeight.w800,
    color: SahelColors.textPrimary,
    letterSpacing: -0.5,
  );
  static const TextStyle displayMedium = TextStyle(
    fontSize: 26,
    fontWeight: FontWeight.w700,
    color: SahelColors.textPrimary,
    letterSpacing: -0.3,
  );
  static const TextStyle heading1 = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.w700,
    color: SahelColors.textPrimary,
  );
  static const TextStyle heading2 = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: SahelColors.textPrimary,
  );
  static const TextStyle heading3 = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: SahelColors.textPrimary,
  );
  static const TextStyle bodyLarge = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    color: SahelColors.textPrimary,
  );
  static const TextStyle bodyMedium = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: SahelColors.textPrimary,
  );
  static const TextStyle bodySmall = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: SahelColors.textSecondary,
  );
  static const TextStyle label = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w500,
    color: SahelColors.textSecondary,
    letterSpacing: 0.3,
  );
  static const TextStyle caption = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w400,
    color: SahelColors.textHint,
  );
}

// ── Theme ────────────────────────────────────────────────────
class SahelTheme {
  SahelTheme._();

  static ThemeData get light {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      primaryColor: SahelColors.primary,
      scaffoldBackgroundColor: SahelColors.background,
      colorScheme: ColorScheme.light(
        primary:   SahelColors.primary,
        secondary: SahelColors.accent,
        surface:   SahelColors.surface,
        error:     SahelColors.error,
        onPrimary: SahelColors.accent,
        onSurface: SahelColors.textPrimary,
      ),

      // AppBar
      appBarTheme: const AppBarTheme(
        backgroundColor: SahelColors.background,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        iconTheme: IconThemeData(color: SahelColors.textPrimary),
        titleTextStyle: SahelTextStyles.heading1,
      ),

      // ElevatedButton — yellow, black text, 16px radius
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: SahelColors.primary,
          foregroundColor: SahelColors.accent,
          disabledBackgroundColor: SahelColors.border,
          disabledForegroundColor: SahelColors.textHint,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(SahelRadius.button),
          ),
          minimumSize: const Size(double.infinity, 52),
          elevation: 0,
          textStyle: SahelTextStyles.heading3,
        ),
      ),

      // OutlinedButton — black border, 16px radius
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          side: const BorderSide(color: SahelColors.accent, width: 1.5),
          foregroundColor: SahelColors.accent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(SahelRadius.button),
          ),
          minimumSize: const Size(double.infinity, 52),
          textStyle: SahelTextStyles.heading3,
        ),
      ),

      // TextButton
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: SahelColors.textPrimary,
          textStyle: SahelTextStyles.bodyMedium
              .copyWith(fontWeight: FontWeight.w600),
        ),
      ),

      // InputDecoration — unified field style
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: SahelColors.surfaceVar,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(SahelRadius.input),
          borderSide: const BorderSide(color: SahelColors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(SahelRadius.input),
          borderSide: const BorderSide(color: SahelColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(SahelRadius.input),
          borderSide: const BorderSide(color: SahelColors.primary, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(SahelRadius.input),
          borderSide: const BorderSide(color: SahelColors.error),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: SahelSpacing.md,
          vertical: SahelSpacing.md,
        ),
        hintStyle: SahelTextStyles.bodyMedium
            .copyWith(color: SahelColors.textHint),
        labelStyle: SahelTextStyles.label,
      ),

      // Cards
      cardTheme: CardTheme(
        color: SahelColors.background,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(SahelRadius.card),
          side: const BorderSide(color: SahelColors.border),
        ),
        margin: EdgeInsets.zero,
      ),

      // SnackBar
      snackBarTheme: const SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: SahelColors.accent,
        contentTextStyle: TextStyle(color: SahelColors.background),
      ),
    );
  }
}
