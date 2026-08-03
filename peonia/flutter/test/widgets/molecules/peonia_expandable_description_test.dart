import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:system_design_peonia/src/widgets/molecules/peonia_expandable_description.dart';

void main() {
  const String shortText = 'Short text.';
  const String longText =
      'Lorem ipsum dolor sit amet, consectetur adipiscing elit. '
      'Sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. '
      'Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris '
      'nisi ut aliquip ex ea commodo consequat. Duis aute irure dolor in '
      'reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla '
      'pariatur. Excepteur sint occaecat cupidatat non proident, sunt in '
      'culpa qui officia deserunt mollit anim id est laborum.';

  Widget buildWidget(String text) {
    return MaterialApp(
      home: Scaffold(
        body: SingleChildScrollView(
          child: SizedBox(
            width: 300,
            child: PeoniaExpandableDescription(
              text: text,
              expandLabel: 'Show more',
              collapseLabel: 'Show less',
            ),
          ),
        ),
      ),
    );
  }

  testWidgets('renders text', (tester) async {
    await tester.pumpWidget(buildWidget(shortText));
    await tester.pump();

    expect(find.text(shortText), findsWidgets);
  });

  testWidgets('expand button shows after layout when text is long',
      (tester) async {
    await tester.pumpWidget(buildWidget(longText));
    // First pump triggers the frame; second pump applies the post-frame callback.
    await tester.pump();
    await tester.pump();

    expect(find.text('Show more'), findsOneWidget);
  });

  testWidgets('toggle button changes label after tap', (tester) async {
    await tester.pumpWidget(buildWidget(longText));
    await tester.pump();
    await tester.pump();

    // Initially shows expand label.
    expect(find.text('Show more'), findsOneWidget);
    expect(find.text('Show less'), findsNothing);

    // Tap to expand.
    await tester.tap(find.text('Show more'));
    await tester.pumpAndSettle();

    expect(find.text('Show less'), findsOneWidget);
    expect(find.text('Show more'), findsNothing);
  });

  testWidgets('short text does not show expand button', (tester) async {
    await tester.pumpWidget(buildWidget(shortText));
    await tester.pump();
    await tester.pump();

    expect(find.text('Show more'), findsNothing);
    expect(find.text('Show less'), findsNothing);
  });
}
