import 'package:flutter/material.dart';

import '../../generated/tokens/peonia_radius.dart';
import '../../generated/tokens/peonia_spacing.dart';
import '../../generated/tokens/peonia_typography.dart';
import '../atoms/peonia_badge.dart';

/// List tile with a tinted leading icon container, title and optional
/// subtitle. Mirrors the alert tile pattern in the riego dashboard.
class PeoniaListTile extends StatelessWidget {
  const PeoniaListTile({
    super.key,
    required this.leading,
    required this.title,
    this.subtitle,
    this.tone = PeoniaBadgeTone.neutral,
    this.onTap,
    this.trailing,
  });

  /// Leading icon.
  final IconData leading;

  /// Main text.
  final String title;

  /// Optional secondary text.
  final String? subtitle;

  /// Semantic tone tinting the leading icon container.
  final PeoniaBadgeTone tone;

  /// Optional tap handler. Adds a trailing chevron (unless [trailing] is
  /// provided) and ink feedback.
  final VoidCallback? onTap;

  /// Optional trailing widget (e.g. a status badge or a `Switch`), shown
  /// instead of the default chevron. When null, falls back to the chevron
  /// shown whenever [onTap] is set.
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final Brightness brightness = theme.brightness;
    final Color toneColor = tone.foreground(brightness);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(PeoniaRadius.md),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: PeoniaSpacing.xs),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: tone.background(brightness),
                borderRadius: BorderRadius.circular(PeoniaRadius.md),
              ),
              child: Icon(leading, color: toneColor, size: 24),
            ),
            const SizedBox(width: PeoniaSpacing.sm),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: PeoniaTypography.bodySmall.copyWith(
                      fontWeight: FontWeight.w600,
                      color: theme.colorScheme.onSurface,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (subtitle != null)
                    Text(
                      subtitle!,
                      style: PeoniaTypography.caption.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                ],
              ),
            ),
            if (trailing != null)
              trailing!
            else if (onTap != null)
              Icon(
                Icons.chevron_right,
                color: theme.colorScheme.onSurfaceVariant,
              ),
          ],
        ),
      ),
    );
  }
}
