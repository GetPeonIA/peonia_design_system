import 'package:flutter/material.dart';

import '../../generated/tokens/peonia_colors.dart';
import '../../generated/tokens/peonia_radius.dart';
import '../../generated/tokens/peonia_spacing.dart';
import '../../generated/tokens/peonia_typography.dart';

/// Semantic tone shared by Peonia status widgets ([PeoniaBadge],
/// `PeoniaProgressBar`, `PeoniaListTile`).
enum PeoniaBadgeTone {
  neutral,
  success,
  warning,
  error,
  info,
}

/// Resolves a [PeoniaBadgeTone] to concrete colors for a given brightness.
extension PeoniaBadgeToneColors on PeoniaBadgeTone {
  /// Foreground (text / icon) color for this tone.
  Color foreground(Brightness brightness) {
    final bool isDark = brightness == Brightness.dark;
    switch (this) {
      case PeoniaBadgeTone.neutral:
        return isDark ? PeoniaColors.neutral300 : PeoniaColors.neutral500;
      case PeoniaBadgeTone.success:
        return isDark ? PeoniaColors.green400 : PeoniaColors.green500;
      case PeoniaBadgeTone.warning:
        return isDark ? PeoniaColors.orange400 : PeoniaColors.orange500;
      case PeoniaBadgeTone.error:
        return isDark ? PeoniaColors.red500 : PeoniaColors.red600;
      case PeoniaBadgeTone.info:
        return isDark ? PeoniaColors.blue400 : PeoniaColors.blue500;
    }
  }

  /// Soft background tint for this tone.
  Color background(Brightness brightness) =>
      foreground(brightness).withValues(alpha: 0.12);
}

/// Small pill-shaped status badge.
class PeoniaBadge extends StatelessWidget {
  const PeoniaBadge({
    super.key,
    required this.label,
    this.tone = PeoniaBadgeTone.neutral,
    this.icon,
  });

  /// Badge text.
  final String label;

  /// Semantic role driving the color palette.
  final PeoniaBadgeTone tone;

  /// Optional leading icon (14px).
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final Brightness brightness = Theme.of(context).brightness;
    final Color fg = tone.foreground(brightness);

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: PeoniaSpacing.sm,
        vertical: PeoniaSpacing.xxs,
      ),
      decoration: BoxDecoration(
        color: tone.background(brightness),
        borderRadius: BorderRadius.circular(PeoniaRadius.pill),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 14, color: fg),
            const SizedBox(width: PeoniaSpacing.xxs),
          ],
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: PeoniaTypography.label.copyWith(
                color: fg,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
