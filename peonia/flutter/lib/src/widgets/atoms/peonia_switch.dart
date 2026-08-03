import 'package:flutter/material.dart';

import '../../generated/tokens/peonia_colors.dart';

/// A thin wrapper over [Switch] styled to the Peonia design system.
///
/// A `null` [onChanged] renders the disabled state.
/// Label composition is handled by PeoniaSwitchRow (molecule).
class PeoniaSwitch extends StatelessWidget {
  const PeoniaSwitch({
    super.key,
    required this.value,
    this.onChanged,
  });

  /// Current toggle state.
  final bool value;

  /// Called when the user flips the switch. `null` disables the switch.
  final ValueChanged<bool>? onChanged;

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final Color activeColor =
        isDark ? PeoniaColors.green400 : PeoniaColors.green500;

    return Switch(
      value: value,
      onChanged: onChanged,
      activeColor: activeColor,
      activeTrackColor: activeColor.withValues(alpha: 0.3),
    );
  }
}
