import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:system_design_peonia/src/widgets/atoms/peonia_badge.dart';
import 'package:system_design_peonia/src/widgets/atoms/peonia_health_ring.dart';

void main() {
  group('PeoniaHealthRing', () {
    testWidgets('renders with value 0.5', (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(body: Center(child: PeoniaHealthRing(value: 0.5))),
        ),
      );

      expect(find.byType(PeoniaHealthRing), findsOneWidget);
      // CustomPaint is nested inside PeoniaHealthRing
      expect(
        find.descendant(
          of: find.byType(PeoniaHealthRing),
          matching: find.byType(CustomPaint),
        ),
        findsOneWidget,
      );
    });

    testWidgets(
      'exposes the localized name and bounded score to screen readers',
      (tester) async {
        await tester.pumpWidget(
          const MaterialApp(
            home: PeoniaHealthRing(
              value: 1.2,
              semanticLabel: 'Salud',
              child: Text('100 / 100'),
            ),
          ),
        );

        final node = tester.getSemantics(find.bySemanticsLabel('Salud'));
        expect(node.value, '100%');
      },
    );

    testWidgets('renders child in center', (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: Center(
              child: PeoniaHealthRing(value: 0.75, child: Text('42%')),
            ),
          ),
        ),
      );

      expect(find.text('42%'), findsOneWidget);
    });

    testWidgets('value > 1.0 does not crash (clamped)', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(body: Center(child: PeoniaHealthRing(value: 2.5))),
        ),
      );

      // Should render without throwing.
      expect(find.byType(PeoniaHealthRing), findsOneWidget);
    });

    testWidgets('value < 0.0 does not crash (clamped)', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(body: Center(child: PeoniaHealthRing(value: -0.5))),
        ),
      );

      expect(find.byType(PeoniaHealthRing), findsOneWidget);
    });

    testWidgets('renders with success tone', (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: Center(
              child: PeoniaHealthRing(
                value: 0.8,
                tone: PeoniaBadgeTone.success,
              ),
            ),
          ),
        ),
      );

      final ring = tester.widget<PeoniaHealthRing>(
        find.byType(PeoniaHealthRing),
      );
      expect(ring.tone, PeoniaBadgeTone.success);
    });

    testWidgets('renders with error tone', (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: Center(
              child: PeoniaHealthRing(value: 0.2, tone: PeoniaBadgeTone.error),
            ),
          ),
        ),
      );

      final ring = tester.widget<PeoniaHealthRing>(
        find.byType(PeoniaHealthRing),
      );
      expect(ring.tone, PeoniaBadgeTone.error);
    });

    testWidgets('default size is 80', (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(body: Center(child: PeoniaHealthRing(value: 0.5))),
        ),
      );

      final box = tester.getSize(find.byType(PeoniaHealthRing));
      expect(box.width, 80.0);
      expect(box.height, 80.0);
    });

    testWidgets('custom size is applied', (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: Center(child: PeoniaHealthRing(value: 0.5, size: 120)),
          ),
        ),
      );

      final box = tester.getSize(find.byType(PeoniaHealthRing));
      expect(box.width, 120.0);
      expect(box.height, 120.0);
    });

    testWidgets('renders in dark mode without error', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData.dark(),
          home: const Scaffold(
            body: Center(
              child: PeoniaHealthRing(value: 0.6, tone: PeoniaBadgeTone.info),
            ),
          ),
        ),
      );

      expect(find.byType(PeoniaHealthRing), findsOneWidget);
    });
  });
}
