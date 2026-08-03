import 'package:flutter/material.dart';

import '../../generated/tokens/peonia_colors.dart';
import '../../generated/tokens/peonia_radius.dart';
import '../../generated/tokens/peonia_spacing.dart';
import '../../generated/tokens/peonia_typography.dart';
import 'peonia_loader.dart';

/// Visual variant of a [PeoniaButton].
enum PeoniaButtonVariant {
  /// Filled with the theme primary color.
  primary,

  /// Outlined with the theme primary color.
  secondary,

  /// Text-only, no border.
  ghost,

  /// Filled with the error color for destructive actions.
  destructive,
}

/// Standard button for the Peonia design system.
///
/// A `null` [onPressed] renders the disabled state. When [isLoading] is true
/// a small spinner replaces the label and taps are ignored.
class PeoniaButton extends StatelessWidget {
  const PeoniaButton({
    super.key,
    required this.label,
    this.onPressed,
    this.variant = PeoniaButtonVariant.primary,
    this.icon,
    this.isLoading = false,
    this.expanded = false,
  });

  /// Button text.
  final String label;

  /// Tap handler. `null` disables the button.
  final VoidCallback? onPressed;

  /// Visual variant.
  final PeoniaButtonVariant variant;

  /// Optional leading icon.
  final IconData? icon;

  /// When true a spinner replaces the label and taps are ignored.
  final bool isLoading;

  /// When true the button stretches to the available width.
  final bool expanded;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;

    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final Color primary =
        isDark ? PeoniaColors.primaryDark : PeoniaColors.primaryLight;
    final Color destructive =
        isDark ? PeoniaColors.red500 : PeoniaColors.red600;

    final Color foreground;
    final Color background;
    final BorderSide? border;
    switch (variant) {
      case PeoniaButtonVariant.primary:
        foreground = scheme.onPrimary;
        background = primary;
        border = null;
      case PeoniaButtonVariant.secondary:
        foreground = primary;
        background = Colors.transparent;
        border = BorderSide(color: primary);
      case PeoniaButtonVariant.ghost:
        foreground = primary;
        background = Colors.transparent;
        border = null;
      case PeoniaButtonVariant.destructive:
        foreground = scheme.onError;
        background = destructive;
        border = null;
    }

    final VoidCallback? effectiveOnPressed = isLoading ? null : onPressed;

    final Widget child = isLoading
        ? PeoniaLoader(size: PeoniaLoaderSize.small, color: foreground)
        : Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[
                Icon(icon, size: 18),
                const SizedBox(width: PeoniaSpacing.xs),
              ],
              Text(label),
            ],
          );

    final ButtonStyle style = ButtonStyle(
      minimumSize: const WidgetStatePropertyAll(
        Size(PeoniaSpacing.touchTarget, PeoniaSpacing.touchTarget),
      ),
      padding: const WidgetStatePropertyAll(
        EdgeInsets.symmetric(horizontal: PeoniaSpacing.md),
      ),
      textStyle: WidgetStatePropertyAll(PeoniaTypography.titleSmall),
      foregroundColor: WidgetStateProperty.resolveWith(
        (states) => states.contains(WidgetState.disabled) && !isLoading
            ? scheme.onSurface.withValues(alpha: 0.38)
            : foreground,
      ),
      backgroundColor: WidgetStateProperty.resolveWith(
        (states) {
          if (background == Colors.transparent) return Colors.transparent;
          if (states.contains(WidgetState.disabled) && !isLoading) {
            return scheme.onSurface.withValues(alpha: 0.12);
          }
          return background;
        },
      ),
      side: border == null ? null : WidgetStatePropertyAll(border),
      shape: WidgetStatePropertyAll(
        RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(PeoniaRadius.md),
        ),
      ),
      elevation: const WidgetStatePropertyAll(0),
    );

    final Widget button = TextButton(
      onPressed: effectiveOnPressed,
      style: style,
      child: child,
    );

    return expanded ? SizedBox(width: double.infinity, child: button) : button;
  }
}
