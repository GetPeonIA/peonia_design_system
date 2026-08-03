import 'package:flutter/widgets.dart';
import 'package:google_fonts/google_fonts.dart';

/// Canonical named text styles for the Peonia design system.
///
/// A fixed set of roles with locked sizes/weights, so widgets reference a
/// role (`PeoniaTypography.body`) instead of passing an arbitrary size into
/// a factory (which drifts over time).
///
/// Backed by Quicksand via [GoogleFonts], matching the riego app's
/// `GoogleFonts.quicksandTextTheme`. Sizes derive from the default Material 3
/// `TextTheme` roles noted on each style; `title` is the app bar title style
/// the app already uses (18 / w600).
abstract final class PeoniaTypography {
  // ── Display ───────────────────────────────────────────────────────────────
  /// Hero numbers / marketing display. Material `displayLarge` (57).
  static TextStyle get displayL => GoogleFonts.quicksand(
        fontSize: 57,
        fontWeight: FontWeight.w400,
      );

  /// Secondary display. Material `displayMedium` (45).
  static TextStyle get displayM => GoogleFonts.quicksand(
        fontSize: 45,
        fontWeight: FontWeight.w400,
      );

  // ── Headings ──────────────────────────────────────────────────────────────
  /// Screen headline. Material `headlineSmall` (24).
  static TextStyle get headline => GoogleFonts.quicksand(
        fontSize: 24,
        fontWeight: FontWeight.w600,
      );

  /// App bar / card title — the current `appBarTitle` style (18 / w600).
  static TextStyle get title => GoogleFonts.quicksand(
        fontSize: 18,
        fontWeight: FontWeight.w600,
      );

  /// Sub-title, emphasized list text. Material `titleSmall` (14) at w600.
  static TextStyle get titleSmall => GoogleFonts.quicksand(
        fontSize: 14,
        fontWeight: FontWeight.w600,
      );

  // ── Body ──────────────────────────────────────────────────────────────────
  /// Primary body text. Material `bodyLarge` (16).
  static TextStyle get body => GoogleFonts.quicksand(
        fontSize: 16,
        fontWeight: FontWeight.w400,
      );

  /// Secondary body, list items. Material `bodyMedium` (14).
  static TextStyle get bodySmall => GoogleFonts.quicksand(
        fontSize: 14,
        fontWeight: FontWeight.w400,
      );

  // ── Labels ────────────────────────────────────────────────────────────────
  /// Chips, badges, form labels. Material `labelMedium` (12) at w500.
  static TextStyle get label => GoogleFonts.quicksand(
        fontSize: 12,
        fontWeight: FontWeight.w500,
      );

  /// Captions, timestamps, helper text. Material `labelSmall` (11).
  static TextStyle get caption => GoogleFonts.quicksand(
        fontSize: 11,
        fontWeight: FontWeight.w400,
      );
}
