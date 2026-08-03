import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:system_design_peonia/src/widgets/atoms/peonia_badge.dart';
import 'package:system_design_peonia/src/widgets/molecules/peonia_tip_chip.dart';

void main() {
  group('PeoniaTipChip', () {
    testWidgets('renders label', (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: PeoniaTipChip(label: 'Tip'),
          ),
        ),
      );

      expect(find.text('Tip'), findsOneWidget);
    });

    testWidgets('renders icon when provided', (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: PeoniaTipChip(
              label: 'With icon',
              icon: Icons.star,
            ),
          ),
        ),
      );

      expect(find.byIcon(Icons.star), findsOneWidget);
    });

    testWidgets('does not render icon when omitted', (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: PeoniaTipChip(label: 'No icon'),
          ),
        ),
      );

      expect(find.byType(Icon), findsNothing);
    });

    testWidgets('custom color is applied as container color', (WidgetTester tester) async {
      const Color customColor = Color(0xFF9C27B0); // purple

      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: PeoniaTipChip(
              label: 'Custom',
              color: customColor,
            ),
          ),
        ),
      );

      final Container container = tester.widget<Container>(find.byType(Container).first);
      final BoxDecoration decoration = container.decoration! as BoxDecoration;
      // Background should be customColor with alpha 0.12
      expect(decoration.color, customColor.withValues(alpha: 0.12));
    });

    testWidgets('onTap fires when tapped', (WidgetTester tester) async {
      int tapCount = 0;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: PeoniaTipChip(
              label: 'Tappable',
              onTap: () => tapCount++,
            ),
          ),
        ),
      );

      await tester.tap(find.byType(PeoniaTipChip));
      expect(tapCount, 1);
    });

    testWidgets('onTap is not called when null', (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: PeoniaTipChip(
              label: 'Not tappable',
            ),
          ),
        ),
      );

      // Should not throw when tapping a non-interactive chip.
      await tester.tap(find.byType(PeoniaTipChip));
      await tester.pump();
    });

    testWidgets('different tones do not crash — neutral', (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: PeoniaTipChip(
              label: 'Neutral',
              tone: PeoniaBadgeTone.neutral,
            ),
          ),
        ),
      );
      expect(find.text('Neutral'), findsOneWidget);
    });

    testWidgets('different tones do not crash — success', (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: PeoniaTipChip(
              label: 'Success',
              tone: PeoniaBadgeTone.success,
            ),
          ),
        ),
      );
      expect(find.text('Success'), findsOneWidget);
    });

    testWidgets('different tones do not crash — warning', (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: PeoniaTipChip(
              label: 'Warning',
              tone: PeoniaBadgeTone.warning,
            ),
          ),
        ),
      );
      expect(find.text('Warning'), findsOneWidget);
    });

    testWidgets('different tones do not crash — error', (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: PeoniaTipChip(
              label: 'Error',
              tone: PeoniaBadgeTone.error,
            ),
          ),
        ),
      );
      expect(find.text('Error'), findsOneWidget);
    });

    testWidgets('different tones do not crash — info', (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: PeoniaTipChip(
              label: 'Info',
              tone: PeoniaBadgeTone.info,
            ),
          ),
        ),
      );
      expect(find.text('Info'), findsOneWidget);
    });

    testWidgets('has border decoration', (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: PeoniaTipChip(label: 'Bordered'),
          ),
        ),
      );

      final Container container = tester.widget<Container>(find.byType(Container).first);
      final BoxDecoration decoration = container.decoration! as BoxDecoration;
      expect(decoration.border, isNotNull);
    });

    testWidgets('renders correctly in dark mode', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData(brightness: Brightness.dark),
          home: const Scaffold(
            body: PeoniaTipChip(
              label: 'Dark',
              tone: PeoniaBadgeTone.success,
            ),
          ),
        ),
      );
      expect(find.text('Dark'), findsOneWidget);
    });
  });
}
