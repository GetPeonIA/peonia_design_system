import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:system_design_peonia/src/widgets/molecules/peonia_image_overlay.dart';

// Minimal 1×1 transparent PNG (68 bytes).
// Generated via: python3 -c "import base64; ..."
// This allows MemoryImage to decode without errors.
final Uint8List _kMinimalPng = Uint8List.fromList([
  0x89, 0x50, 0x4E, 0x47, 0x0D, 0x0A, 0x1A, 0x0A, // PNG signature
  0x00, 0x00, 0x00, 0x0D, 0x49, 0x48, 0x44, 0x52, // IHDR chunk length + type
  0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x01, // width=1, height=1
  0x08, 0x02, 0x00, 0x00, 0x00, 0x90, 0x77, 0x53, // bit depth=8 colortype=2
  0xDE, 0x00, 0x00, 0x00, 0x0C, 0x49, 0x44, 0x41, // IDAT chunk
  0x54, 0x08, 0xD7, 0x63, 0xF8, 0xCF, 0xC0, 0x00, //
  0x00, 0x00, 0x02, 0x00, 0x01, 0xE2, 0x21, 0xBC, //
  0x33, 0x00, 0x00, 0x00, 0x00, 0x49, 0x45, 0x4E, // IEND chunk
  0x44, 0xAE, 0x42, 0x60, 0x82,                   //
]);

Widget _wrap(Widget child) {
  return MaterialApp(
    home: Scaffold(
      body: SizedBox(
        width: 300,
        height: 200,
        child: child,
      ),
    ),
  );
}

void main() {
  group('PeoniaImageOverlay', () {
    testWidgets('renders without crash and contains a Stack', (tester) async {
      await tester.pumpWidget(_wrap(
        PeoniaImageOverlay(imageProvider: MemoryImage(_kMinimalPng)),
      ));
      await tester.pump(); // allow image decode attempt

      expect(find.byType(PeoniaImageOverlay), findsOneWidget);
      // The overlay's own Stack (StackFit.expand) must be present somewhere
      // in the tree (Scaffold may add its own Stack too).
      expect(find.byType(Stack), findsWidgets);
    });

    testWidgets('contains DecoratedBox for the gradient overlay',
        (tester) async {
      await tester.pumpWidget(_wrap(
        PeoniaImageOverlay(imageProvider: MemoryImage(_kMinimalPng)),
      ));
      await tester.pump();

      expect(find.byType(DecoratedBox), findsOneWidget);
    });

    testWidgets('wraps in SizedBox when height is provided', (tester) async {
      await tester.pumpWidget(_wrap(
        PeoniaImageOverlay(
          imageProvider: MemoryImage(_kMinimalPng),
          height: 150,
        ),
      ));
      await tester.pump();

      final sized = tester.widget<SizedBox>(
        find
            .ancestor(
              of: find.byType(Stack),
              matching: find.byType(SizedBox),
            )
            .first,
      );
      expect(sized.height, 150.0);
    });

    testWidgets('wraps in ClipRRect when borderRadius is provided',
        (tester) async {
      const radius = BorderRadius.all(Radius.circular(16));
      await tester.pumpWidget(_wrap(
        PeoniaImageOverlay(
          imageProvider: MemoryImage(_kMinimalPng),
          borderRadius: radius,
        ),
      ));
      await tester.pump();

      final clip = tester.widget<ClipRRect>(find.byType(ClipRRect));
      expect(clip.borderRadius, radius);
    });

    testWidgets('does NOT wrap in ClipRRect when borderRadius is null',
        (tester) async {
      await tester.pumpWidget(_wrap(
        PeoniaImageOverlay(imageProvider: MemoryImage(_kMinimalPng)),
      ));
      await tester.pump();

      expect(find.byType(ClipRRect), findsNothing);
    });

    testWidgets('renders child widget on top of the gradient', (tester) async {
      await tester.pumpWidget(_wrap(
        PeoniaImageOverlay(
          imageProvider: MemoryImage(_kMinimalPng),
          child: const Text('Overlay label'),
        ),
      ));
      await tester.pump();

      expect(find.text('Overlay label'), findsOneWidget);
    });

    testWidgets('renders without child when child is null', (tester) async {
      await tester.pumpWidget(_wrap(
        PeoniaImageOverlay(imageProvider: MemoryImage(_kMinimalPng)),
      ));
      await tester.pump();

      // The overlay Stack must be present (Scaffold may add its own Stacks too).
      expect(find.byType(Stack), findsWidgets);
      // The overlay itself must exist, confirming no crash without a child.
      expect(find.byType(PeoniaImageOverlay), findsOneWidget);
    });

    testWidgets('applies custom gradient when provided', (tester) async {
      const customGradient = LinearGradient(
        colors: [Colors.blue, Colors.transparent],
      );
      await tester.pumpWidget(_wrap(
        PeoniaImageOverlay(
          imageProvider: MemoryImage(_kMinimalPng),
          gradient: customGradient,
        ),
      ));
      await tester.pump();

      final decoratedBox =
          tester.widget<DecoratedBox>(find.byType(DecoratedBox));
      final boxDecoration = decoratedBox.decoration as BoxDecoration;
      expect(boxDecoration.gradient, customGradient);
    });

    testWidgets('applies default gradient when none is provided',
        (tester) async {
      await tester.pumpWidget(_wrap(
        PeoniaImageOverlay(imageProvider: MemoryImage(_kMinimalPng)),
      ));
      await tester.pump();

      final decoratedBox =
          tester.widget<DecoratedBox>(find.byType(DecoratedBox));
      final boxDecoration = decoratedBox.decoration as BoxDecoration;
      expect(boxDecoration.gradient, isA<LinearGradient>());
      final lg = boxDecoration.gradient as LinearGradient;
      expect(lg.colors.first, const Color(0x00000000));
      expect(lg.colors.last, const Color(0xB3000000));
    });
  });
}
