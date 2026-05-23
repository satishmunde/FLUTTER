import 'package:flutter/material.dart';

/// Sentri Design System - Light Mode Color Palette
/// Based on developer-tools brand with violet midnight and electric lime accents
class AppColors {
  AppColors._();

  // ============================================================================
  // BRAND & ACCENT COLORS
  // ============================================================================
  
  /// Midnight Violet - Primary action color (#150f23)
  static const Color primary = Color(0xFF150F23);
  
  /// Ink Violet - Body text and canvas (#1f1633)
  static const Color inkDeep = Color(0xFF1F1633);
  
  /// White - Text on dark surfaces (#ffffff)
  static const Color onPrimary = Color(0xFFFFFFFF);
  
  /// Electric Lime - Signature highlight (#c2ef4e)
  static const Color accentLime = Color(0xFFC2EF4E);
  
  /// Hot Pink - Secondary punctuation (#fa7faa)
  static const Color accentPink = Color(0xFFFA7FAA);
  
  /// Violet Link - Inline link emphasis (#6a5fc1)
  static const Color accentViolet = Color(0xFF6A5FC1);
  
  /// Deep Violet - Select dropdowns and spotlight cards (#422082)
  static const Color accentVioletDeep = Color(0xFF422082);
  
  /// Mid Violet - Tag chips and faint accents (#79628c)
  static const Color accentVioletMid = Color(0xFF79628C);

  // ============================================================================
  // SURFACE COLORS
  // ============================================================================
  
  /// Light Canvas - Main background for light mode (#ffffff)
  static const Color surfaceCanvasLight = Color(0xFFFFFFFF);
  
  /// Dark Canvas - For dark sections (not used in light-only mode) (#1f1633)
  static const Color surfaceCanvasDark = Color(0xFF1F1633);
  
  /// Night - Dark cards and code blocks (#150f23)
  static const Color surfaceNight = Color(0xFF150F23);
  
  /// Surface Press Light - Pressed button state (#f0f0f0)
  static const Color surfacePressLight = Color(0xFFF0F0F0);
  
  /// Surface Press Stronger - Stronger pressed state (#efefef)
  static const Color surfacePressStronger = Color(0xFFEFEFEF);

  // ============================================================================
  // BORDER & HAIRLINE COLORS
  // ============================================================================
  
  /// Hairline Violet - Borders on dark cards (#362d59)
  static const Color hairlineViolet = Color(0xFF362D59);
  
  /// Hairline Cool - Text input borders (#cfcfdb)
  static const Color hairlineCool = Color(0xFFCFCFDB);
  
  /// Hairline Cloud - Card borders on light canvas (#e5e7eb)
  static const Color hairlineCloud = Color(0xFFE5E7EB);

  // ============================================================================
  // TEXT COLORS
  // ============================================================================
  
  /// Ink - Body text on light canvas (#1f1633)
  static const Color ink = Color(0xFF1F1633);
  
  /// Ink Press - Pressed button text (#1a1a1a)
  static const Color inkPress = Color(0xFF1A1A1A);
  
  /// On Dark Muted - Secondary text on dark (rgba(255,255,255,0.72))
  static const Color onDarkMuted = Color(0xFFBDB8C0);
  
  /// On Dark Faint - Translucent surface on dark (rgba(255,255,255,0.18))
  static const Color onDarkFaint = Color(0xFF3F3849);

  // ============================================================================
  // SEMANTIC COLORS
  // ============================================================================
  
  /// Focus Ring - Keyboard focus indicator (rgba(59,130,246,0.5))
  static const Color ringFocus = Color(0x809DC1F5);
  
  /// Success - Success states
  static const Color success = Color(0xFF10B981);
  
  /// Warning - Warning states
  static const Color warning = Color(0xFFF59E0B);
  
  /// Error - Error states
  static const Color error = Color(0xFFEF4444);
  
  /// Info - Info states
  static const Color info = Color(0xFF3B82F6);

  // ============================================================================
  // LEGACY SUPPORT (for gradual migration)
  // ============================================================================
  
  static const Color lightPrimary = primary;
  static const Color lightSecondary = accentViolet;
  static const Color lightTertiary = accentLime;
  static const Color lightBackground = surfaceCanvasLight;
  static const Color lightSurface = surfaceCanvasLight;
}
