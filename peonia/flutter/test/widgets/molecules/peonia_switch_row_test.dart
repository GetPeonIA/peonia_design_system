import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:system_design_peonia/src/widgets/atoms/peonia_badge.dart';
import 'package:system_design_peonia/src/widgets/molecules/peonia_switch_row.dart';

void main() {
  Widget buildSubject({
    String label = 'Enable notifications',
    String? subtitle,
    bool value = false,
    ValueChanged<bool>? onChanged,
    IconData? icon,
    PeoniaBadgeTone iconTone = PeoniaBadgeTone.neutral,
  }) {
    return MaterialApp(
      home: Scaffold(
        body: PeoniaSwitchRow(
          label: label,
          subtitle: subtitle,
          value: value,
          onChanged: onChanged,
          icon: icon,
          iconTone: iconTone,
        ),
      ),
    );
  }

  testWidgets('renders label text', (WidgetTester tester) async {
    await tester.pumpWidget(buildSubject(label: 'Dark mode'));

    expect(find.text('Dark mode'), findsOneWidget);
  });

  testWidgets('renders subtitle when provided', (WidgetTester tester) async {
    await tester.pumpWidget(
      buildSubject(label: 'Wi-Fi', subtitle: 'Connected to home network'),
    );

    expect(find.text('Wi-Fi'), findsOneWidget);
    expect(find.text('Connected to home network'), findsOneWidget);
  });

  testWidgets('does not render subtitle when not provided',
      (WidgetTester tester) async {
    await tester.pumpWidget(buildSubject(label: 'Bluetooth'));

    // Only the label, no second Text beyond it.
    expect(find.text('Bluetooth'), findsOneWidget);
    // There should be exactly one Text widget in the column area.
    final textWidgets = tester.widgetList<Text>(find.byType(Text));
    expect(textWidgets.length, 1);
  });

  testWidgets('renders icon when provided', (WidgetTester tester) async {
    await tester.pumpWidget(
      buildSubject(label: 'Location', icon: Icons.location_on),
    );

    expect(find.byIcon(Icons.location_on), findsOneWidget);
  });

  testWidgets('does not render icon container when icon is null',
      (WidgetTester tester) async {
    await tester.pumpWidget(buildSubject(label: 'Sound', icon: null));

    // No icon widget should be present.
    expect(find.byType(Icon), findsNothing);
  });

  testWidgets('PeoniaSwitch value matches provided value — false',
      (WidgetTester tester) async {
    await tester.pumpWidget(buildSubject(value: false));

    final Switch switchWidget =
        tester.widget<Switch>(find.byType(Switch));
    expect(switchWidget.value, isFalse);
  });

  testWidgets('PeoniaSwitch value matches provided value — true',
      (WidgetTester tester) async {
    await tester.pumpWidget(buildSubject(value: true));

    final Switch switchWidget =
        tester.widget<Switch>(find.byType(Switch));
    expect(switchWidget.value, isTrue);
  });

  testWidgets('onChanged fires when Switch is toggled',
      (WidgetTester tester) async {
    bool? emittedValue;

    await tester.pumpWidget(
      buildSubject(
        value: false,
        onChanged: (v) => emittedValue = v,
      ),
    );

    await tester.tap(find.byType(Switch));
    await tester.pump();

    expect(emittedValue, isTrue);
  });
}
