import 'package:flutter/material.dart';

import '../../generated/tokens/peonia_spacing.dart';
import '../../generated/tokens/peonia_typography.dart';
import '../atoms/peonia_badge.dart';
import '../atoms/peonia_button.dart';

/// Centered error placeholder with a retry button.
///
/// [retryLabel] is required because the design system carries no hardcoded
/// copy — all user-facing strings come from the app.
class PeoniaErrorState extends StatelessWidget {
  const PeoniaErrorState({
    super.key,
    required this.message,
    required this.onRetry,
    required this.retryLabel,
  });

  /// Error description.
  final String message;

  /// Called when the retry button is tapped.
  final VoidCallback onRetry;

  /// Retry button text.
  final String retryLabel;

  @override
  Widget build(BuildContext context) {
    final Brightness brightness = Theme.of(context).brightness;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(PeoniaSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.error_outline,
              size: 48,
              color: PeoniaBadgeTone.error.foreground(brightness),
            ),
            const SizedBox(height: PeoniaSpacing.md),
            Text(
              message,
              textAlign: TextAlign.center,
              style: PeoniaTypography.bodySmall.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: PeoniaSpacing.md),
            PeoniaButton(
              label: retryLabel,
              icon: Icons.refresh,
              variant: PeoniaButtonVariant.secondary,
              onPressed: onRetry,
            ),
          ],
        ),
      ),
    );
  }
}
