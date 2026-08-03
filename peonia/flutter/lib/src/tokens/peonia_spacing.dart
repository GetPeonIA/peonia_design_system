/// Spacing tokens for the Peonia design system.
///
/// 1:1 mapping of the riego app's `AppSpacing` scale, plus semantic values
/// (`pagePadding` absorbs `defaultPadding` from const.dart).
abstract final class PeoniaSpacing {
  static const double spacing1 = 4.0;
  static const double spacing2 = 8.0;
  static const double spacing3 = 12.0;
  static const double spacing4 = 16.0;
  static const double spacing5 = 20.0;
  static const double spacing6 = 24.0;
  static const double spacing7 = 28.0;
  static const double spacing8 = 32.0;
  static const double spacing9 = 36.0;
  static const double spacing10 = 40.0;
  static const double spacing11 = 44.0;
  static const double spacing12 = 48.0;
  static const double spacing13 = 52.0;
  static const double spacing14 = 56.0;
  static const double spacing15 = 60.0;
  static const double spacing16 = 64.0;
  static const double spacing17 = 80.0;
  static const double spacing18 = 96.0;
  static const double spacing19 = 128.0;
  static const double spacing20 = 160.0;

  // ── Semantic aliases ──────────────────────────────────────────────────────
  static const double xxs = spacing1; // 4
  static const double xs = spacing2; // 8
  static const double sm = spacing3; // 12
  static const double md = spacing4; // 16
  static const double lg = spacing6; // 24
  static const double xl = spacing8; // 32
  static const double xxl = spacing12; // 48

  // ── Semantic ──────────────────────────────────────────────────────────────
  /// Default horizontal page padding (absorbs `defaultPadding`).
  static const double pagePadding = 16.0;

  /// Minimum interactive touch target size.
  static const double touchTarget = 48.0;
}
