import 'package:flutter/material.dart';

import '../../tokens/peonia_colors.dart';
import '../../tokens/peonia_radius.dart';
import '../../tokens/peonia_spacing.dart';

/// Visual style of a [PeoniaIconButton].
enum PeoniaIconButtonStyle { filled, outlined, ghost }

/// Icon-only button for the Peonia design system.
class PeoniaIconButton extends StatelessWidget {
  const PeoniaIconButton({
    super.key,
    required this.icon,
    required this.onPressed,
    this.tooltip,
    this.style = PeoniaIconButtonStyle.ghost,
    this.size = PeoniaSpacing.touchTarget,
  });

  /// Icon to render.
  final IconData icon;

  /// Tap handler. `null` disables the button.
  final VoidCallback? onPressed;

  /// Localized action label for screen readers and long presses.
  final String? tooltip;

  /// Visual style.
  final PeoniaIconButtonStyle style;

  /// Side length of the (square) button. Defaults to the touch target (48).
  final double size;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final Color primary = isDark
        ? PeoniaColors.primaryDark
        : PeoniaColors.primaryLight;

    final Color foreground;
    final Color background;
    final BorderSide? border;
    switch (style) {
      case PeoniaIconButtonStyle.filled:
        foreground = scheme.onPrimary;
        background = primary;
        border = null;
      case PeoniaIconButtonStyle.outlined:
        foreground = primary;
        background = Colors.transparent;
        border = BorderSide(color: primary);
      case PeoniaIconButtonStyle.ghost:
        foreground = primary;
        background = Colors.transparent;
        border = null;
    }

    return IconButton(
      tooltip: tooltip,
      onPressed: onPressed,
      icon: Icon(icon),
      iconSize: size * 0.5,
      style: IconButton.styleFrom(
        foregroundColor: foreground,
        backgroundColor: background,
        side: border,
        minimumSize: Size(size, size),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(PeoniaRadius.md),
        ),
      ),
    );
  }
}
