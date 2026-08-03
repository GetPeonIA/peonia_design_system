import 'package:flutter/material.dart';

import '../../generated/tokens/peonia_spacing.dart';
import '../../generated/tokens/peonia_typography.dart';

/// Card/section header row: icon + title + optional trailing widget.
///
/// Mirrors the recurring header pattern in the riego cards
/// (icon, bold title, optional trailing chevron/badge).
class PeoniaSectionHeader extends StatelessWidget {
  const PeoniaSectionHeader({
    super.key,
    required this.icon,
    required this.title,
    this.trailing,
    this.iconColor,
  });

  /// Leading icon.
  final IconData icon;

  /// Header text.
  final String title;

  /// Optional trailing widget (chevron, badge, action).
  final Widget? trailing;

  /// Icon color. Defaults to the theme primary color.
  final Color? iconColor;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return Row(
      children: [
        Icon(icon, color: iconColor ?? theme.colorScheme.primary),
        const SizedBox(width: PeoniaSpacing.xs),
        Expanded(
          child: Text(
            title,
            style: PeoniaTypography.title
                .copyWith(color: theme.colorScheme.onSurface),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        if (trailing != null) trailing!,
      ],
    );
  }
}
