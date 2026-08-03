import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:system_design_peonia/src/widgets/molecules/peonia_step_progress_indicator.dart';

void main() {
  group('PeoniaStepProgressIndicator', () {
    testWidgets('renders 3 steps without crash', (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: PeoniaStepProgressIndicator(
              steps: 3,
              currentStep: 0,
            ),
          ),
        ),
      );

      expect(find.byType(PeoniaStepProgressIndicator), findsOneWidget);
    });

    testWidgets('finds step dot widgets (Container circles) in tree',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: PeoniaStepProgressIndicator(
              steps: 3,
              currentStep: 1,
            ),
          ),
        ),
      );

      // There should be Container widgets inside the indicator (dots + connectors).
      final Finder containers = find.descendant(
        of: find.byType(PeoniaStepProgressIndicator),
        matching: find.byType(Container),
      );
      expect(containers, findsWidgets);

      // 3 steps → 2 connectors → at least 5 Containers in total.
      expect(tester.widgetList(containers).length, greaterThanOrEqualTo(5));
    });

    testWidgets('currentStep=1 shows check icon on first step',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: PeoniaStepProgressIndicator(
              steps: 3,
              currentStep: 1,
            ),
          ),
        ),
      );

      // The first step (index 0 < currentStep 1) is completed → check icon.
      expect(find.byIcon(Icons.check), findsOneWidget);
    });

    testWidgets('with labels shows label text', (WidgetTester tester) async {
      const List<String> labels = ['One', 'Two', 'Three'];

      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: PeoniaStepProgressIndicator(
              steps: 3,
              currentStep: 1,
              labels: labels,
            ),
          ),
        ),
      );

      for (final String label in labels) {
        expect(find.text(label), findsOneWidget);
      }
    });

    testWidgets('steps=1 renders single dot with no connectors',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: PeoniaStepProgressIndicator(
              steps: 1,
              currentStep: 0,
            ),
          ),
        ),
      );

      expect(find.byType(PeoniaStepProgressIndicator), findsOneWidget);

      // steps=1 → itemCount = 1*2-1 = 1 → only a single dot, no Expanded connectors.
      expect(find.byType(Expanded), findsNothing);
    });
  });
}
