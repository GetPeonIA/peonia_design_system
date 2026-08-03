import 'package:flutter/material.dart';

import '../../generated/tokens/peonia_colors.dart';
import '../../generated/tokens/peonia_radius.dart';
import '../../generated/tokens/peonia_spacing.dart';
import '../../generated/tokens/peonia_typography.dart';

/// Static informational chip.
class PeoniaChip extends StatelessWidget {
  const PeoniaChip({
    super.key,
    required this.label,
    this.icon,
  });

  /// Chip text.
  final String label;

  /// Optional leading icon (14px).
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: PeoniaSpacing.sm,
        vertical: PeoniaSpacing.xs / 2,
      ),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(PeoniaRadius.pill),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 14, color: scheme.onSurfaceVariant),
            const SizedBox(width: PeoniaSpacing.xxs),
          ],
          Text(
            label,
            style: PeoniaTypography.label
                .copyWith(color: scheme.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}

/// Selectable filter chip.
class PeoniaFilterChip extends StatelessWidget {
  const PeoniaFilterChip({
    super.key,
    required this.label,
    required this.selected,
    required this.onSelected,
  });

  /// Chip text.
  final String label;

  /// Whether this chip is currently selected.
  final bool selected;

  /// Called with the new selected state when tapped.
  final ValueChanged<bool> onSelected;

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final Color primary =
        isDark ? PeoniaColors.primaryDark : PeoniaColors.primaryLight;

    return FilterChip(
      label: Text(label),
      labelStyle: PeoniaTypography.label.copyWith(
        color: selected
            ? (isDark ? PeoniaColors.black : PeoniaColors.white)
            : Theme.of(context).colorScheme.onSurface,
        fontWeight: FontWeight.w600,
      ),
      selected: selected,
      onSelected: onSelected,
      showCheckmark: false,
      selectedColor: primary,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(PeoniaRadius.pill),
      ),
    );
  }
}
