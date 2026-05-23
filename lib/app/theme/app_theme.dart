import 'package:flutter/material.dart';
import 'colors.dart';
import 'typography.dart';

class AppTheme {
  AppTheme._();

  static ThemeData light() {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,

      // Color Scheme based on Sentri Design System
      colorScheme: ColorScheme.light(
        primary: AppColors.primary,
        onPrimary: AppColors.onPrimary,
        secondary: AppColors.accentViolet,
        onSecondary: AppColors.onPrimary,
        tertiary: AppColors.accentLime,
        onTertiary: AppColors.inkDeep,
        surface: AppColors.surfaceCanvasLight,
        onSurface: AppColors.ink,
        surfaceVariant: AppColors.surfacePressLight,
        onSurfaceVariant: AppColors.inkDeep,
        outline: AppColors.hairlineCool,
        outlineVariant: AppColors.hairlineCloud,
        error: AppColors.error,
        onError: AppColors.onPrimary,
      ),

      // Scaffold background
      scaffoldBackgroundColor: AppColors.surfaceCanvasLight,

      // Card theme
      cardTheme: CardThemeData(
        color: AppColors.surfaceCanvasLight,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(color: AppColors.hairlineCloud, width: 1),
        ),
      ),

      // App Bar theme
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.surfaceCanvasLight,
        foregroundColor: AppColors.inkDeep,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: AppTypography.headingMd.copyWith(
          color: AppColors.inkDeep,
        ),
      ),

      // Button themes
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.onPrimary,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          textStyle: AppTypography.buttonCap,
        ),
      ),

      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.inkDeep,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          textStyle: AppTypography.buttonCap,
        ),
      ),

      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.inkDeep,
          side: BorderSide(color: AppColors.hairlineCool),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          textStyle: AppTypography.buttonCap,
        ),
      ),

      // Input decoration theme
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.surfaceCanvasLight,
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: BorderSide(color: AppColors.hairlineCool),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: BorderSide(color: AppColors.hairlineCool),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: BorderSide(color: AppColors.accentViolet),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: BorderSide(color: AppColors.error),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: BorderSide(color: AppColors.error),
        ),
        labelStyle: AppTypography.bodyMd.copyWith(color: AppColors.inkDeep),
        hintStyle: AppTypography.bodyMd.copyWith(color: AppColors.onDarkMuted),
      ),

      // Text theme
      textTheme: AppTypography.textTheme(AppColors.ink),

      // Divider theme
      dividerTheme: DividerThemeData(
        color: AppColors.hairlineCloud,
        thickness: 1,
        space: 1,
      ),

      // Icon theme
      iconTheme: IconThemeData(
        color: AppColors.inkDeep,
        size: 24,
      ),

      // Floating action button theme
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.onPrimary,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),

      // Chip theme
      chipTheme: ChipThemeData(
        backgroundColor: AppColors.surfacePressLight,
        labelStyle: AppTypography.caption.copyWith(color: AppColors.inkDeep),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(4),
        ),
        side: BorderSide.none,
      ),

      // Dialog theme
      dialogTheme: DialogThemeData(
        backgroundColor: AppColors.surfaceCanvasLight,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        titleTextStyle: AppTypography.headingMd.copyWith(
          color: AppColors.inkDeep,
        ),
        contentTextStyle: AppTypography.bodyMd.copyWith(color: AppColors.ink),
      ),

      // Bottom navigation bar theme
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: AppColors.surfaceCanvasLight,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.onDarkMuted,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
        selectedLabelStyle: AppTypography.caption,
        unselectedLabelStyle: AppTypography.caption,
      ),

      // Tab bar theme
      tabBarTheme: TabBarThemeData(
        labelColor: AppColors.primary,
        unselectedLabelColor: AppColors.onDarkMuted,
        indicatorColor: AppColors.primary,
        labelStyle: AppTypography.buttonCap,
        unselectedLabelStyle: AppTypography.buttonCap,
      ),
    );
  }
}
