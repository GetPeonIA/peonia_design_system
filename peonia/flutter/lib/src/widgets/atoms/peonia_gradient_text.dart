import 'package:flutter/material.dart';

import '../../generated/tokens/peonia_typography.dart';

/// A text widget that paints its characters with a [Gradient].
///
/// Uses a [ShaderMask] with [BlendMode.srcIn] so the gradient is clipped to
/// the text glyphs. The [style] color is forced to white internally — the
/// shader replaces it with the gradient; any other color would tint the result.
class PeoniaGradientText extends StatelessWidget {
  const PeoniaGradientText({
    super.key,
    required this.text,
    required this.gradient,
    this.style,
    this.textAlign,
    this.maxLines,
    this.overflow,
  });

  /// The text to display.
  final String text;

  /// Gradient painted over the text glyphs.
  final Gradient gradient;

  /// Base text style. Defaults to [PeoniaTypography.body].
  /// The color is overridden to [Colors.white] so [BlendMode.srcIn] works.
  final TextStyle? style;

  /// How the text should be aligned horizontally.
  final TextAlign? textAlign;

  /// Maximum number of lines before truncation.
  final int? maxLines;

  /// How overflow is handled when [maxLines] is exceeded.
  final TextOverflow? overflow;

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      shaderCallback: (Rect bounds) => gradient.createShader(
        Rect.fromLTWH(0, 0, bounds.width, bounds.height),
      ),
      blendMode: BlendMode.srcIn,
      child: Text(
        text,
        style: (style ?? PeoniaTypography.body).copyWith(color: Colors.white),
        textAlign: textAlign,
        maxLines: maxLines,
        overflow: overflow,
      ),
    );
  }
}
