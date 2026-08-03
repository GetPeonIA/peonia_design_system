import 'package:flutter/animation.dart';

/// Motion tokens for the Peonia design system.
abstract final class PeoniaMotion {
  static const Duration fast = Duration(milliseconds: 150);
  static const Duration base = Duration(milliseconds: 250);
  static const Duration slow = Duration(milliseconds: 400);

  /// Entrances, reveals.
  static const Curve easeOut = Curves.easeOut;

  /// State changes, movement within the screen.
  static const Curve easeInOut = Curves.easeInOut;
}
