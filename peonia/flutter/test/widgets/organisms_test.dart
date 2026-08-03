import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:system_design_peonia/system_design_peonia.dart';

Widget _wrap(Widget child) {
  return MaterialApp(home: child);
}

void main() {
  group('PeoniaSplash', () {
    testWidgets('renders wordmark and bloom painter', (tester) async {
      await tester.pumpWidget(_wrap(const PeoniaSplash()));
      await tester.pump(const Duration(milliseconds: 1600));
      expect(find.text('peonIA'), findsOneWidget);
      expect(find.byType(CustomPaint), findsWidgets);
    });

    testWidgets('fires onCompleted when the sequence ends', (tester) async {
      var completed = false;
      await tester.pumpWidget(
        _wrap(PeoniaSplash(onCompleted: () => completed = true)),
      );
      await tester.pump(const Duration(milliseconds: 800));
      expect(completed, isFalse);
      await tester.pump(const Duration(milliseconds: 800));
      expect(completed, isTrue);
    });

    testWidgets('jumps to final frame when animations are disabled',
        (tester) async {
      var completed = false;
      await tester.pumpWidget(
        MaterialApp(
          home: MediaQuery(
            data: const MediaQueryData(disableAnimations: true),
            child: PeoniaSplash(onCompleted: () => completed = true),
          ),
        ),
      );
      await tester.pump();
      expect(completed, isTrue);
      expect(find.text('peonIA'), findsOneWidget);
    });
  });
}
