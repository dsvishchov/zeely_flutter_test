import 'package:flutter/material.dart' show TextStyle;

import 'app_colors.dart';

class AppTextStyles {
  static const fontFamily = 'Italian Plate No2 Expanded';

  final labelSmall = _defaultFontOfSize(10);
  final labelMedium = _defaultFontOfSize(12);
  final labelLarge = _defaultFontOfSize(14);
  final bodyLarge = _defaultFontOfSize(16);
  final headlineSmall = _defaultFontOfSize(14).bold;
  final headlineMedium = _defaultFontOfSize(22).bold;
  final headlineLarge = _defaultFontOfSize(26).bold;

  static TextStyle _defaultFontOfSize(double fontSize) =>
    TextStyle(
      fontSize: fontSize,
      fontFamily: fontFamily,
      letterSpacing: 0,
      fontWeight: .w400,
      decoration: .none,
      textBaseline: .alphabetic,
      color: colors.primary,
      inherit: false,
    );
}

final textStyles = AppTextStyles();

extension TextStyleVariations on TextStyle {
  TextStyle get regular => copyWith(
    fontWeight: .w400,
  );

  TextStyle get demibold => copyWith(
    fontWeight: .w600,
  );

  TextStyle get bold => copyWith(
    fontWeight: .w700,
  );
}

extension TextStyleColors on TextStyle {
  TextStyle get primary => copyWith(
    color: colors.primary,
  );

  TextStyle get secondary => copyWith(
    color: colors.secondary,
  );
}
