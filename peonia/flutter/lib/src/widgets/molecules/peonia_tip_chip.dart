import 'package:flutter/material.dart';

import '../../generated/tokens/peonia_radius.dart';
import '../../generated/tokens/peonia_spacing.dart';
import '../../generated/tokens/peonia_typography.dart';
import '../atoms/peonia_badge.dart';

/// Larger, tappable chip used for tips, tags, and categories.
///
/// Compared to [PeoniaBadge] it adds a visible border, larger vertical padding,
/// tap support, and an optional [color] override that replaces the tone palette.
class PeoniaTipChip extends StatelessWidget {
  const PeoniaTipChip({
    super.key,
    required this.label,
    this.icon,
    this.tone = PeoniaBadgeTone.neutral,
    this.color,
    this.onTap,
  });

  /// Chip label text.
  final String label;

  /// Optional leading icon (14 px).
  final IconData? icon;

  /// Semantic tone that drives the color palette when [color] is not set.
  final PeoniaBadgeTone tone;

  /// When provided, overrides the tone-based foreground and background colors.
  final Color? color;

  /// Called when the chip is tapped. If null the chip is non-interactive.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final Brightness brightness = Theme.of(context).brightness;
    final Color fg = color ?? tone.foreground(brightness);
    final Color bg =
        color != null ? color!.withValues(alpha: 0.12) : tone.background(brightness);
    final Color border = fg.withValues(alpha: 0.3);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: PeoniaSpacing.sm,
          vertical: PeoniaSpacing.xs,
        ),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(PeoniaRadius.pill),
          border: Border.all(color: border, width: 1),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(icon, size: 14, color: fg),
              const SizedBox(width: PeoniaSpacing.xxs),
            ],
            Text(
              label,
              style: PeoniaTypography.label
                  .copyWith(fontWeight: FontWeight.w600, color: fg),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
