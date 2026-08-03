import 'package:flutter/material.dart';

import '../../generated/tokens/peonia_radius.dart';

/// Skeleton loading placeholder that animates a shimmer sweep across a
/// rectangular surface.
///
/// If the platform has animations disabled (via [MediaQuery.disableAnimationsOf])
/// a static surface-coloured box is shown instead.
///
/// ```dart
/// PeoniaShimmer(width: 160, height: 20)
/// PeoniaShimmer(width: 48, height: 48, radius: PeoniaRadius.pill)
/// ```
class PeoniaShimmer extends StatefulWidget {
  const PeoniaShimmer({
    super.key,
    required this.width,
    required this.height,
    this.radius = PeoniaRadius.md,
  });

  /// Width of the skeleton placeholder in logical pixels.
  final double width;

  /// Height of the skeleton placeholder in logical pixels.
  final double height;

  /// Corner radius. Defaults to [PeoniaRadius.md] (10.0).
  final double radius;

  @override
  State<PeoniaShimmer> createState() => _PeoniaShimmerState();
}

class _PeoniaShimmerState extends State<PeoniaShimmer>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );
    _animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final bool disableAnimations =
        MediaQuery.disableAnimationsOf(context);
    if (disableAnimations) {
      _controller.stop();
    } else {
      if (!_controller.isAnimating) {
        _controller.repeat();
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool disableAnimations = MediaQuery.disableAnimationsOf(context);
    final ColorScheme cs = Theme.of(context).colorScheme;
    final BorderRadius borderRadius =
        BorderRadius.circular(widget.radius);

    if (disableAnimations) {
      return Container(
        width: widget.width,
        height: widget.height,
        decoration: BoxDecoration(
          borderRadius: borderRadius,
          color: cs.surfaceContainerHighest,
        ),
      );
    }

    return AnimatedBuilder(
      animation: _animation,
      builder: (BuildContext ctx, Widget? _) {
        final double v = _animation.value;
        return Container(
          width: widget.width,
          height: widget.height,
          decoration: BoxDecoration(
            borderRadius: borderRadius,
            gradient: LinearGradient(
              begin: Alignment(-2 + v * 4, 0),
              end: Alignment(-1 + v * 4, 0),
              colors: [
                cs.surfaceContainerHighest,
                cs.surfaceContainerLow,
                cs.surfaceContainerHighest,
              ],
            ),
          ),
        );
      },
    );
  }
}
