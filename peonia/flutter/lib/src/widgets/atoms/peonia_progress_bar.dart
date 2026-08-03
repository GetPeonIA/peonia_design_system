import 'package:flutter/material.dart';

import '../../generated/tokens/peonia_radius.dart';
import 'peonia_badge.dart';

/// Linear progress bar with a semantic tone.
class PeoniaProgressBar extends StatelessWidget {
  const PeoniaProgressBar({
    super.key,
    required this.value,
    this.tone = PeoniaBadgeTone.success,
  });

  /// Progress from 0.0 to 1.0. Clamped.
  final double value;

  /// Semantic tone driving the fill color.
  final PeoniaBadgeTone tone;

  @override
  Widget build(BuildContext context) {
    final Brightness brightness = Theme.of(context).brightness;

    return ClipRRect(
      borderRadius: BorderRadius.circular(PeoniaRadius.sm),
      child: LinearProgressIndicator(
        value: value.clamp(0.0, 1.0),
        minHeight: 8,
        backgroundColor: Theme.of(context).colorScheme.surfaceContainerHighest,
        valueColor: AlwaysStoppedAnimation(tone.foreground(brightness)),
      ),
    );
  }
}
