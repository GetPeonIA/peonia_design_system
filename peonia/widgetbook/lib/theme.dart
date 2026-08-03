import 'package:flutter/material.dart';
import 'package:system_design_peonia/system_design_peonia.dart';

abstract final class PeoniaWidgetbookTheme {
  static ThemeData light() {
    final ColorScheme scheme = ColorScheme.fromSeed(
      seedColor: PeoniaColors.green500,
      brightness: Brightness.light,
    ).copyWith(
      primary: PeoniaColors.primaryLight,
      onPrimary: Colors.white,
      error: PeoniaColors.red600,
      surface: PeoniaColors.scaffoldLight,
    );
    return ThemeData(useMaterial3: true, colorScheme: scheme);
  }

  static ThemeData dark() {
    final ColorScheme scheme = ColorScheme.fromSeed(
      seedColor: PeoniaColors.green500,
      brightness: Brightness.dark,
    ).copyWith(
      primary: PeoniaColors.primaryDark,
      onPrimary: Colors.black,
      error: PeoniaColors.red500,
      surface: PeoniaColors.scaffoldDark,
    );
    return ThemeData(useMaterial3: true, colorScheme: scheme);
  }
}
