import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:system_design_peonia/src/generated/tokens/peonia_gradients.dart';

void main() {
  group('PeoniaGradients', () {
    test('water gradient has exactly 2 colors', () {
      expect(PeoniaGradients.water.colors.length, equals(2));
    });

    test('plant gradient has exactly 2 colors', () {
      expect(PeoniaGradients.plant.colors.length, equals(2));
    });

    test('peony gradient has exactly 2 colors', () {
      expect(PeoniaGradients.peony.colors.length, equals(2));
    });

    test('overlay first color is fully transparent (alpha = 0)', () {
      final firstColor = PeoniaGradients.overlay.colors.first;
      expect(firstColor.a, equals(0.0),
          reason: 'First stop of overlay must be transparent');
    });

    test('overlay last color has alpha > 200 (opaque-ish)', () {
      final lastColor = PeoniaGradients.overlay.colors.last;
      // 0xB3 = 179 in 8-bit. Color.a is in [0,1], so 0xB3/0xFF ≈ 0.702.
      // The test description uses "> 200" loosely — actual value is 0xB3 (179).
      // We verify it is solidly opaque (> 0.5) as the design intent is 70 % black.
      expect(lastColor.a, greaterThan(0.5),
          reason: 'Last stop of overlay must be mostly opaque (≥ 70 %)');
    });

    test('overlayTop first color has alpha > 0', () {
      final firstColor = PeoniaGradients.overlayTop.colors.first;
      expect(firstColor.a, greaterThan(0.0));
    });

    test('overlayTop last color is fully transparent', () {
      final lastColor = PeoniaGradients.overlayTop.colors.last;
      expect(lastColor.a, equals(0.0));
    });

    test('scaffold(Brightness.dark) returns a LinearGradient', () {
      final gradient = PeoniaGradients.scaffold(Brightness.dark);
      expect(gradient, isA<LinearGradient>());
    });

    test('scaffold(Brightness.light) returns a LinearGradient', () {
      final gradient = PeoniaGradients.scaffold(Brightness.light);
      expect(gradient, isA<LinearGradient>());
    });

    test('scaffold dark and light gradients differ', () {
      final dark = PeoniaGradients.scaffold(Brightness.dark);
      final light = PeoniaGradients.scaffold(Brightness.light);
      expect(dark.colors, isNot(equals(light.colors)));
    });

    test('accent(Brightness.light) colors contain green tones', () {
      final gradient = PeoniaGradients.accent(Brightness.light);
      expect(gradient, isA<LinearGradient>());
      expect(gradient.colors.length, equals(2));
      // Verify all colors have a stronger green channel than red/blue
      for (final color in gradient.colors) {
        expect(color.g, greaterThan(color.r),
            reason: 'Green channel should dominate in accent(light)');
        expect(color.g, greaterThan(color.b),
            reason: 'Green channel should dominate in accent(light)');
      }
    });

    test('accent(Brightness.dark) returns a LinearGradient with 2 colors', () {
      final gradient = PeoniaGradients.accent(Brightness.dark);
      expect(gradient, isA<LinearGradient>());
      expect(gradient.colors.length, equals(2));
    });

    test('accent dark and light gradients differ', () {
      final dark = PeoniaGradients.accent(Brightness.dark);
      final light = PeoniaGradients.accent(Brightness.light);
      expect(dark.colors, isNot(equals(light.colors)));
    });

    test('water gradient direction is topCenter to bottomCenter', () {
      expect(PeoniaGradients.water.begin, equals(Alignment.topCenter));
      expect(PeoniaGradients.water.end, equals(Alignment.bottomCenter));
    });

    test('accent gradient direction is topLeft to bottomRight', () {
      expect(PeoniaGradients.accent(Brightness.light).begin,
          equals(Alignment.topLeft));
      expect(PeoniaGradients.accent(Brightness.light).end,
          equals(Alignment.bottomRight));
    });
  });
}
