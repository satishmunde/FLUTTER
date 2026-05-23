import 'package:flutter/material.dart';

extension ContextExtensions on BuildContext {
  ThemeData get theme => Theme.of(this);
  ColorScheme get colors => Theme.of(this).colorScheme;
  TextTheme get textTheme => Theme.of(this).textTheme;

  double get width => MediaQuery.of(this).size.width;
  double get height => MediaQuery.of(this).size.height;

  // Responsive breakpoints
  bool get isMobile => width < 600;
  bool get isTablet => width >= 600 && width < 1024;
  bool get isDesktop => width >= 1024;

  // Standard Spacing helpers using extension padding properties
  double get spacingSmall => 8.0;
  double get spacingMedium => 16.0;
  double get spacingLarge => 24.0;
  double get spacingExtraLarge => 32.0;

  EdgeInsets get paddingAllSmall => EdgeInsets.all(spacingSmall);
  EdgeInsets get paddingAllMedium => EdgeInsets.all(spacingMedium);
  EdgeInsets get paddingAllLarge => EdgeInsets.all(spacingLarge);

  // Common SizedBox helpers
  Widget get heightBoxSmall => SizedBox(height: spacingSmall);
  Widget get heightBoxMedium => SizedBox(height: spacingMedium);
  Widget get heightBoxLarge => SizedBox(height: spacingLarge);

  Widget get widthBoxSmall => SizedBox(width: spacingSmall);
  Widget get widthBoxMedium => SizedBox(width: spacingMedium);
  Widget get widthBoxLarge => SizedBox(width: spacingLarge);
}
