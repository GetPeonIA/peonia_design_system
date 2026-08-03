import 'package:flutter/material.dart';

import '../../generated/tokens/peonia_radius.dart';
import '../../generated/tokens/peonia_spacing.dart';

/// General-purpose surface card for the Peonia design system.
///
/// Uses the theme's card color by default (light/dark aware) and becomes
/// pressable with an [InkWell] when [onTap] is provided.
class PeoniaCard extends StatelessWidget {
  const PeoniaCard({
    super.key,
    required this.child,
    this.onTap,
    this.padding = const EdgeInsets.all(PeoniaSpacing.md),
    this.radius = PeoniaRadius.lg,
    this.color,
  });

  /// Card content.
  final Widget child;

  /// Optional tap handler. When provided the card shows ink feedback.
  final VoidCallback? onTap;

  /// Content padding. Defaults to `EdgeInsets.all(PeoniaSpacing.md)`.
  final EdgeInsetsGeometry padding;

  /// Corner radius. Defaults to [PeoniaRadius.lg].
  final double radius;

  /// Surface color. Defaults to `Theme.of(context).cardColor`.
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final BorderRadius borderRadius = BorderRadius.circular(radius);
    final Widget content = Padding(padding: padding, child: child);

    return Material(
      color: color ?? Theme.of(context).cardColor,
      borderRadius: borderRadius,
      clipBehavior: Clip.antiAlias,
      child: onTap == null
          ? content
          : InkWell(
              onTap: onTap,
              borderRadius: borderRadius,
              child: content,
            ),
    );
  }
}
