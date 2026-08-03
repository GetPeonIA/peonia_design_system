import 'package:flutter/material.dart';

/// A molecule that renders an image with a gradient overlay and an optional
/// child widget placed on top.
///
/// By default a semi-transparent bottom-to-top black gradient is applied so
/// that text or badges remain legible over any image.
class PeoniaImageOverlay extends StatelessWidget {
  const PeoniaImageOverlay({
    super.key,
    required this.imageProvider,
    this.child,
    this.gradient,
    this.height,
    this.borderRadius,
    this.fit = BoxFit.cover,
  });

  /// The image to display as the background.
  final ImageProvider imageProvider;

  /// Optional widget rendered above the gradient layer.
  final Widget? child;

  /// Gradient painted on top of the image. Defaults to [_defaultGradient].
  final Gradient? gradient;

  /// Fixed height for the widget. When `null` the widget expands to fill its
  /// parent's constraints.
  final double? height;

  /// Clips the widget to the given [BorderRadius] when provided.
  final BorderRadius? borderRadius;

  /// How the image should be inscribed into the available space.
  /// Defaults to [BoxFit.cover].
  final BoxFit fit;

  static const _defaultGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0x00000000), Color(0xB3000000)], // transparent → 70% black
  );

  @override
  Widget build(BuildContext context) {
    Widget content = Stack(
      fit: StackFit.expand,
      children: [
        Image(image: imageProvider, fit: fit),
        DecoratedBox(
          decoration: BoxDecoration(gradient: gradient ?? _defaultGradient),
          child: const SizedBox.expand(),
        ),
        if (child != null) child!,
      ],
    );

    if (height != null) content = SizedBox(height: height, child: content);

    if (borderRadius != null) {
      return ClipRRect(borderRadius: borderRadius!, child: content);
    }
    return content;
  }
}
