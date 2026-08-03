import 'package:flutter/material.dart';

import '../../generated/tokens/peonia_spacing.dart';
import '../../generated/tokens/peonia_typography.dart';

/// Vertical stat tile: icon on top, value, then label.
///
/// Mirrors the condition/stat items in the riego dashboard cards.
class PeoniaStatTile extends StatelessWidget {
  const PeoniaStatTile({
    super.key,
    required this.icon,
    required this.value,
    required this.label,
    this.color,
  });

  /// Leading icon.
  final IconData icon;

  /// Main value text (e.g. "23.5°C").
  final String value;

  /// Small descriptive label under the value.
  final String label;

  /// Icon color. Defaults to the theme primary color.
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: color ?? theme.colorScheme.primary, size: 28),
        const SizedBox(height: PeoniaSpacing.xs),
        Text(
          value,
          style: PeoniaTypography.title
              .copyWith(color: theme.colorScheme.onSurface),
        ),
        Text(
          label,
          style: PeoniaTypography.caption
              .copyWith(color: theme.colorScheme.onSurfaceVariant),
        ),
      ],
    );
  }
}
