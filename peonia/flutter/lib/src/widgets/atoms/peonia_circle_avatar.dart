import 'package:flutter/material.dart';

import '../../generated/tokens/peonia_typography.dart';

/// Circular avatar showing a network image or fallback initials.
///
/// When [imageUrl] is provided the image is rendered as the background.
/// When [imageUrl] is null and [initials] is provided the initials are shown
/// centered inside the circle.  Both can be null, in which case only the
/// background color is rendered.
///
/// An optional [borderColor] + [borderWidth] pair wraps the avatar in a
/// [Container] decorated with a circular border.
class PeoniaCircleAvatar extends StatelessWidget {
  const PeoniaCircleAvatar({
    super.key,
    this.radius = 20.0,
    this.imageUrl,
    this.initials,
    this.backgroundColor,
    this.borderColor,
    this.borderWidth = 0.0,
  });

  /// Radius of the inner circle.
  final double radius;

  /// Remote image URL.  When non-null the image is used as the avatar
  /// background and [initials] are not displayed.
  final String? imageUrl;

  /// One-to-three letter abbreviation shown when [imageUrl] is null.
  final String? initials;

  /// Fill color of the circle.  Defaults to [ColorScheme.primaryContainer].
  final Color? backgroundColor;

  /// Color of the optional outer ring.  Only visible when [borderWidth] > 0.
  final Color? borderColor;

  /// Thickness of the optional outer ring.
  final double borderWidth;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colors = Theme.of(context).colorScheme;

    final Widget avatar = CircleAvatar(
      radius: radius,
      backgroundColor: backgroundColor ?? colors.primaryContainer,
      backgroundImage:
          imageUrl != null ? NetworkImage(imageUrl!) : null,
      child: imageUrl == null && initials != null
          ? Text(
              initials!.toUpperCase(),
              style: PeoniaTypography.caption.copyWith(
                color: colors.onPrimaryContainer,
                fontWeight: FontWeight.bold,
                fontSize: radius * 0.55,
              ),
            )
          : null,
    );

    if (borderColor != null && borderWidth > 0) {
      return Container(
        width: (radius + borderWidth) * 2,
        height: (radius + borderWidth) * 2,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: borderColor!, width: borderWidth),
        ),
        child: avatar,
      );
    }

    return avatar;
  }
}
