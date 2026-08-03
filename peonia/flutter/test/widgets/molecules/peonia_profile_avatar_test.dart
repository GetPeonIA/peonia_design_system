import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:system_design_peonia/src/widgets/atoms/peonia_circle_avatar.dart';
import 'package:system_design_peonia/src/widgets/molecules/peonia_profile_avatar.dart';

Widget _wrap(Widget child, {Brightness brightness = Brightness.light}) {
  return MaterialApp(
    theme: ThemeData(brightness: brightness),
    home: Scaffold(body: Center(child: child)),
  );
}

void main() {
  group('PeoniaProfileAvatar', () {
    testWidgets('renders without crash when showName is false', (tester) async {
      await tester.pumpWidget(
        _wrap(const PeoniaProfileAvatar(name: 'Jorge García')),
      );

      expect(find.byType(PeoniaProfileAvatar), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('contains a PeoniaCircleAvatar in the widget tree',
        (tester) async {
      await tester.pumpWidget(
        _wrap(const PeoniaProfileAvatar(name: 'Jorge García')),
      );

      expect(find.byType(PeoniaCircleAvatar), findsOneWidget);
    });

    testWidgets('showName=true displays the name text', (tester) async {
      await tester.pumpWidget(
        _wrap(
          const PeoniaProfileAvatar(
            name: 'Jorge García',
            showName: true,
          ),
        ),
      );

      expect(find.text('Jorge García'), findsOneWidget);
    });

    testWidgets('subtitle is shown when showName=true and subtitle is given',
        (tester) async {
      await tester.pumpWidget(
        _wrap(
          const PeoniaProfileAvatar(
            name: 'Jorge García',
            showName: true,
            subtitle: 'Admin',
          ),
        ),
      );

      expect(find.text('Jorge García'), findsOneWidget);
      expect(find.text('Admin'), findsOneWidget);
    });

    testWidgets('subtitle is not shown when showName=false', (tester) async {
      await tester.pumpWidget(
        _wrap(
          const PeoniaProfileAvatar(
            name: 'Jorge García',
            subtitle: 'Admin',
          ),
        ),
      );

      expect(find.text('Admin'), findsNothing);
    });

    testWidgets('onTap callback fires when tapped', (tester) async {
      var tapped = false;
      await tester.pumpWidget(
        _wrap(
          PeoniaProfileAvatar(
            name: 'Jorge García',
            onTap: () => tapped = true,
          ),
        ),
      );

      await tester.tap(find.byType(PeoniaProfileAvatar));
      expect(tapped, isTrue);
    });

    testWidgets('onTap fires with showName=true', (tester) async {
      var tapped = false;
      await tester.pumpWidget(
        _wrap(
          PeoniaProfileAvatar(
            name: 'Jorge García',
            showName: true,
            onTap: () => tapped = true,
          ),
        ),
      );

      await tester.tap(find.text('Jorge García'));
      expect(tapped, isTrue);
    });

    group('_initials logic (verified via PeoniaCircleAvatar in tree)', () {
      testWidgets(
          'two-word name "Jorge García" passes initials "JG" to PeoniaCircleAvatar',
          (tester) async {
        await tester.pumpWidget(
          _wrap(const PeoniaProfileAvatar(name: 'Jorge García')),
        );

        final avatar = tester.widget<PeoniaCircleAvatar>(
          find.byType(PeoniaCircleAvatar),
        );
        expect(avatar.initials, 'JG');
      });

      testWidgets('single-word name passes single initial', (tester) async {
        await tester.pumpWidget(
          _wrap(const PeoniaProfileAvatar(name: 'Jorge')),
        );

        final avatar = tester.widget<PeoniaCircleAvatar>(
          find.byType(PeoniaCircleAvatar),
        );
        expect(avatar.initials, 'J');
      });

      testWidgets('three-word name uses first and last word initials',
          (tester) async {
        await tester.pumpWidget(
          _wrap(const PeoniaProfileAvatar(name: 'Ana María López')),
        );

        final avatar = tester.widget<PeoniaCircleAvatar>(
          find.byType(PeoniaCircleAvatar),
        );
        expect(avatar.initials, 'AL');
      });
    });
  });
}
