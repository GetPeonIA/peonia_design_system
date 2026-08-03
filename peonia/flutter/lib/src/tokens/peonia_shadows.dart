import 'package:flutter/material.dart';

/// Shadow tokens for the Peonia design system.
abstract final class PeoniaShadows {
  /// Card elevation. Based on the app bar shadow (black at 25% alpha).
  static const List<BoxShadow> card = [
    BoxShadow(
      offset: Offset(0, 2),
      blurRadius: 8,
      color: Color(0x40000000), // black 25%
    ),
  ];

  /// No shadow.
  static const List<BoxShadow> none = [];
}
