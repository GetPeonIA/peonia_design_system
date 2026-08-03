import 'package:flutter/material.dart';

import '../../generated/tokens/peonia_radius.dart';
import '../../generated/tokens/peonia_typography.dart';
import '../atoms/peonia_badge.dart';
import '../atoms/peonia_button.dart';

/// A modal confirmation / alert dialog for the Peonia design system.
///
/// Renders a standard [AlertDialog] with a centred title, message body, and
/// one or two [PeoniaButton] actions.  An optional leading [icon] is tinted
/// with the resolved [tone] foreground color.
///
/// Prefer the static [PeoniaAlertDialog.show] helper to push the dialog onto
/// the navigator rather than constructing the widget directly.
class PeoniaAlertDialog extends StatelessWidget {
  const PeoniaAlertDialog({
    super.key,
    required this.title,
    required this.message,
    required this.confirmLabel,
    this.cancelLabel,
    required this.onConfirm,
    this.onCancel,
    this.confirmVariant = PeoniaButtonVariant.primary,
    this.icon,
    this.tone,
  });

  /// Title text, displayed centred in bold.
  final String title;

  /// Explanatory message below the title.
  final String message;

  /// Label for the confirm action button.
  final String confirmLabel;

  /// Label for the optional cancel action button.
  ///
  /// When `null` no cancel button is rendered.
  final String? cancelLabel;

  /// Called when the user taps the confirm button (before the dialog pops).
  final VoidCallback onConfirm;

  /// Called when the user taps the cancel button (before the dialog pops).
  ///
  /// May be `null` even when [cancelLabel] is provided.
  final VoidCallback? onCancel;

  /// Visual variant of the confirm button. Defaults to [PeoniaButtonVariant.primary].
  final PeoniaButtonVariant confirmVariant;

  /// Optional icon shown above the title. Tinted with the [tone] color.
  final IconData? icon;

  /// Semantic tone used to tint [icon]. Has no effect when [icon] is `null`.
  final PeoniaBadgeTone? tone;

  // ---------------------------------------------------------------------------
  // Static helper
  // ---------------------------------------------------------------------------

  /// Pushes a [PeoniaAlertDialog] onto the navigator and returns `true` when
  /// confirmed, `false` when cancelled, or `null` when dismissed by tapping
  /// outside.
  static Future<bool?> show(
    BuildContext context, {
    required String title,
    required String message,
    required String confirmLabel,
    String? cancelLabel,
    required VoidCallback onConfirm,
    VoidCallback? onCancel,
    PeoniaButtonVariant confirmVariant = PeoniaButtonVariant.primary,
    IconData? icon,
    PeoniaBadgeTone? tone,
  }) =>
      showDialog<bool>(
        context: context,
        builder: (_) => PeoniaAlertDialog(
          title: title,
          message: message,
          confirmLabel: confirmLabel,
          cancelLabel: cancelLabel,
          onConfirm: onConfirm,
          onCancel: onCancel,
          confirmVariant: confirmVariant,
          icon: icon,
          tone: tone,
        ),
      );

  // ---------------------------------------------------------------------------
  // Build
  // ---------------------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    final Brightness brightness = Theme.of(context).brightness;

    return AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(PeoniaRadius.lg),
      ),
      icon: icon != null
          ? Icon(icon, size: 40, color: tone?.foreground(brightness))
          : null,
      title: Text(
        title,
        style: PeoniaTypography.title,
        textAlign: TextAlign.center,
      ),
      content: Text(
        message,
        style: PeoniaTypography.bodySmall.copyWith(
          color: Theme.of(context).colorScheme.onSurfaceVariant,
        ),
        textAlign: TextAlign.center,
      ),
      actionsAlignment: MainAxisAlignment.center,
      actionsOverflowAlignment: OverflowBarAlignment.center,
      actions: [
        if (cancelLabel != null)
          PeoniaButton(
            label: cancelLabel!,
            variant: PeoniaButtonVariant.ghost,
            onPressed: () {
              onCancel?.call();
              Navigator.of(context).pop(false);
            },
          ),
        PeoniaButton(
          label: confirmLabel,
          variant: confirmVariant,
          onPressed: () {
            onConfirm();
            Navigator.of(context).pop(true);
          },
        ),
      ],
    );
  }
}
