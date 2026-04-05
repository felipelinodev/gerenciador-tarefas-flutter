import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'app_colors.dart';
import 'app_typography.dart';
import 'app_tokens.dart';

abstract class AppTheme {
  // ── Dark Theme ───────────────────────────────────────────────────────────────
  static ThemeData get dark {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      fontFamily: 'DM Sans',
      scaffoldBackgroundColor: AppColors.bgPrimaryDark,

      colorScheme: const ColorScheme.dark(
        primary:          AppColors.lime,
        onPrimary:        Color(0xFF0A1200),
        secondary:        AppColors.bgTertiaryDark,
        onSecondary:      AppColors.textPrimaryDark,
        surface:          AppColors.bgSecondaryDark,
        onSurface:        AppColors.textPrimaryDark,
        surfaceContainerHighest: AppColors.bgTertiaryDark,
        error:            AppColors.negative,
        onError:          Colors.white,
        outline:          AppColors.borderDark,
      ),

      // AppBar
      appBarTheme: const AppBarTheme(
        backgroundColor:    AppColors.bgPrimaryDark,
        foregroundColor:    AppColors.textPrimaryDark,
        elevation:          0,
        scrolledUnderElevation: 0,
        systemOverlayStyle: SystemUiOverlayStyle(
          statusBarBrightness:          Brightness.dark,
          statusBarIconBrightness:      Brightness.light,
          systemNavigationBarColor:     AppColors.bgPrimaryDark,
          systemNavigationBarIconBrightness: Brightness.light,
        ),
        titleTextStyle: TextStyle(
          fontFamily: 'DM Sans',
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimaryDark,
          letterSpacing: -0.3,
        ),
      ),

      // Cards
      cardTheme: CardTheme(
        color: AppColors.bgSecondaryDark,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.lg),
        ),
        margin: EdgeInsets.zero,
      ),

      // ElevatedButton (Primário - lime)
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor:   AppColors.lime,
          foregroundColor:   Color(0xFF0A1200),
          elevation:         0,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.full),
          ),
          textStyle: const TextStyle(
            fontFamily: 'DM Sans',
            fontWeight: FontWeight.w700,
            fontSize: 15,
            letterSpacing: -0.2,
          ),
        ),
      ),

      // OutlinedButton (Secundário)
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.textPrimaryDark,
          side:            const BorderSide(color: AppColors.borderDark, width: 1),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.full),
          ),
          textStyle: const TextStyle(
            fontFamily: 'DM Sans',
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
        ),
      ),

      // TextButton
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.lime,
          textStyle: const TextStyle(
            fontFamily: 'DM Sans',
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
        ),
      ),

      // InputDecoration (campos de texto / chat)
      inputDecorationTheme: InputDecorationTheme(
        filled:          true,
        fillColor:       AppColors.bgTertiaryDark,
        hintStyle: const TextStyle(
          color: AppColors.textTertiaryDark,
          fontFamily: 'DM Sans',
          fontSize: 15,
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.full),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.full),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.full),
          borderSide: const BorderSide(color: AppColors.lime, width: 1.5),
        ),
      ),

      // BottomNavigationBar
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor:         AppColors.bgPrimaryDark,
        selectedItemColor:       AppColors.textPrimaryDark,
        unselectedItemColor:     AppColors.iconInactive,
        showSelectedLabels:      false,
        showUnselectedLabels:    false,
        type:                    BottomNavigationBarType.fixed,
        elevation:               0,
      ),

      // NavigationBar (Material 3)
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor:   AppColors.bgPrimaryDark,
        indicatorColor:    AppColors.lime,
        iconTheme: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const IconThemeData(color: Color(0xFF0A1200), size: 22);
          }
          return const IconThemeData(color: AppColors.iconInactive, size: 22);
        }),
        labelBehavior: NavigationDestinationLabelBehavior.alwaysHide,
        height: 64,
      ),

      // Dividers
      dividerTheme: const DividerThemeData(
        color:     AppColors.borderDark,
        thickness: 0.5,
        space:     1,
      ),

      // IconButton
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(
          backgroundColor: AppColors.bgTertiaryDark,
          foregroundColor: AppColors.textSecondaryDark,
          shape: const CircleBorder(),
          fixedSize:       const Size(44, 44),
        ),
      ),

      // Chip
      chipTheme: ChipThemeData(
        backgroundColor:     AppColors.bgTertiaryDark,
        selectedColor:       AppColors.lime,
        labelStyle: const TextStyle(
          fontFamily: 'DM Sans',
          fontSize:   12,
          fontWeight: FontWeight.w600,
          color:      AppColors.textSecondaryDark,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.full),
        ),
        side:    BorderSide.none,
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      ),

      textTheme: _buildTextTheme(dark: true),
    );
  }

  // ── Light Theme ──────────────────────────────────────────────────────────────
  static ThemeData get light {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      fontFamily: 'DM Sans',
      scaffoldBackgroundColor: AppColors.bgPrimaryLight,

      colorScheme: const ColorScheme.light(
        primary:          AppColors.lime,
        onPrimary:        Color(0xFF0A1200),
        secondary:        AppColors.bgTertiaryLight,
        onSecondary:      AppColors.textPrimaryLight,
        surface:          AppColors.bgSecondaryLight,
        onSurface:        AppColors.textPrimaryLight,
        error:            AppColors.negative,
        outline:          AppColors.borderLight,
      ),

      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.bgPrimaryLight,
        foregroundColor: AppColors.textPrimaryLight,
        elevation:       0,
        scrolledUnderElevation: 0,
        systemOverlayStyle: SystemUiOverlayStyle(
          statusBarBrightness:          Brightness.light,
          statusBarIconBrightness:      Brightness.dark,
          systemNavigationBarColor:     AppColors.bgPrimaryLight,
          systemNavigationBarIconBrightness: Brightness.dark,
        ),
        titleTextStyle: TextStyle(
          fontFamily: 'DM Sans',
          fontSize:   18,
          fontWeight: FontWeight.w600,
          color:      AppColors.textPrimaryLight,
          letterSpacing: -0.3,
        ),
      ),

      cardTheme: CardTheme(
        color:     AppColors.bgSecondaryLight,
        elevation: 0,
        shape:     RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.lg),
        ),
        margin: EdgeInsets.zero,
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.lime,
          foregroundColor: Color(0xFF0A1200),
          elevation:       0,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.full),
          ),
          textStyle: const TextStyle(
            fontFamily:  'DM Sans',
            fontWeight:  FontWeight.w700,
            fontSize:    15,
            letterSpacing: -0.2,
          ),
        ),
      ),

      inputDecorationTheme: InputDecorationTheme(
        filled:     true,
        fillColor:  AppColors.bgTertiaryLight,
        hintStyle:  const TextStyle(
          color:      AppColors.textTertiaryLight,
          fontFamily: 'DM Sans',
          fontSize:   15,
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.full),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.full),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.full),
          borderSide: const BorderSide(color: AppColors.lime, width: 1.5),
        ),
      ),

      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: AppColors.bgPrimaryLight,
        indicatorColor:  AppColors.lime,
        iconTheme: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const IconThemeData(color: Color(0xFF0A1200), size: 22);
          }
          return const IconThemeData(color: AppColors.textTertiaryLight, size: 22);
        }),
        labelBehavior: NavigationDestinationLabelBehavior.alwaysHide,
        height: 64,
      ),

      chipTheme: ChipThemeData(
        backgroundColor: AppColors.bgTertiaryLight,
        selectedColor:   AppColors.lime,
        labelStyle: const TextStyle(
          fontFamily: 'DM Sans',
          fontSize:   12,
          fontWeight: FontWeight.w600,
          color:      AppColors.textSecondaryLight,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.full),
        ),
        side:    BorderSide.none,
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      ),

      textTheme: _buildTextTheme(dark: false),
    );
  }

  static TextTheme _buildTextTheme({required bool dark}) {
    final primary   = dark ? AppColors.textPrimaryDark   : AppColors.textPrimaryLight;
    final secondary = dark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight;

    return TextTheme(
      displayLarge:  AppTypography.displayXL.copyWith(color: primary),
      displayMedium: AppTypography.displayLarge.copyWith(color: primary),
      displaySmall:  AppTypography.displayMedium.copyWith(color: primary),
      headlineLarge: AppTypography.headingXL.copyWith(color: primary),
      headlineMedium: AppTypography.headingLarge.copyWith(color: primary),
      headlineSmall: AppTypography.headingMedium.copyWith(color: primary),
      titleLarge:    AppTypography.headingSmall.copyWith(color: primary),
      titleMedium:   AppTypography.bodyLarge.copyWith(color: primary, fontWeight: FontWeight.w600),
      titleSmall:    AppTypography.bodyMedium.copyWith(color: primary, fontWeight: FontWeight.w600),
      bodyLarge:     AppTypography.bodyLarge.copyWith(color: primary),
      bodyMedium:    AppTypography.bodyMedium.copyWith(color: secondary),
      bodySmall:     AppTypography.bodySmall.copyWith(color: secondary),
      labelLarge:    AppTypography.labelMedium.copyWith(color: primary),
      labelMedium:   AppTypography.labelSmall.copyWith(color: secondary),
      labelSmall:    AppTypography.labelSmall.copyWith(color: secondary),
    );
  }
}
