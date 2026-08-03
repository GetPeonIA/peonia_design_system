import 'package:flutter/material.dart';

/// Size of a [PeoniaLoader].
enum PeoniaLoaderSize {
  small(16, 2),
  medium(24, 3),
  large(40, 4);

  const PeoniaLoaderSize(this.dimension, this.strokeWidth);

  final double dimension;
  final double strokeWidth;
}

/// Circular loading indicator.
class PeoniaLoader extends StatelessWidget {
  const PeoniaLoader({
    super.key,
    this.size = PeoniaLoaderSize.medium,
    this.color,
  });

  final PeoniaLoaderSize size;

  /// Override the indicator color (defaults to the theme primary color).
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size.dimension,
      height: size.dimension,
      child: CircularProgressIndicator(
        strokeWidth: size.strokeWidth,
        color: color,
      ),
    );
  }
}
