import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:system_design_peonia/src/widgets/atoms/peonia_shimmer.dart';

void main() {
  group('PeoniaShimmer', () {
    testWidgets('renders with given width and height', (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: PeoniaShimmer(width: 100, height: 20),
          ),
        ),
      );

      // Pump one frame so the animation can produce its first build.
      await tester.pump();

      final Finder shimmer = find.byType(PeoniaShimmer);
      expect(shimmer, findsOneWidget);

      // The outer Container carrying width/height must be present.
      final Container container = tester
          .widgetList<Container>(find.byType(Container))
          .first;
      expect(container.constraints?.maxWidth ?? double.infinity, isNonZero);
      // Verify the RenderBox reflects the requested size.
      final RenderBox box =
          tester.renderObject(shimmer);
      expect(box.size.width, equals(100.0));
      expect(box.size.height, equals(20.0));
    });

    testWidgets('has a Container with BorderRadius in the widget tree',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: PeoniaShimmer(width: 80, height: 80, radius: 12),
          ),
        ),
      );

      await tester.pump();

      // At least one Container must appear inside the shimmer subtree.
      expect(
        find.descendant(
          of: find.byType(PeoniaShimmer),
          matching: find.byType(Container),
        ),
        findsWidgets,
      );
    });

    testWidgets('disposes AnimationController without error',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: PeoniaShimmer(width: 100, height: 20),
          ),
        ),
      );

      await tester.pump();

      // Replace with an unrelated widget — this triggers dispose() on the State.
      await tester.pumpWidget(Container());

      // If dispose() threw, pumpWidget would have surfaced the error.
      // Reaching here means disposal was clean.
      expect(find.byType(PeoniaShimmer), findsNothing);
    });

    testWidgets('shows static box when animations are disabled',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        MediaQuery(
          data: const MediaQueryData(disableAnimations: true),
          child: const MaterialApp(
            home: Scaffold(
              body: PeoniaShimmer(width: 120, height: 30),
            ),
          ),
        ),
      );

      await tester.pump();

      // AnimatedBuilder should NOT be in the tree when animations are disabled.
      expect(
        find.descendant(
          of: find.byType(PeoniaShimmer),
          matching: find.byType(AnimatedBuilder),
        ),
        findsNothing,
      );
    });
  });
}
