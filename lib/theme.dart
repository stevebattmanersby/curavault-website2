import 'package:flutter/material.dart';

class AppSpacing {
  // Spacing values
  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 16.0;
  static const double lg = 24.0;
  static const double xl = 32.0;
  static const double xxl = 48.0;

  // Edge insets shortcuts
  static const EdgeInsets paddingXs = EdgeInsets.all(xs);
  static const EdgeInsets paddingSm = EdgeInsets.all(sm);
  static const EdgeInsets paddingMd = EdgeInsets.all(md);
  static const EdgeInsets paddingLg = EdgeInsets.all(lg);
  static const EdgeInsets paddingXl = EdgeInsets.all(xl);

  // Horizontal padding
  static const EdgeInsets horizontalXs = EdgeInsets.symmetric(horizontal: xs);
  static const EdgeInsets horizontalSm = EdgeInsets.symmetric(horizontal: sm);
  static const EdgeInsets horizontalMd = EdgeInsets.symmetric(horizontal: md);
  static const EdgeInsets horizontalLg = EdgeInsets.symmetric(horizontal: lg);
  static const EdgeInsets horizontalXl = EdgeInsets.symmetric(horizontal: xl);

  // Vertical padding
  static const EdgeInsets verticalXs = EdgeInsets.symmetric(vertical: xs);
  static const EdgeInsets verticalSm = EdgeInsets.symmetric(vertical: sm);
  static const EdgeInsets verticalMd = EdgeInsets.symmetric(vertical: md);
  static const EdgeInsets verticalLg = EdgeInsets.symmetric(vertical: lg);
  static const EdgeInsets verticalXl = EdgeInsets.symmetric(vertical: xl);
}

/// Border radius constants for consistent rounded corners
class AppRadius {
  static const double sm = 8.0;
  static const double md = 12.0;
  static const double lg = 16.0;
  static const double xl = 24.0;
}

/// Brand + UI colors for the CuraVault marketing site.
///
/// Warm highlights and quiet greens for the marketing site.
class CuraVaultColors {
  // Brand accents
  // Matches the app screenshots: muted teal + deep slate.
  static const teal = Color(0xFF245B4C);
  static const tealDeep = Color(0xFF193E34);
  static const tealMint = Color(0xFF7FE4DB);
  static const aiCyan = Color(0xFF54E6D6);
  static const aiCyanDeep = Color(0xFF1BBEAE);
  static const aiViolet = Color(0xFF8B7CFF);
  static const aiVioletDeep = Color(0xFF5B4BFF);
  static const slate = Color(0xFF22362F);
  static const slateSoft = Color(0xFF40524A);

  // Neutrals
  static const surface = Color(0xFFFFFCF5);
  static const background = Color(0xFFFAF6EE);
  static const surfaceTint = Color(0xFFE1E9DD);
  static const outline = Color(0xFF6D8075);

  // Dark mode neutrals
  // Tuned for a premium “AI” look: deep slate/navy base with crisp neon accents.
  static const darkBackground = Color(0xFF060B10);
  static const darkSurface = Color(0xFF0B121A);
  static const darkSurfaceTint = Color(0xFF0F1A24);
  static const darkSurfaceElevated = Color(0xFF101F2C);
  static const darkOutline = Color(0xFF223546);
  static const darkOutlineStrong = Color(0xFF2E4A61);
  static const darkTextSoft = Color(0xFFB9C8D4);
}

// =============================================================================
// TEXT STYLE EXTENSIONS
// =============================================================================

/// Extension to add text style utilities to BuildContext
/// Access via context.textStyles
extension TextStyleContext on BuildContext {
  TextTheme get textStyles => Theme.of(this).textTheme;
}

/// Helper methods for common text style modifications
extension TextStyleExtensions on TextStyle {
  /// Make text bold
  TextStyle get bold => copyWith(fontWeight: FontWeight.bold);

  /// Make text semi-bold
  TextStyle get semiBold => copyWith(fontWeight: FontWeight.w600);

  /// Make text medium weight
  TextStyle get medium => copyWith(fontWeight: FontWeight.w500);

  /// Make text normal weight
  TextStyle get normal => copyWith(fontWeight: FontWeight.w400);

  /// Make text light
  TextStyle get light => copyWith(fontWeight: FontWeight.w300);

  /// Add custom color
  TextStyle withColor(Color color) => copyWith(color: color);

  /// Add custom size
  TextStyle withSize(double size) => copyWith(fontSize: size);
}

// =============================================================================
// COLORS
// =============================================================================

/// Font size constants
class FontSizes {
  static const double displayLarge = 57.0;
  static const double displayMedium = 45.0;
  static const double displaySmall = 36.0;
  static const double headlineLarge = 32.0;
  static const double headlineMedium = 28.0;
  static const double headlineSmall = 24.0;
  static const double titleLarge = 22.0;
  static const double titleMedium = 16.0;
  static const double titleSmall = 14.0;
  static const double labelLarge = 14.0;
  static const double labelMedium = 12.0;
  static const double labelSmall = 11.0;
  static const double bodyLarge = 16.0;
  static const double bodyMedium = 14.0;
  static const double bodySmall = 12.0;
}

// =============================================================================
// THEMES
// =============================================================================

/// Light theme with modern, neutral aesthetic
ThemeData get lightTheme => ThemeData(
      useMaterial3: true,
      fontFamily: 'Roboto',
      colorScheme: ColorScheme.light(
        primary: CuraVaultColors.teal,
        onPrimary: Colors.white,
        primaryContainer: const Color(0xFFDDE9DA),
        onPrimaryContainer: CuraVaultColors.slate,
        secondary: CuraVaultColors.slateSoft,
        onSecondary: Colors.white,
        tertiary: CuraVaultColors.tealDeep,
        onTertiary: Colors.white,
        error: const Color(0xFFBA1A1A),
        onError: Colors.white,
        errorContainer: const Color(0xFFFFDAD6),
        onErrorContainer: const Color(0xFF410002),
        surface: CuraVaultColors.surface,
        onSurface: CuraVaultColors.slate,
        surfaceContainerHighest: CuraVaultColors.surfaceTint,
        onSurfaceVariant: CuraVaultColors.slateSoft,
        outline: CuraVaultColors.outline,
        shadow: Colors.black,
        inversePrimary: const Color(0xFF7AD9D2),
      ),
      brightness: Brightness.light,
      scaffoldBackgroundColor: CuraVaultColors.background,
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        foregroundColor: CuraVaultColors.slate,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.xl),
          side: BorderSide(
            color: CuraVaultColors.outline.withValues(alpha: 0.18),
            width: 1,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          borderSide: BorderSide(
              color: CuraVaultColors.outline.withValues(alpha: 0.25)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          borderSide: BorderSide(
              color: CuraVaultColors.outline.withValues(alpha: 0.25)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          borderSide: const BorderSide(color: CuraVaultColors.teal, width: 1.4),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: CuraVaultColors.teal,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: CuraVaultColors.slate,
          side: BorderSide(
              color: CuraVaultColors.outline.withValues(alpha: 0.35)),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
        ),
      ),
      textTheme: _siteTextTheme,
    );

/// Dark theme with good contrast and readability
ThemeData get darkTheme => ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.dark(
        primary: CuraVaultColors.aiCyan,
        onPrimary: const Color(0xFF031A18),
        primaryContainer: const Color(0xFF0D2D2B),
        onPrimaryContainer: const Color(0xFFCFF8F4),
        secondary: CuraVaultColors.darkTextSoft,
        onSecondary: const Color(0xFF071016),
        tertiary: CuraVaultColors.aiViolet,
        onTertiary: Colors.white,
        error: const Color(0xFFFFB4AB),
        onError: const Color(0xFF690005),
        errorContainer: const Color(0xFF93000A),
        onErrorContainer: const Color(0xFFFFDAD6),
        surface: CuraVaultColors.darkSurface,
        onSurface: const Color(0xFFE6F1F2),
        surfaceContainerHighest: CuraVaultColors.darkSurfaceElevated,
        onSurfaceVariant: CuraVaultColors.darkTextSoft,
        outline: CuraVaultColors.darkOutline,
        shadow: Colors.black,
        inversePrimary: CuraVaultColors.teal,
      ),
      brightness: Brightness.dark,
      scaffoldBackgroundColor: CuraVaultColors.darkBackground,
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        foregroundColor: Color(0xFFE7EEF7),
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.xl),
          side: BorderSide(
            color: CuraVaultColors.darkOutline.withValues(alpha: 0.55),
            width: 1,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: CuraVaultColors.darkSurfaceElevated,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          borderSide: BorderSide(
              color: CuraVaultColors.darkOutline.withValues(alpha: 0.55)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          borderSide: BorderSide(
              color: CuraVaultColors.darkOutline.withValues(alpha: 0.55)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          borderSide:
              const BorderSide(color: CuraVaultColors.aiCyan, width: 1.4),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: CuraVaultColors.aiCyan,
          foregroundColor: const Color(0xFF031A18),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: const Color(0xFFE7EEF7),
          side: BorderSide(
              color: CuraVaultColors.darkOutlineStrong.withValues(alpha: 0.55)),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
        ),
      ),
      textTheme: _siteTextTheme,
    );

const _siteTextTheme = TextTheme(
  displayLarge: TextStyle(
    fontSize: FontSizes.displayLarge,
    fontWeight: FontWeight.w400,
    letterSpacing: -0.25,
  ),
  displayMedium: TextStyle(
    fontSize: FontSizes.displayMedium,
    fontWeight: FontWeight.w400,
  ),
  displaySmall: TextStyle(
    fontSize: FontSizes.displaySmall,
    fontWeight: FontWeight.w400,
  ),
  headlineLarge: TextStyle(
    fontSize: FontSizes.headlineLarge,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.5,
  ),
  headlineMedium: TextStyle(
    fontSize: FontSizes.headlineMedium,
    fontWeight: FontWeight.w600,
  ),
  headlineSmall: TextStyle(
    fontSize: FontSizes.headlineSmall,
    fontWeight: FontWeight.w600,
  ),
  titleLarge: TextStyle(
    fontSize: FontSizes.titleLarge,
    fontWeight: FontWeight.w600,
  ),
  titleMedium: TextStyle(
    fontSize: FontSizes.titleMedium,
    fontWeight: FontWeight.w500,
  ),
  titleSmall: TextStyle(
    fontSize: FontSizes.titleSmall,
    fontWeight: FontWeight.w500,
  ),
  labelLarge: TextStyle(
    fontSize: FontSizes.labelLarge,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.1,
  ),
  labelMedium: TextStyle(
    fontSize: FontSizes.labelMedium,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.5,
  ),
  labelSmall: TextStyle(
    fontSize: FontSizes.labelSmall,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.5,
  ),
  bodyLarge: TextStyle(
    fontSize: FontSizes.bodyLarge,
    fontWeight: FontWeight.w400,
    letterSpacing: 0.15,
  ),
  bodyMedium: TextStyle(
    fontSize: FontSizes.bodyMedium,
    fontWeight: FontWeight.w400,
    letterSpacing: 0.25,
  ),
  bodySmall: TextStyle(
    fontSize: FontSizes.bodySmall,
    fontWeight: FontWeight.w400,
    letterSpacing: 0.4,
  ),
);
