import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:system_design_peonia/src/widgets/atoms/peonia_gradient_text.dart';

void main() {
  const gradient = LinearGradient(
    colors: [Color(0xFF1AA33E), Color(0xFF0068CF)],
  );

  group('PeoniaGradientText', () {
    testWidgets('renders text string', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: PeoniaGradientText(
              text: 'Hello Peonia',
              gradient: gradient,
            ),
          ),
        ),
      );

      expect(find.text('Hello Peonia'), findsOneWidget);
    });

    testWidgets('ShaderMask is present in widget tree', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: PeoniaGradientText(
              text: 'Gradient',
              gradient: gradient,
            ),
          ),
        ),
      );

      expect(find.byType(ShaderMask), findsOneWidget);
    });

    testWidgets('custom style fontSize is applied to the Text widget',
        (tester) async {
      const customStyle = TextStyle(fontSize: 32);

      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: PeoniaGradientText(
              text: 'Styled',
              gradient: gradient,
              style: customStyle,
            ),
          ),
        ),
      );

      final textWidget = tester.widget<Text>(find.byType(Text));
      expect(textWidget.style?.fontSize, 32);
    });

    testWidgets('gradient produces a non-null shader via shaderCallback',
        (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: SizedBox(
              width: 200,
              height: 50,
              child: PeoniaGradientText(
                text: 'Shader test',
                gradient: gradient,
              ),
            ),
          ),
        ),
      );

      // Verify ShaderMask rendered with our gradient (non-null shader means
      // the gradient was consumed without throwing).
      expect(find.byType(ShaderMask), findsOneWidget);

      final shaderMask =
          tester.widget<ShaderMask>(find.byType(ShaderMask));
      final shader = shaderMask.shaderCallback(
        const Rect.fromLTWH(0, 0, 200, 50),
      );
      expect(shader, isNotNull);
    });

    testWidgets('text color is white so srcIn blend works', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: PeoniaGradientText(
              text: 'White color',
              gradient: gradient,
            ),
          ),
        ),
      );

      final textWidget = tester.widget<Text>(find.byType(Text));
      expect(textWidget.style?.color, Colors.white);
    });

    testWidgets('blendMode is srcIn', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: PeoniaGradientText(
              text: 'BlendMode',
              gradient: gradient,
            ),
          ),
        ),
      );

      final shaderMask =
          tester.widget<ShaderMask>(find.byType(ShaderMask));
      expect(shaderMask.blendMode, BlendMode.srcIn);
    });
  });
}
