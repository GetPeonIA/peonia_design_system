import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:system_design_peonia/src/widgets/atoms/peonia_badge.dart';
import 'package:system_design_peonia/src/widgets/atoms/peonia_button.dart';
import 'package:system_design_peonia/src/widgets/molecules/peonia_alert_dialog.dart';

// ---------------------------------------------------------------------------
// Helpers
// ---------------------------------------------------------------------------

/// Wraps [child] in a minimal [MaterialApp] with a [Scaffold].
Widget _app(Widget child) => MaterialApp(home: Scaffold(body: child));

/// Opens a [PeoniaAlertDialog] via a trigger button labelled [triggerLabel].
Widget _dialogTrigger({
  required String triggerLabel,
  required String title,
  required String message,
  required String confirmLabel,
  String? cancelLabel,
  VoidCallback? onConfirm,
  VoidCallback? onCancel,
  PeoniaButtonVariant confirmVariant = PeoniaButtonVariant.primary,
  IconData? icon,
  PeoniaBadgeTone? tone,
}) {
  return _app(
    Builder(
      builder: (ctx) => TextButton(
        onPressed: () => PeoniaAlertDialog.show(
          ctx,
          title: title,
          message: message,
          confirmLabel: confirmLabel,
          cancelLabel: cancelLabel,
          onConfirm: onConfirm ?? () {},
          onCancel: onCancel,
          confirmVariant: confirmVariant,
          icon: icon,
          tone: tone,
        ),
        child: Text(triggerLabel),
      ),
    ),
  );
}

Future<void> _openDialog(WidgetTester tester, String triggerLabel) async {
  await tester.tap(find.text(triggerLabel));
  await tester.pumpAndSettle();
}

// ---------------------------------------------------------------------------
// Tests
// ---------------------------------------------------------------------------

void main() {
  group('PeoniaAlertDialog', () {
    // ── Rendering ───────────────────────────────────────────────────────────

    testWidgets('renders title text', (tester) async {
      await tester.pumpWidget(
        _dialogTrigger(
          triggerLabel: 'open',
          title: 'Delete plant?',
          message: 'This action cannot be undone.',
          confirmLabel: 'Delete',
        ),
      );

      await _openDialog(tester, 'open');

      expect(find.text('Delete plant?'), findsOneWidget);
    });

    testWidgets('renders message text', (tester) async {
      await tester.pumpWidget(
        _dialogTrigger(
          triggerLabel: 'open',
          title: 'Confirm',
          message: 'Are you sure you want to proceed?',
          confirmLabel: 'Yes',
        ),
      );

      await _openDialog(tester, 'open');

      expect(find.text('Are you sure you want to proceed?'), findsOneWidget);
    });

    testWidgets('confirm button is present', (tester) async {
      await tester.pumpWidget(
        _dialogTrigger(
          triggerLabel: 'open',
          title: 'Confirm',
          message: 'Message',
          confirmLabel: 'OK',
        ),
      );

      await _openDialog(tester, 'open');

      expect(find.text('OK'), findsOneWidget);
    });

    testWidgets('cancel button is not rendered when cancelLabel is null',
        (tester) async {
      await tester.pumpWidget(
        _dialogTrigger(
          triggerLabel: 'open',
          title: 'Confirm',
          message: 'Message',
          confirmLabel: 'OK',
        ),
      );

      await _openDialog(tester, 'open');

      // Only the confirm button should be present.
      expect(find.text('Cancel'), findsNothing);
    });

    testWidgets('cancel button renders when cancelLabel is given',
        (tester) async {
      await tester.pumpWidget(
        _dialogTrigger(
          triggerLabel: 'open',
          title: 'Remove item',
          message: 'Sure?',
          confirmLabel: 'Confirm',
          cancelLabel: 'Cancel',
        ),
      );

      await _openDialog(tester, 'open');

      expect(find.text('Cancel'), findsOneWidget);
      expect(find.text('Confirm'), findsOneWidget);
    });

    // ── Icon / tone ─────────────────────────────────────────────────────────

    testWidgets('icon is rendered when provided', (tester) async {
      await tester.pumpWidget(
        _dialogTrigger(
          triggerLabel: 'open',
          title: 'Warning',
          message: 'Something went wrong.',
          confirmLabel: 'OK',
          icon: Icons.warning_amber_rounded,
          tone: PeoniaBadgeTone.warning,
        ),
      );

      await _openDialog(tester, 'open');

      expect(find.byIcon(Icons.warning_amber_rounded), findsOneWidget);
    });

    testWidgets('no icon widget when icon is null', (tester) async {
      await tester.pumpWidget(
        _dialogTrigger(
          triggerLabel: 'open',
          title: 'Title',
          message: 'Message',
          confirmLabel: 'OK',
        ),
      );

      await _openDialog(tester, 'open');

      // The AlertDialog icon slot should be empty.
      expect(find.byType(Icon), findsNothing);
    });

    // ── Callbacks ───────────────────────────────────────────────────────────

    testWidgets('onConfirm is called when confirm button is tapped',
        (tester) async {
      var called = false;

      await tester.pumpWidget(
        _dialogTrigger(
          triggerLabel: 'open',
          title: 'Confirm',
          message: 'Message',
          confirmLabel: 'Yes',
          onConfirm: () => called = true,
        ),
      );

      await _openDialog(tester, 'open');
      await tester.tap(find.text('Yes'));
      await tester.pumpAndSettle();

      expect(called, isTrue);
    });

    testWidgets('onCancel is called when cancel button is tapped',
        (tester) async {
      var called = false;

      await tester.pumpWidget(
        _dialogTrigger(
          triggerLabel: 'open',
          title: 'Delete',
          message: 'Sure?',
          confirmLabel: 'Delete',
          cancelLabel: 'Cancel',
          onCancel: () => called = true,
        ),
      );

      await _openDialog(tester, 'open');
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();

      expect(called, isTrue);
    });

    // ── Navigation ──────────────────────────────────────────────────────────

    testWidgets('dialog is dismissed after confirm is tapped', (tester) async {
      await tester.pumpWidget(
        _dialogTrigger(
          triggerLabel: 'open',
          title: 'Confirm',
          message: 'Message',
          confirmLabel: 'OK',
        ),
      );

      await _openDialog(tester, 'open');
      expect(find.byType(PeoniaAlertDialog), findsOneWidget);

      await tester.tap(find.text('OK'));
      await tester.pumpAndSettle();

      expect(find.byType(PeoniaAlertDialog), findsNothing);
    });

    testWidgets('dialog is dismissed after cancel is tapped', (tester) async {
      await tester.pumpWidget(
        _dialogTrigger(
          triggerLabel: 'open',
          title: 'Delete',
          message: 'Sure?',
          confirmLabel: 'Delete',
          cancelLabel: 'Cancel',
        ),
      );

      await _openDialog(tester, 'open');
      expect(find.byType(PeoniaAlertDialog), findsOneWidget);

      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();

      expect(find.byType(PeoniaAlertDialog), findsNothing);
    });

    // ── Variants ────────────────────────────────────────────────────────────

    testWidgets('destructive confirmVariant does not throw', (tester) async {
      await tester.pumpWidget(
        _dialogTrigger(
          triggerLabel: 'open',
          title: 'Remove',
          message: 'This is permanent.',
          confirmLabel: 'Remove forever',
          confirmVariant: PeoniaButtonVariant.destructive,
        ),
      );

      await _openDialog(tester, 'open');

      expect(find.text('Remove forever'), findsOneWidget);
    });

    // ── Dark mode ───────────────────────────────────────────────────────────

    testWidgets('renders without errors in dark mode', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData.dark(),
          home: Scaffold(
            body: Builder(
              builder: (ctx) => TextButton(
                onPressed: () => PeoniaAlertDialog.show(
                  ctx,
                  title: 'Dark mode',
                  message: 'Check dark theme rendering.',
                  confirmLabel: 'OK',
                  onConfirm: () {},
                  icon: Icons.info_outline,
                  tone: PeoniaBadgeTone.info,
                ),
                child: const Text('open'),
              ),
            ),
          ),
        ),
      );

      await _openDialog(tester, 'open');

      expect(find.text('Dark mode'), findsOneWidget);
      expect(find.byIcon(Icons.info_outline), findsOneWidget);
    });

    // ── All tones ───────────────────────────────────────────────────────────

    for (final tone in PeoniaBadgeTone.values) {
      testWidgets('renders without errors for tone ${tone.name}',
          (tester) async {
        await tester.pumpWidget(
          _dialogTrigger(
            triggerLabel: 'open',
            title: 'Tone test',
            message: 'Testing tone ${tone.name}.',
            confirmLabel: 'OK',
            icon: Icons.circle,
            tone: tone,
          ),
        );

        await _openDialog(tester, 'open');

        expect(find.text('Tone test'), findsOneWidget);
      });
    }
  });
}
