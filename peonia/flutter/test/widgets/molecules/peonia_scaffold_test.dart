import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:system_design_peonia/src/widgets/molecules/peonia_scaffold.dart';

void main() {
  group('PeoniaScaffold', () {
    testWidgets('renders body widget', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: PeoniaScaffold(
            body: Text('body content'),
          ),
        ),
      );

      expect(find.text('body content'), findsOneWidget);
    });

    testWidgets('with PeoniaAppBar shows appBar title', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: PeoniaScaffold(
            appBar: PeoniaAppBar(title: 'Screen Title'),
            body: SizedBox.shrink(),
          ),
        ),
      );

      expect(find.text('Screen Title'), findsOneWidget);
    });
  });

  group('PeoniaAppBar', () {
    testWidgets('renders title text', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            appBar: PeoniaAppBar(title: 'My Title'),
            body: SizedBox.shrink(),
          ),
        ),
      );

      expect(find.text('My Title'), findsOneWidget);
    });

    test('preferredSize height equals kToolbarHeight', () {
      const appBar = PeoniaAppBar(title: 'Test');
      expect(appBar.preferredSize.height, kToolbarHeight);
    });

    testWidgets('titleWidget overrides title string', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            appBar: PeoniaAppBar(
              title: 'String Title',
              titleWidget: Text('Widget Title'),
            ),
            body: SizedBox.shrink(),
          ),
        ),
      );

      expect(find.text('Widget Title'), findsOneWidget);
      expect(find.text('String Title'), findsNothing);
    });
  });
}
