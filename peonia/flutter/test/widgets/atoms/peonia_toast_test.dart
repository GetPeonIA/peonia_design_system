import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:system_design_peonia/src/widgets/atoms/peonia_badge.dart';
import 'package:system_design_peonia/src/widgets/atoms/peonia_toast.dart';

/// Wraps [child] in a minimal [MaterialApp] with a [Scaffold].
Widget _app(Widget child) => MaterialApp(home: Scaffold(body: child));

/// Taps the button labelled [label] and pumps one frame.
Future<void> _tap(WidgetTester tester, String label) async {
  await tester.tap(find.text(label));
  await tester.pump();
}

void main() {
  group('PeoniaToast', () {
    testWidgets('show() displays the message text', (tester) async {
      await tester.pumpWidget(
        _app(
          Builder(
            builder: (ctx) => TextButton(
              onPressed: () => PeoniaToast.show(ctx, message: 'Hello toast'),
              child: const Text('tap'),
            ),
          ),
        ),
      );

      await _tap(tester, 'tap');

      expect(find.text('Hello toast'), findsOneWidget);
    });

    testWidgets('show() does not throw without an icon', (tester) async {
      await tester.pumpWidget(
        _app(
          Builder(
            builder: (ctx) => TextButton(
              onPressed: () => PeoniaToast.show(ctx, message: 'No icon'),
              child: const Text('tap'),
            ),
          ),
        ),
      );

      await _tap(tester, 'tap');
      expect(find.text('No icon'), findsOneWidget);
    });

    testWidgets('show() renders an icon when provided', (tester) async {
      await tester.pumpWidget(
        _app(
          Builder(
            builder: (ctx) => TextButton(
              onPressed: () => PeoniaToast.show(
                ctx,
                message: 'With icon',
                icon: Icons.check_circle,
              ),
              child: const Text('tap'),
            ),
          ),
        ),
      );

      await _tap(tester, 'tap');

      expect(find.byIcon(Icons.check_circle), findsOneWidget);
      expect(find.text('With icon'), findsOneWidget);
    });

    testWidgets('clearSnackBars is called — only one toast visible',
        (tester) async {
      late BuildContext savedCtx;

      await tester.pumpWidget(
        _app(
          Builder(
            builder: (ctx) {
              savedCtx = ctx;
              return TextButton(
                onPressed: () {
                  PeoniaToast.show(savedCtx, message: 'First');
                  PeoniaToast.show(savedCtx, message: 'Second');
                },
                child: const Text('tap'),
              );
            },
          ),
        ),
      );

      await _tap(tester, 'tap');

      // Only the second toast should remain because clearSnackBars() is called.
      expect(find.text('First'), findsNothing);
      expect(find.text('Second'), findsOneWidget);
    });

    // ── Tone variants ──────────────────────────────────────────────────────

    for (final tone in PeoniaBadgeTone.values) {
      testWidgets('show() does not throw for tone ${tone.name}',
          (tester) async {
        await tester.pumpWidget(
          _app(
            Builder(
              builder: (ctx) => TextButton(
                onPressed: () => PeoniaToast.show(
                  ctx,
                  message: 'Tone ${tone.name}',
                  tone: tone,
                  icon: Icons.info_outline,
                ),
                child: Text('tap-${tone.name}'),
              ),
            ),
          ),
        );

        await _tap(tester, 'tap-${tone.name}');
        expect(find.text('Tone ${tone.name}'), findsOneWidget);
      });
    }

    // ── Dark mode ─────────────────────────────────────────────────────────

    testWidgets('show() does not throw in dark mode', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData.dark(),
          home: Scaffold(
            body: Builder(
              builder: (ctx) => TextButton(
                onPressed: () => PeoniaToast.show(
                  ctx,
                  message: 'Dark toast',
                  tone: PeoniaBadgeTone.success,
                ),
                child: const Text('tap'),
              ),
            ),
          ),
        ),
      );

      await _tap(tester, 'tap');
      expect(find.text('Dark toast'), findsOneWidget);
    });

    // ── Custom duration ───────────────────────────────────────────────────

    testWidgets('toast disappears after custom duration', (tester) async {
      await tester.pumpWidget(
        _app(
          Builder(
            builder: (ctx) => TextButton(
              onPressed: () => PeoniaToast.show(
                ctx,
                message: 'Short',
                duration: const Duration(milliseconds: 200),
              ),
              child: const Text('tap'),
            ),
          ),
        ),
      );

      await _tap(tester, 'tap');
      expect(find.text('Short'), findsOneWidget);

      // Advance past the duration and let the exit animation complete.
      await tester.pump(const Duration(milliseconds: 200)); // duration elapses
      await tester.pumpAndSettle(); // exit animation completes

      expect(find.text('Short'), findsNothing);
    });
  });
}
