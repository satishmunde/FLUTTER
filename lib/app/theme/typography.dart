import 'package:flutter/material.dart';

class AppTypography {
  AppTypography._();

  static const String fontFamily = 'Rubik';

  // Sentri Design System Typography
  static const TextStyle displayHero = TextStyle(
    fontFamily: fontFamily,
    fontSize: 88,
    fontWeight: FontWeight.w700,
    letterSpacing: 0,
    height: 1.2,
  );

  static const TextStyle displayLarge = TextStyle(
    fontFamily: fontFamily,
    fontSize: 60,
    fontWeight: FontWeight.w500,
    letterSpacing: 0,
    height: 1.1,
  );

  static const TextStyle headingXl = TextStyle(
    fontFamily: fontFamily,
    fontSize: 30,
    fontWeight: FontWeight.w500,
    letterSpacing: 0,
    height: 1.2,
  );

  static const TextStyle headingLg = TextStyle(
    fontFamily: fontFamily,
    fontSize: 27,
    fontWeight: FontWeight.w500,
    letterSpacing: 0,
    height: 1.25,
  );

  static const TextStyle headingMd = TextStyle(
    fontFamily: fontFamily,
    fontSize: 24,
    fontWeight: FontWeight.w500,
    letterSpacing: 0,
    height: 1.25,
  );

  static const TextStyle headingSm = TextStyle(
    fontFamily: fontFamily,
    fontSize: 20,
    fontWeight: FontWeight.w600,
    letterSpacing: 0,
    height: 1.25,
  );

  static const TextStyle bodyLg = TextStyle(
    fontFamily: fontFamily,
    fontSize: 16,
    fontWeight: FontWeight.w400,
    letterSpacing: 0,
    height: 2.0,
  );

  static const TextStyle bodyStrong = TextStyle(
    fontFamily: fontFamily,
    fontSize: 16,
    fontWeight: FontWeight.w600,
    letterSpacing: 0,
    height: 1.5,
  );

  static const TextStyle bodyMd = TextStyle(
    fontFamily: fontFamily,
    fontSize: 16,
    fontWeight: FontWeight.w500,
    letterSpacing: 0,
    height: 1.5,
  );

  static const TextStyle eyebrow = TextStyle(
    fontFamily: fontFamily,
    fontSize: 15,
    fontWeight: FontWeight.w500,
    letterSpacing: 0,
    height: 1.4,
  );

  static const TextStyle buttonCap = TextStyle(
    fontFamily: fontFamily,
    fontSize: 14,
    fontWeight: FontWeight.w700,
    letterSpacing: 0.2,
    height: 1.14,
  );

  static const TextStyle buttonCapLight = TextStyle(
    fontFamily: fontFamily,
    fontSize: 14,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.2,
    height: 1.29,
  );

  static const TextStyle caption = TextStyle(
    fontFamily: fontFamily,
    fontSize: 14,
    fontWeight: FontWeight.w400,
    letterSpacing: 0,
    height: 1.43,
  );

  static const TextStyle microCap = TextStyle(
    fontFamily: fontFamily,
    fontSize: 10,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.25,
    height: 1.8,
  );

  static const TextStyle code = TextStyle(
    fontFamily: 'Monaco',
    fontSize: 16,
    fontWeight: FontWeight.w400,
    letterSpacing: 0,
    height: 1.5,
  );

  static TextTheme textTheme(Color color) {
    return TextTheme(
      displayLarge: displayHero.copyWith(color: color),
      displayMedium: displayLarge.copyWith(color: color),
      headlineLarge: headingXl.copyWith(color: color),
      headlineMedium: headingLg.copyWith(color: color),
      headlineSmall: headingMd.copyWith(color: color),
      titleLarge: headingSm.copyWith(color: color),
      titleMedium: bodyStrong.copyWith(color: color),
      titleSmall: bodyMd.copyWith(color: color),
      bodyLarge: bodyLg.copyWith(color: color),
      bodyMedium: bodyMd.copyWith(color: color),
      bodySmall: caption.copyWith(color: color),
      labelLarge: buttonCap.copyWith(color: color),
      labelMedium: buttonCapLight.copyWith(color: color),
      labelSmall: microCap.copyWith(color: color),
    );
  }
}
