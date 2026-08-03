import 'package:flutter/material.dart';

import '../../generated/tokens/peonia_motion.dart';

/// A lightweight tap-feedback wrapper that scales its [child] down on press.
///
/// Wrap any tappable widget with [PeoniaAnimatedTapScale] to add the standard
/// Peonia press-scale animation without opinionated styling.
///
/// When [onTap] is `null` the gesture detector is disabled and the child is
/// rendered at full scale with no interaction.
class PeoniaAnimatedTapScale extends StatefulWidget {
  const PeoniaAnimatedTapScale({
    super.key,
    required this.child,
    this.onTap,
    this.scaleFactor = 0.95,
    this.duration,
  });

  /// The widget to display and animate.
  final Widget child;

  /// Tap handler. When `null` the widget passes through with no animation.
  final VoidCallback? onTap;

  /// Scale applied while the user is pressing. Defaults to `0.95`.
  final double scaleFactor;

  /// Animation duration. Defaults to [PeoniaMotion.fast] (150 ms).
  final Duration? duration;

  @override
  State<PeoniaAnimatedTapScale> createState() => _PeoniaAnimatedTapScaleState();
}

class _PeoniaAnimatedTapScaleState extends State<PeoniaAnimatedTapScale> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: widget.onTap != null ? (_) => setState(() => _pressed = true) : null,
      onTapUp: widget.onTap != null
          ? (_) {
              setState(() => _pressed = false);
              widget.onTap!();
            }
          : null,
      onTapCancel: widget.onTap != null ? () => setState(() => _pressed = false) : null,
      child: AnimatedScale(
        scale: _pressed ? widget.scaleFactor : 1.0,
        duration: widget.duration ?? PeoniaMotion.fast,
        curve: Curves.easeOut,
        child: widget.child,
      ),
    );
  }
}
