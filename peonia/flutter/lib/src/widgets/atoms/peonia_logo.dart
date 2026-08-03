import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../generated/tokens/peonia_colors.dart';
import '../../generated/tokens/peonia_typography.dart';

/// How the [PeoniaLogo] renders: bare bloom mark, or mark + "peonIA" wordmark.
enum PeoniaLogoVariant { mark, horizontal }

/// The peonIA brand logo — a 6-petal peony bloom (rose petals, green core)
/// optionally followed by the "peon**IA**" wordmark in Quicksand.
///
/// The bloom keeps the brand rose ([PeoniaColors.peony500]) in every theme;
/// only the wordmark ink adapts to light/dark.
class PeoniaLogo extends StatelessWidget {
  const PeoniaLogo({
    super.key,
    this.size = 40,
    this.variant = PeoniaLogoVariant.horizontal,
  });

  /// Height (and width) of the bloom mark in logical pixels. The wordmark
  /// scales relative to it.
  final double size;

  /// Mark only, or mark + wordmark.
  final PeoniaLogoVariant variant;

  @override
  Widget build(BuildContext context) {
    final Widget mark = SizedBox.square(
      dimension: size,
      child: CustomPaint(painter: _PeoniaBloomPainter()),
    );
    if (variant == PeoniaLogoVariant.mark) return mark;

    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final Color ink = isDark ? PeoniaColors.white : PeoniaColors.neutral900;
    final Color ia = isDark ? PeoniaColors.green400 : PeoniaColors.green600;
    final TextStyle base = PeoniaTypography.displayL.copyWith(
      fontSize: size * 0.9,
      fontWeight: FontWeight.w700,
      letterSpacing: -size * 0.03,
      height: 1,
    );

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        mark,
        SizedBox(width: size * 0.18),
        Text.rich(
          TextSpan(children: [
            TextSpan(text: 'peon', style: base.copyWith(color: ink)),
            TextSpan(text: 'IA', style: base.copyWith(color: ia)),
          ]),
        ),
      ],
    );
  }
}

/// Draws the minimal peony: six rose dots on a ring around a green core.
/// Geometry derived from the chosen SVG concept (96×96 reference grid).
class _PeoniaBloomPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final Offset c = size.center(Offset.zero);
    final double k = size.width / 96; // reference grid → actual
    final double ring = 34 * k, petalR = 13 * k, coreR = 14 * k;

    final Paint petal = Paint()..color = PeoniaColors.peony500;
    for (int i = 0; i < 6; i++) {
      final double a = -math.pi / 2 + i * math.pi / 3; // start at top
      canvas.drawCircle(
          c + Offset(math.cos(a), math.sin(a)) * ring, petalR, petal);
    }
    canvas.drawCircle(c, coreR, Paint()..color = PeoniaColors.green500);
  }

  @override
  bool shouldRepaint(covariant _PeoniaBloomPainter oldDelegate) => false;
}
