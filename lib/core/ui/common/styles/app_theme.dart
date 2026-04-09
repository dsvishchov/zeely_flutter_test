import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_metrics.dart';
import 'app_text_styles.dart';

export 'app_colors.dart';
export 'app_metrics.dart';
export 'app_text_styles.dart';
export 'app_theme_utils.dart';

abstract final class AppTheme {
  static final textTheme = TextTheme(
    headlineMedium: textStyles.headlineMedium,
    headlineSmall: textStyles.headlineSmall,
    labelLarge: textStyles.labelLarge,
    labelMedium: textStyles.labelMedium,
    labelSmall: textStyles.labelSmall,
    bodyLarge: textStyles.bodyLarge,
  );

  static final colorScheme = ColorScheme(
    brightness: Brightness.light,
    primary: colors.primary,
    onPrimary: colors.secondary,
    secondary: colors.secondary,
    onSecondary: colors.primary,
    error: colors.error,
    onError: colors.neutral100,
    surface: colors.neutral100,
    onSurface: colors.neutral900,
  );

  static final light = ThemeData(
    brightness: .light,
    useMaterial3: true,
    fontFamily: AppTextStyles.fontFamily,
    colorScheme: colorScheme,
    textTheme: textTheme,
    scaffoldBackgroundColor: colors.neutral100,

    badgeTheme: BadgeThemeData(
      backgroundColor: colors.primary,
      textStyle: textStyles.labelMedium.bold.secondary,
      padding: const .only(top: 1.0),
    ),

    appBarTheme: const AppBarThemeData(
      scrolledUnderElevation: 0.0
    ),

    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        fixedSize: Size.fromHeight(metrics.buttonHeight.extraLarge),
        textStyle: textStyles.bodyLarge.bold,
        shape: RoundedRectangleBorder(
          borderRadius: .all(Radius.circular(metrics.buttonHeight.extraLarge)),
        ),
      ),
    ),

    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        fixedSize: Size.fromHeight(metrics.buttonHeight.extraLarge),
        textStyle: textStyles.bodyLarge.demibold,
        padding: const .symmetric(horizontal: 36.0),
        shape: RoundedRectangleBorder(
          borderRadius: .all(Radius.circular(metrics.buttonHeight.extraLarge)),
        ),
        side: BorderSide(color: colors.neutral200),
      ),
    ),

    // textButtonTheme: TextButtonThemeData(
    //   style: TextButton.styleFrom(
    //     fixedSize: Size.fromHeight(metrics.buttonHeight.medium),
    //     backgroundColor: Colors.transparent,
    //     foregroundColor: colors.secondary900,
    //     overlayColor: Colors.transparent,
    //     textStyle: textStyles.bodyLarge.bold,
    //     shape: RoundedRectangleBorder(
    //       borderRadius: .circular(metrics.borderRadius.medium),
    //     ),
    //   ),
    // ),

    // outlinedButtonTheme: OutlinedButtonThemeData(
    //   style: ButtonStyle(
    //     minimumSize: const WidgetStatePropertyAll(
    //       Size.fromWidth(80),
    //     ),
    //     padding: const WidgetStatePropertyAll(
    //       .symmetric(
    //         horizontal: 16,
    //         vertical: 6,
    //       ),
    //     ),
    //     textStyle: WidgetStatePropertyAll(
    //       textTheme.labelLarge?.bold,
    //     ),
    //     shape: WidgetStatePropertyAll(
    //       RoundedRectangleBorder(
    //         borderRadius: .all(.circular(metrics.borderRadius.medium)),
    //       ),
    //     ),
    //     side: WidgetStateProperty.resolveWith<BorderSide>(
    //       (Set<WidgetState> states) {
    //         return states.contains(WidgetState.disabled)
    //           ? BorderSide.none
    //           : BorderSide(color: colors.neutral500);
    //       }
    //     ),
    //     foregroundColor: WidgetStateProperty.resolveWith<Color>(
    //       (Set<WidgetState> states) {
    //         return states.contains(WidgetState.disabled)
    //           ? colors.neutral700
    //           : colors.secondary900;
    //       }
    //     ),
    //     backgroundColor: WidgetStateProperty.resolveWith<Color>(
    //       (Set<WidgetState> states) {
    //         return states.contains(WidgetState.disabled)
    //           ? colors.neutral300
    //           : Colors.transparent;
    //       }
    //     ),
    //     overlayColor: const WidgetStatePropertyAll(
    //       Colors.transparent,
    //     ),
    //   ),
    // ),
  );
}
