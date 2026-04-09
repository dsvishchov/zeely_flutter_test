import 'package:flutter/material.dart';

import 'app_colors.dart' hide colors;
import 'app_colors.dart' as app show colors;

import 'app_metrics.dart' hide metrics;
import 'app_metrics.dart' as app show metrics;

import 'app_text_styles.dart' hide textStyles;
import 'app_text_styles.dart' as app show textStyles;

extension ThemeDataAppThemeHelpers on ThemeData {
  AppColors get colors => app.colors;
  AppMetrics get metrics => app.metrics;
  AppTextStyles get textStyles => app.textStyles;
}

extension BuildContextAppThemeHelpers on BuildContext {
  AppColors get colors => Theme.of(this).colors;
  AppMetrics get metrics => Theme.of(this).metrics;
  AppTextStyles get textStyles => Theme.of(this).textStyles;
}