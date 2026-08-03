import 'package:flutter/material.dart';

import '../../generated/tokens/peonia_spacing.dart';
import '../../generated/tokens/peonia_typography.dart';

/// Centered empty-state placeholder: big icon, title, optional message and
/// optional action widget.
class PeoniaEmptyState extends StatelessWidget {
  const PeoniaEmptyState({
    super.key,
    required this.icon,
    required this.title,
    this.message,
    this.action,
  });

  /// Illustration icon.
  final IconData icon;

  /// Main text.
  final String title;

  /// Optional secondary text.
  final String? message;

  /// Optional action widget (usually a `PeoniaButton`).
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(PeoniaSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 64, color: scheme.onSurfaceVariant),
            const SizedBox(height: PeoniaSpacing.md),
            Text(
              title,
              textAlign: TextAlign.center,
              style: PeoniaTypography.title.copyWith(color: scheme.onSurface),
            ),
            if (message != null) ...[
              const SizedBox(height: PeoniaSpacing.xs),
              Text(
                message!,
                textAlign: TextAlign.center,
                style: PeoniaTypography.bodySmall
                    .copyWith(color: scheme.onSurfaceVariant),
              ),
            ],
            if (action != null) ...[
              const SizedBox(height: PeoniaSpacing.md),
              action!,
            ],
          ],
        ),
      ),
    );
  }
}
