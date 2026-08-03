import 'package:flutter/material.dart';

import '../../generated/tokens/peonia_spacing.dart';
import '../../generated/tokens/peonia_typography.dart';

/// Horizontal info row: icon + label on the left, value (+ trailing) on the
/// right. Mirrors the `_InfoRow` pattern in the riego watering card.
class PeoniaInfoRow extends StatelessWidget {
  const PeoniaInfoRow({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
    this.valueColor,
    this.trailing,
  });

  /// Leading icon (18px).
  final IconData icon;

  /// Left-hand label.
  final String label;

  /// Right-hand value.
  final String value;

  /// Optional emphasis color for [value]. Defaults to `onSurface`.
  final Color? valueColor;

  /// Optional widget after the value.
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;

    return Row(
      children: [
        Icon(icon, size: 18, color: scheme.onSurfaceVariant),
        const SizedBox(width: PeoniaSpacing.xs),
        Text(
          label,
          style:
              PeoniaTypography.bodySmall.copyWith(color: scheme.onSurfaceVariant),
        ),
        const Spacer(),
        Flexible(
          child: Text(
            value,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.end,
            style: PeoniaTypography.bodySmall.copyWith(
              fontWeight: FontWeight.w500,
              color: valueColor ?? scheme.onSurface,
            ),
          ),
        ),
        if (trailing != null) ...[
          const SizedBox(width: PeoniaSpacing.xs),
          trailing!,
        ],
      ],
    );
  }
}
