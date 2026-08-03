import 'package:flutter/material.dart';

import '../../generated/tokens/peonia_spacing.dart';
import '../atoms/peonia_chip.dart';

/// A selectable item for [PeoniaFilterChipGroup].
class PeoniaFilterItem {
  const PeoniaFilterItem({required this.key, required this.label});

  /// Stable identifier reported through `onSelected`.
  final String key;

  /// Visible chip text.
  final String label;
}

/// Horizontally scrolling group of filter chips with single selection.
///
/// When [allLabel] is provided, a leading "all" chip is shown that is
/// selected while [selectedKey] is null. Tapping the selected chip clears
/// the selection (reports `null`).
class PeoniaFilterChipGroup extends StatelessWidget {
  const PeoniaFilterChipGroup({
    super.key,
    required this.items,
    required this.onSelected,
    this.selectedKey,
    this.allLabel,
  });

  /// Chips to display.
  final List<PeoniaFilterItem> items;

  /// Called with the tapped item key, or `null` when the selection clears
  /// (the "all" chip or the currently selected chip was tapped).
  final ValueChanged<String?> onSelected;

  /// Key of the currently selected item, or `null` for no selection.
  final String? selectedKey;

  /// Optional label for a leading "all" chip.
  final String? allLabel;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding:
          const EdgeInsets.symmetric(horizontal: PeoniaSpacing.pagePadding),
      child: Row(
        children: [
          if (allLabel != null)
            Padding(
              padding: const EdgeInsets.only(right: PeoniaSpacing.xs),
              child: PeoniaFilterChip(
                label: allLabel!,
                selected: selectedKey == null,
                onSelected: (_) => onSelected(null),
              ),
            ),
          ...items.map(
            (item) => Padding(
              padding: const EdgeInsets.only(right: PeoniaSpacing.xs),
              child: PeoniaFilterChip(
                label: item.label,
                selected: selectedKey == item.key,
                onSelected: (_) =>
                    onSelected(selectedKey == item.key ? null : item.key),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
