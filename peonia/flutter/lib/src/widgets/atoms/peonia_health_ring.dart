import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'peonia_badge.dart';

/// Circular progress ring that maps a [PeoniaBadgeTone] to its foreground
/// color and draws a full-circle track behind the progress arc.
class PeoniaHealthRing extends StatelessWidget {
  const PeoniaHealthRing({
    super.key,
    required this.value,
    this.size = 80.0,
    this.strokeWidth = 8.0,
    this.tone = PeoniaBadgeTone.success,
    this.child,
    this.semanticLabel,
  });

  /// Progress from 0.0 to 1.0. Values outside this range are clamped.
  final double value;

  /// Outer diameter of the ring in logical pixels.
  final double size;

  /// Stroke width of both the track and the progress arc.
  final double strokeWidth;

  /// Semantic tone that drives the arc color.
  final PeoniaBadgeTone tone;

  /// A localized name for the score. Replaces the visual center content
  /// in the accessibility tree when supplied.
  final String? semanticLabel;

  /// Optional widget rendered at the center of the ring.
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    final Brightness brightness = Theme.of(context).brightness;
    final ring = SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          CustomPaint(
            size: Size(size, size),
            painter: _PeoniaHealthRingPainter(
              value: value,
              foregroundColor: tone.foreground(brightness),
              backgroundColor: Theme.of(
                context,
              ).colorScheme.surfaceContainerHighest,
              strokeWidth: strokeWidth,
            ),
          ),
          ?child,
        ],
      ),
    );
    if (semanticLabel == null && child != null) return ring;
    return Semantics(
      label: semanticLabel,
      value: '${(value.clamp(0.0, 1.0) * 100).round()}%',
      excludeSemantics: true,
      child: ring,
    );
  }
}

class _PeoniaHealthRingPainter extends CustomPainter {
  _PeoniaHealthRingPainter({
    required this.value,
    required this.foregroundColor,
    required this.backgroundColor,
    required this.strokeWidth,
  });

  final double value;
  final Color foregroundColor;
  final Color backgroundColor;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final Offset center = Offset(size.width / 2, size.height / 2);
    final double radius = (size.width - strokeWidth) / 2;
    final Paint paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    // Background track (full circle).
    paint.color = backgroundColor;
    canvas.drawCircle(center, radius, paint);

    // Foreground arc.
    paint.color = foregroundColor;
    final double sweepAngle = value.clamp(0.0, 1.0) * 2 * math.pi;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2, // start at the top
      sweepAngle,
      false,
      paint,
    );
  }

  @override
  bool shouldRepaint(_PeoniaHealthRingPainter old) =>
      old.value != value || old.foregroundColor != foregroundColor;
}
