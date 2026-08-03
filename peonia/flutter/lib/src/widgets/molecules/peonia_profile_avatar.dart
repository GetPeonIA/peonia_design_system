import 'package:flutter/material.dart';

import '../../generated/tokens/peonia_radius.dart';
import '../../generated/tokens/peonia_spacing.dart';
import '../../generated/tokens/peonia_typography.dart';
import '../atoms/peonia_circle_avatar.dart';

/// Extracts up to two initials from a [name] string.
///
/// - Single word → first character uppercased.
/// - Multiple words → first character of first and last word, uppercased.
String _initials(String name) {
  final parts = name.trim().split(RegExp(r'\s+'));
  if (parts.isEmpty) return '';
  if (parts.length == 1) return parts[0][0].toUpperCase();
  return (parts[0][0] + parts[parts.length - 1][0]).toUpperCase();
}

/// A molecule that combines a [PeoniaCircleAvatar] with optional name and
/// subtitle text.
///
/// When [showName] is `false` (the default) only the avatar circle is shown.
/// When [showName] is `true` the name and optional [subtitle] are laid out to
/// the right of the avatar in a compact row.
///
/// Set [onTap] to make the whole widget pressable with ink feedback.
class PeoniaProfileAvatar extends StatelessWidget {
  const PeoniaProfileAvatar({
    super.key,
    required this.name,
    this.imageUrl,
    this.size = 48.0,
    this.showName = false,
    this.subtitle,
    this.onTap,
  });

  /// Display name used to derive initials when no [imageUrl] is provided.
  final String name;

  /// Optional remote image URL forwarded to [PeoniaCircleAvatar].
  final String? imageUrl;

  /// Diameter of the avatar circle in logical pixels. Defaults to `48`.
  final double size;

  /// When `true` the name (and optional [subtitle]) are shown beside the
  /// avatar.
  final bool showName;

  /// Secondary line shown below [name] when [showName] is `true`.
  final String? subtitle;

  /// Optional tap handler. Provides ink feedback on the whole widget.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final avatar = PeoniaCircleAvatar(
      radius: size / 2,
      imageUrl: imageUrl,
      initials: _initials(name),
    );

    if (!showName) {
      return InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(size / 2),
        child: avatar,
      );
    }

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(PeoniaRadius.md),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          avatar,
          const SizedBox(width: PeoniaSpacing.xs),
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  name,
                  style: PeoniaTypography.bodySmall
                      .copyWith(fontWeight: FontWeight.w600),
                  overflow: TextOverflow.ellipsis,
                ),
                if (subtitle != null)
                  Text(
                    subtitle!,
                    style: PeoniaTypography.caption.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
