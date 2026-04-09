import 'package:flutter/material.dart' show EdgeInsets, Radius;

class AppMetrics {
  final borderRadius = (
    extraSmall: const Radius.circular(5.0),
    small: const Radius.circular(8.0),
    medium: const Radius.circular(12.0),
    large: const Radius.circular(28.0),
  );

  final buttonHeight = (
    medium: 36.0,
    large: 46.0,
    extraLarge: 62.0,
  );

  final checkboxSize = 18.0;

  final padding = (
    page: const EdgeInsets.only(
      top: 6.0,
      right: 20.0,
      left: 20.0,
    ),
  );
}

final metrics = AppMetrics();
