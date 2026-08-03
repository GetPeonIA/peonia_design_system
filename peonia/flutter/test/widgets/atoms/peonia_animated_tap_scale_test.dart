import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:system_design_peonia/src/widgets/atoms/peonia_animated_tap_scale.dart';

Widget _wrap(Widget child) {
  return MaterialApp(
    home: Scaffold(body: Center(child: child)),
  );
}

void main() {
  group('PeoniaAnimatedTapScale', () {
    testWidgets('renders child widget', (tester) async {
      await tester.pumpWidget(
        _wrap(
          const PeoniaAnimatedTapScale(
            child: Text('tap me'),
          ),
        ),
      );
      expect(find.byType(PeoniaAnimatedTapScale), findsOneWidget);
    });

    testWidgets('child found in tree', (tester) async {
      await tester.pumpWidget(
        _wrap(
          const PeoniaAnimatedTapScale(
            child: Text('tap me'),
          ),
        ),
      );
      expect(find.text('tap me'), findsOneWidget);
    });

    testWidgets('no crash when onTap is null', (tester) async {
      await tester.pumpWidget(
        _wrap(
          const PeoniaAnimatedTapScale(
            child: Text('no-op'),
          ),
        ),
      );
      // Tapping a widget with no onTap should not throw.
      await tester.tap(find.text('no-op'), warnIfMissed: false);
      await tester.pump();
    });

    testWidgets('no crash when tapped with onTap provided', (tester) async {
      var tapped = false;
      await tester.pumpWidget(
        _wrap(
          PeoniaAnimatedTapScale(
            onTap: () => tapped = true,
            child: const Text('press'),
          ),
        ),
      );
      await tester.tap(find.text('press'));
      await tester.pump();
      expect(tapped, isTrue);
    });
  });
}
