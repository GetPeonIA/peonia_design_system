import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:system_design_peonia/src/widgets/atoms/peonia_switch.dart';

void main() {
  group('PeoniaSwitch', () {
    testWidgets('renders without crash when value is true', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: PeoniaSwitch(
              value: true,
              onChanged: (_) {},
            ),
          ),
        ),
      );

      expect(find.byType(PeoniaSwitch), findsOneWidget);
      expect(find.byType(Switch), findsOneWidget);
    });

    testWidgets('renders without crash when value is false', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: PeoniaSwitch(
              value: false,
              onChanged: (_) {},
            ),
          ),
        ),
      );

      expect(find.byType(PeoniaSwitch), findsOneWidget);
      expect(find.byType(Switch), findsOneWidget);
    });

    testWidgets('null onChanged renders disabled state without crash',
        (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: PeoniaSwitch(
              value: false,
              // onChanged omitted → null → disabled
            ),
          ),
        ),
      );

      expect(find.byType(PeoniaSwitch), findsOneWidget);

      // Tapping a disabled switch should not throw.
      await tester.tap(find.byType(Switch));
      await tester.pump();
    });
  });
}
