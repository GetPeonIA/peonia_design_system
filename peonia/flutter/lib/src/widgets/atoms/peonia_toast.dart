import 'package:flutter/material.dart';

import '../../generated/tokens/peonia_radius.dart';
import '../../generated/tokens/peonia_spacing.dart';
import '../../generated/tokens/peonia_typography.dart';
import 'peonia_badge.dart';

/// Utility class that surfaces a themed [SnackBar] via [ScaffoldMessenger].
///
/// Not a widget — call [PeoniaToast.show] from any [BuildContext] that has a
/// [ScaffoldMessenger] ancestor (any descendant of [MaterialApp] or
/// [ScaffoldMessenger]).
class PeoniaToast {
  PeoniaToast._();

  /// Displays a floating snack-bar styled with the Peonia design system.
  ///
  /// - [message]  Body text shown inside the toast.
  /// - [tone]     Semantic colour role (defaults to [PeoniaBadgeTone.info]).
  /// - [icon]     Optional leading icon drawn in the tone foreground colour.
  /// - [duration] How long the toast stays visible (defaults to 3 seconds).
  static void show(
    BuildContext context, {
    required String message,
    PeoniaBadgeTone tone = PeoniaBadgeTone.info,
    IconData? icon,
    Duration duration = const Duration(seconds: 3),
  }) {
    final Brightness brightness = Theme.of(context).brightness;
    final Color fg = tone.foreground(brightness);
    // Use the standard inverseSurface so the snackbar is always readable in
    // both light and dark themes, then overlay a subtle tone tint on top.
    final Color surfaceBase = Theme.of(context).colorScheme.inverseSurface;
    // Blend tone at 15 % opacity over the surface for a subtle hint of colour.
    final Color bg = Color.alphaBlend(
      fg.withValues(alpha: 0.15),
      surfaceBase,
    );

    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(
          duration: duration,
          behavior: SnackBarBehavior.floating,
          margin: const EdgeInsets.all(PeoniaSpacing.md),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(PeoniaRadius.md),
          ),
          backgroundColor: bg,
          content: Row(
            children: [
              if (icon != null) ...[
                Icon(icon, color: fg, size: 18),
                const SizedBox(width: PeoniaSpacing.xs),
              ],
              Expanded(
                child: Text(
                  message,
                  style: PeoniaTypography.bodySmall.copyWith(color: fg),
                ),
              ),
            ],
          ),
        ),
      );
  }
}
