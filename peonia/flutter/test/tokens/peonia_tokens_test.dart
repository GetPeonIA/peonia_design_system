import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:system_design_peonia/system_design_peonia.dart';

void main() {
  // GoogleFonts styles touch the asset manifest and try to fetch font files
  // on first access — neither is available in unit tests.
  TestWidgetsFlutterBinding.ensureInitialized();
  GoogleFonts.config.allowRuntimeFetching = false;

  group('PeoniaColors', () {
    test('primary scale keeps the app hex values', () {
      expect(PeoniaColors.green500, const Color(0xFF1AA33E));
      expect(PeoniaColors.green400, const Color(0xFF8BD499));
      expect(PeoniaColors.blue500, const Color(0xFF0068CF));
      expect(PeoniaColors.orange500, const Color(0xFFFF9600));
      expect(PeoniaColors.neutral500, const Color(0xFF525960));
      expect(PeoniaColors.yellow500, const Color(0xFFFFC107));
      expect(PeoniaColors.red500, const Color(0xFFF44336));
      expect(PeoniaColors.border, const Color(0xFFDFE8F0));
    });

    test('semantic surfaces match app_theme.dart', () {
      expect(PeoniaColors.primaryLight, PeoniaColors.green500);
      expect(PeoniaColors.primaryDark, PeoniaColors.green400);
      expect(PeoniaColors.cardLight, const Color(0xFFFAFAFA));
      expect(PeoniaColors.cardDark, const Color(0xFF13131B));
      expect(PeoniaColors.scaffoldLight, const Color(0xFFEFF1F3));
      expect(PeoniaColors.scaffoldDark, const Color(0xFF00000A));
    });
  });

  group('PeoniaSpacing', () {
    test('scale is strictly increasing', () {
      const scale = [
        PeoniaSpacing.spacing1,
        PeoniaSpacing.spacing2,
        PeoniaSpacing.spacing3,
        PeoniaSpacing.spacing4,
        PeoniaSpacing.spacing5,
        PeoniaSpacing.spacing6,
        PeoniaSpacing.spacing7,
        PeoniaSpacing.spacing8,
        PeoniaSpacing.spacing9,
        PeoniaSpacing.spacing10,
        PeoniaSpacing.spacing11,
        PeoniaSpacing.spacing12,
        PeoniaSpacing.spacing13,
        PeoniaSpacing.spacing14,
        PeoniaSpacing.spacing15,
        PeoniaSpacing.spacing16,
        PeoniaSpacing.spacing17,
        PeoniaSpacing.spacing18,
        PeoniaSpacing.spacing19,
        PeoniaSpacing.spacing20,
      ];
      for (var i = 1; i < scale.length; i++) {
        expect(scale[i], greaterThan(scale[i - 1]));
      }
    });

    test('aliases and semantic values match the app', () {
      expect(PeoniaSpacing.md, 16.0);
      expect(PeoniaSpacing.lg, 24.0);
      expect(PeoniaSpacing.xxl, 48.0);
      expect(PeoniaSpacing.pagePadding, 16.0);
      expect(PeoniaSpacing.touchTarget, 48.0);
    });
  });

  group('PeoniaRadius', () {
    test('values match the app', () {
      expect(PeoniaRadius.sm, 5.0);
      expect(PeoniaRadius.md, 10.0);
      expect(PeoniaRadius.lg, 12.0);
      expect(PeoniaRadius.pill, 999.0);
    });
  });

  group('PeoniaTypography', () {
    // testWidgets (not test): GoogleFonts kicks off an async font load whose
    // error (fonts unavailable in tests) is only handled inside the
    // flutter_test widget zone.
    testWidgets('uses Quicksand', (tester) async {
      expect(PeoniaTypography.displayL.fontFamily, contains('Quicksand'));
      expect(PeoniaTypography.title.fontFamily, contains('Quicksand'));
      expect(PeoniaTypography.body.fontFamily, contains('Quicksand'));
      expect(PeoniaTypography.caption.fontFamily, contains('Quicksand'));
    });

    testWidgets('title matches the current app bar title (18 / w600)',
        (tester) async {
      expect(PeoniaTypography.title.fontSize, 18);
      expect(PeoniaTypography.title.fontWeight, FontWeight.w600);
    });

    testWidgets('sizes decrease from display to caption', (tester) async {
      final sizes = [
        PeoniaTypography.displayL.fontSize!,
        PeoniaTypography.displayM.fontSize!,
        PeoniaTypography.headline.fontSize!,
        PeoniaTypography.title.fontSize!,
        PeoniaTypography.body.fontSize!,
        PeoniaTypography.bodySmall.fontSize!,
        PeoniaTypography.label.fontSize!,
        PeoniaTypography.caption.fontSize!,
      ];
      for (var i = 1; i < sizes.length; i++) {
        expect(sizes[i], lessThan(sizes[i - 1]));
      }
    });
  });

  group('PeoniaShadows', () {
    test('card shadow uses black at 25% alpha', () {
      expect(PeoniaShadows.card, hasLength(1));
      expect(PeoniaShadows.card.first.color, const Color(0x40000000));
      expect(PeoniaShadows.none, isEmpty);
    });
  });

  group('PeoniaMotion', () {
    test('durations are ordered fast < base < slow', () {
      expect(PeoniaMotion.fast, const Duration(milliseconds: 150));
      expect(PeoniaMotion.base, const Duration(milliseconds: 250));
      expect(PeoniaMotion.slow, const Duration(milliseconds: 400));
      expect(PeoniaMotion.easeOut, Curves.easeOut);
      expect(PeoniaMotion.easeInOut, Curves.easeInOut);
    });
  });
}
