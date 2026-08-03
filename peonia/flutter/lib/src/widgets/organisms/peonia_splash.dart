import 'dart:math' as math;
import 'dart:ui' show lerpDouble;

import 'package:flutter/material.dart';

import '../../generated/tokens/peonia_colors.dart';
import '../../generated/tokens/peonia_typography.dart';

/// Full-screen animated splash: the "Gota" sequence.
///
/// A water drop falls onto the bloom's center, the impact ripple reveals the
/// six rose petals, then the "peon**IA**" wordmark fades in below. Total
/// duration ~1.5 s; [onCompleted] fires when the sequence ends so the caller
/// can navigate away.
///
/// Honors `MediaQuery.disableAnimations` by jumping straight to the final
/// frame (and still firing [onCompleted]).
class PeoniaSplash extends StatefulWidget {
  const PeoniaSplash({
    super.key,
    this.markSize = 140,
    this.backgroundColor = PeoniaColors.white,
    this.onCompleted,
  });

  /// Diameter of the bloom mark in logical pixels; wordmark scales with it.
  final double markSize;

  final Color backgroundColor;

  /// Called once when the animation finishes.
  final VoidCallback? onCompleted;

  @override
  State<PeoniaSplash> createState() => _PeoniaSplashState();
}

class _PeoniaSplashState extends State<PeoniaSplash>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1500),
  );
  bool _started = false;

  @override
  void initState() {
    super.initState();
    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) widget.onCompleted?.call();
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    if (MediaQuery.disableAnimationsOf(context)) {
      _controller.value = 1;
    } else {
      _controller.forward();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double size = widget.markSize;
    final TextStyle base = PeoniaTypography.displayL.copyWith(
      fontSize: size * 0.42,
      fontWeight: FontWeight.w700,
      letterSpacing: -size * 0.014,
      height: 1,
    );

    return ColoredBox(
      color: widget.backgroundColor,
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox.square(
              dimension: size,
              child: CustomPaint(
                painter: _GotaPainter(_controller),
              ),
            ),
            SizedBox(height: size * 0.22),
            AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                final double p = _GotaPainter.wordmark.transform(
                  _controller.value,
                );
                return Opacity(
                  opacity: p,
                  child: Transform.translate(
                    offset: Offset(0, (1 - p) * size * 0.06),
                    child: child,
                  ),
                );
              },
              child: Text.rich(
                TextSpan(children: [
                  TextSpan(
                    text: 'peon',
                    style: base.copyWith(color: PeoniaColors.neutral900),
                  ),
                  TextSpan(
                    text: 'IA',
                    style: base.copyWith(color: PeoniaColors.green600),
                  ),
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Paints the "Gota" timeline for a progress value in [0, 1]:
/// drop fall → core pop → impact ripple → petals appear (staggered).
/// Geometry uses the same 96×96 reference grid as `_PeoniaBloomPainter`.
class _GotaPainter extends CustomPainter {
  _GotaPainter(this.progress) : super(repaint: progress);

  final Animation<double> progress;

  static const Interval _drop = Interval(0, .21, curve: Curves.easeIn);
  static const Interval _core = Interval(.20, .30, curve: Curves.easeOutBack);
  static const Interval _ripple = Interval(.21, .63, curve: Curves.easeOut);
  static const Interval wordmark = Interval(.63, .90, curve: Curves.easeOut);
  static const double _petalStart = .32; // 480 ms
  static const double _petalStagger = .03; // 45 ms
  static const double _petalSpan = .20; // 300 ms

  @override
  void paint(Canvas canvas, Size size) {
    final double t = progress.value;
    final Offset c = size.center(Offset.zero);
    final double k = size.width / 96;
    final double ring = 34 * k, petalR = 13 * k, coreR = 14 * k;

    final double ripple = _ripple.transform(t);
    if (ripple > 0 && ripple < 1) {
      canvas.drawCircle(
        c,
        lerpDouble(coreR, 62 * k, ripple)!,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 3 * k
          ..color = PeoniaColors.green500
              .withValues(alpha: .55 * (1 - ripple)),
      );
    }

    for (int i = 0; i < 6; i++) {
      final double start = _petalStart + i * _petalStagger;
      final double raw = ((t - start) / _petalSpan).clamp(0.0, 1.0);
      if (raw == 0) continue;
      final double p = Curves.easeOutBack.transform(raw);
      final double a = -math.pi / 2 + i * math.pi / 3; // start at top
      canvas.drawCircle(
        c + Offset(math.cos(a), math.sin(a)) * ring,
        petalR * (.35 + .65 * p),
        Paint()
          ..color = PeoniaColors.peony500.withValues(alpha: raw),
      );
    }

    final double core = _core.transform(t);
    if (core > 0) {
      canvas.drawCircle(
        c,
        coreR * core,
        Paint()..color = PeoniaColors.green500,
      );
    }

    final double drop = _drop.transform(t);
    if (t < _drop.end) {
      final double y = c.dy - 78 * k * (1 - drop);
      final double alpha = drop > .85 ? (1 - drop) / .15 : 1;
      canvas.drawCircle(
        Offset(c.dx, y),
        7 * k,
        Paint()..color = PeoniaColors.blue400.withValues(alpha: alpha),
      );
    }
  }

  @override
  bool shouldRepaint(covariant _GotaPainter oldDelegate) =>
      oldDelegate.progress != progress;
}
