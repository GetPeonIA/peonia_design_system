import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:system_design_peonia/src/widgets/atoms/peonia_circle_avatar.dart';

Widget _wrap(Widget child) => MaterialApp(home: Scaffold(body: child));

void main() {
  group('PeoniaCircleAvatar', () {
    testWidgets('renders initials "JG" as uppercase text', (tester) async {
      await tester.pumpWidget(
        _wrap(const PeoniaCircleAvatar(initials: 'jg')),
      );

      expect(find.text('JG'), findsOneWidget);
    });

    testWidgets('renders with custom radius and CircleAvatar is present',
        (tester) async {
      await tester.pumpWidget(
        _wrap(const PeoniaCircleAvatar(radius: 30)),
      );

      expect(find.byType(CircleAvatar), findsOneWidget);

      final CircleAvatar avatar =
          tester.widget<CircleAvatar>(find.byType(CircleAvatar));
      expect(avatar.radius, 30.0);
    });

    testWidgets('border Container is in tree when borderColor and borderWidth > 0',
        (tester) async {
      await tester.pumpWidget(
        _wrap(
          const PeoniaCircleAvatar(
            initials: 'AB',
            borderColor: Colors.green,
            borderWidth: 2.0,
          ),
        ),
      );

      // The wrapping Container sits above the CircleAvatar.
      final Finder containerFinder = find.ancestor(
        of: find.byType(CircleAvatar),
        matching: find.byType(Container),
      );
      expect(containerFinder, findsAtLeastNWidgets(1));

      // Verify the decoration carries the circular border.
      final Container container =
          tester.widget<Container>(containerFinder.first);
      final BoxDecoration decoration =
          container.decoration! as BoxDecoration;
      expect(decoration.shape, BoxShape.circle);
      expect(decoration.border, isNotNull);
    });

    testWidgets('does not crash when imageUrl is null', (tester) async {
      await tester.pumpWidget(
        _wrap(const PeoniaCircleAvatar()),
      );

      expect(find.byType(CircleAvatar), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('no border Container when borderWidth is 0', (tester) async {
      await tester.pumpWidget(
        _wrap(
          const PeoniaCircleAvatar(
            initials: 'XY',
            borderColor: Colors.red,
            // borderWidth defaults to 0.0 — border should NOT appear
          ),
        ),
      );

      final Finder containerFinder = find.ancestor(
        of: find.byType(CircleAvatar),
        matching: find.byType(Container),
      );
      // No wrapping Container should be added.
      expect(containerFinder, findsNothing);
    });
  });
}
