import 'package:flutter/material.dart';

import '../../generated/tokens/peonia_radius.dart';
import '../../generated/tokens/peonia_spacing.dart';
import '../../generated/tokens/peonia_typography.dart';
import '../atoms/peonia_badge.dart';
import '../atoms/peonia_switch.dart';

/// A settings-style row that pairs a label (and optional subtitle) with a
/// [PeoniaSwitch] toggle. An optional leading icon is rendered inside a
/// tinted container whose color is driven by [PeoniaBadgeTone].
class PeoniaSwitchRow extends StatelessWidget {
  const PeoniaSwitchRow({
    super.key,
    required this.label,
    this.subtitle,
    required this.value,
    this.onChanged,
    this.icon,
    this.iconTone = PeoniaBadgeTone.neutral,
  });

  /// Primary label text.
  final String label;

  /// Optional secondary description text.
  final String? subtitle;

  /// Current toggle state.
  final bool value;

  /// Callback fired when the user changes the toggle state.
  /// When null the switch is rendered in a disabled state.
  final ValueChanged<bool>? onChanged;

  /// Optional leading icon displayed inside a tinted container.
  final IconData? icon;

  /// Semantic tone tinting the leading icon container.
  final PeoniaBadgeTone iconTone;

  @override
  Widget build(BuildContext context) {
    final Brightness brightness = Theme.of(context).brightness;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: PeoniaSpacing.xs),
      child: Row(
        children: [
          if (icon != null) ...[
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: iconTone.background(brightness),
                borderRadius: BorderRadius.circular(PeoniaRadius.md),
              ),
              child: Icon(icon, size: 20, color: iconTone.foreground(brightness)),
            ),
            const SizedBox(width: PeoniaSpacing.sm),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  label,
                  style: PeoniaTypography.bodySmall.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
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
          PeoniaSwitch(value: value, onChanged: onChanged),
        ],
      ),
    );
  }
}
