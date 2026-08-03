/// Corner radius tokens for the Peonia design system.
///
/// Values taken from the riego app: tooltips use 5, buttons use 10 and
/// `defaultBorderRadius` (cards) is 12.
abstract final class PeoniaRadius {
  /// Tooltips, tiny surfaces.
  static const double sm = 5.0;

  /// Buttons, inputs.
  static const double md = 10.0;

  /// Cards (former `defaultBorderRadius`).
  static const double lg = 12.0;

  /// Modal bottom sheets (top corners).
  static const double sheet = 28.0;

  /// Fully rounded (chips, badges, pills).
  static const double pill = 999.0;
}
