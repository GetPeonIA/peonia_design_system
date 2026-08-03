import 'package:flutter/material.dart';

import '../../generated/tokens/peonia_radius.dart';
import '../../generated/tokens/peonia_spacing.dart';
import '../../generated/tokens/peonia_typography.dart';

/// A standard modal bottom sheet following the Peonia design system.
///
/// Shows a drag handle, an optional title with divider, scrollable body
/// content, and optional action buttons stacked at the bottom.
///
/// Use [PeoniaModalBottomSheet.show] to present it imperatively.
class PeoniaModalBottomSheet extends StatelessWidget {
  const PeoniaModalBottomSheet({
    super.key,
    this.title,
    required this.child,
    this.actions,
  });

  /// Optional title rendered above the content with a divider below.
  final String? title;

  /// Main scrollable body content.
  final Widget child;

  /// Optional list of action widgets (e.g. [PeoniaButton]) stacked vertically
  /// below the content.
  final List<Widget>? actions;

  /// Presents a [PeoniaModalBottomSheet] via [showModalBottomSheet].
  static Future<T?> show<T>(
    BuildContext context, {
    String? title,
    required Widget child,
    List<Widget>? actions,
    bool isDismissible = true,
    bool enableDrag = true,
  }) =>
      showModalBottomSheet<T>(
        context: context,
        isDismissible: isDismissible,
        enableDrag: enableDrag,
        isScrollControlled: true,
        backgroundColor: Theme.of(context).colorScheme.surface,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(PeoniaRadius.sheet),
          ),
        ),
        builder: (_) => PeoniaModalBottomSheet(
          title: title,
          child: child,
          actions: actions,
        ),
      );

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;

    return SafeArea(
      top: false,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Drag handle bar
          Container(
            width: 40,
            height: 4,
            margin: const EdgeInsets.symmetric(vertical: PeoniaSpacing.sm),
            decoration: BoxDecoration(
              color: scheme.onSurface.withValues(alpha: 0.3),
              borderRadius: BorderRadius.circular(PeoniaRadius.pill),
            ),
          ),
          if (title != null) ...[
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: PeoniaSpacing.pagePadding,
                vertical: PeoniaSpacing.xs,
              ),
              child: Text(
                title!,
                style: PeoniaTypography.title,
                textAlign: TextAlign.center,
              ),
            ),
            const Divider(height: 1),
          ],
          Flexible(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(PeoniaSpacing.pagePadding),
              child: child,
            ),
          ),
          if (actions != null && actions!.isNotEmpty)
            Padding(
              padding: const EdgeInsets.fromLTRB(
                PeoniaSpacing.pagePadding,
                PeoniaSpacing.xs,
                PeoniaSpacing.pagePadding,
                PeoniaSpacing.md,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: actions!
                    .map(
                      (a) => Padding(
                        padding: const EdgeInsets.only(top: PeoniaSpacing.xs),
                        child: a,
                      ),
                    )
                    .toList(),
              ),
            ),
        ],
      ),
    );
  }
}
