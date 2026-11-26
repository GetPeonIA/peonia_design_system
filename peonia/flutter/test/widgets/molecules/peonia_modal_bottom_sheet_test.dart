import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:system_design_peonia/src/widgets/molecules/peonia_modal_bottom_sheet.dart';

Widget _wrap(Widget child) => MaterialApp(home: Scaffold(body: child));

void main() {
  group('PeoniaModalBottomSheet', () {
    testWidgets('renders child content', (tester) async {
      await tester.pumpWidget(
        _wrap(
          const PeoniaModalBottomSheet(
            child: Text('Hello content'),
          ),
        ),
      );

      expect(find.text('Hello content'), findsOneWidget);
    });

    testWidgets('renders title when provided', (tester) async {
      await tester.pumpWidget(
        _wrap(
          const PeoniaModalBottomSheet(
            title: 'Sheet Title',
            child: Text('Body'),
          ),
        ),
      );

      expect(find.text('Sheet Title'), findsOneWidget);
    });

    testWidgets('does not render title section when title is null',
        (tester) async {
      await tester.pumpWidget(
        _wrap(
          const PeoniaModalBottomSheet(
            child: Text('Body'),
          ),
        ),
      );

      // No Divider should be present when there is no title
      expect(find.byType(Divider), findsNothing);
    });

    testWidgets('handle bar Container is visible', (tester) async {
      await tester.pumpWidget(
        _wrap(
          const PeoniaModalBottomSheet(
            child: Text('Body'),
          ),
        ),
      );

      // The handle bar is a Container with a fixed size of 40×4.
      final containers = tester.widgetList<Container>(find.byType(Container));
      final handleBar = containers.where((c) {
        final constraints = c.constraints;
        return constraints != null &&
            constraints.minWidth == 40 &&
            constraints.maxWidth == 40 &&
            constraints.minHeight == 4 &&
            constraints.maxHeight == 4;
      });

      expect(handleBar, isNotEmpty);
    });

    testWidgets('actions render when provided', (tester) async {
      await tester.pumpWidget(
        _wrap(
          PeoniaModalBottomSheet(
            actions: [
              ElevatedButton(onPressed: () {}, child: const Text('Action 1')),
              ElevatedButton(onPressed: () {}, child: const Text('Action 2')),
            ],
            child: const Text('Body'),
          ),
        ),
      );

      expect(find.text('Action 1'), findsOneWidget);
      expect(find.text('Action 2'), findsOneWidget);
    });

    testWidgets('no actions section rendered when actions is null',
        (tester) async {
      await tester.pumpWidget(
        _wrap(
          const PeoniaModalBottomSheet(
            child: Text('Body'),
          ),
        ),
      );

      expect(find.byType(ElevatedButton), findsNothing);
    });

    testWidgets('show() returns a Future and presents the sheet',
        (tester) async {
      late BuildContext capturedContext;

      await tester.pumpWidget(
        MaterialApp(
          home: Builder(
            builder: (ctx) {
              capturedContext = ctx;
              return Scaffold(
                body: ElevatedButton(
                  onPressed: () => PeoniaModalBottomSheet.show<void>(
                    ctx,
                    title: 'Shown Title',
                    child: const Text('Sheet body'),
                  ),
                  child: const Text('Open'),
                ),
              );
            },
          ),
        ),
      );

      // Verify show() returns a Future (type assertion via call).
      final future = PeoniaModalBottomSheet.show<void>(
        capturedContext,
        child: const Text('Async body'),
      );
      expect(future, isA<Future>());

      // Pump so the sheet animation settles.
      await tester.pumpAndSettle();

      expect(find.text('Async body'), findsOneWidget);
    });
  });
}
