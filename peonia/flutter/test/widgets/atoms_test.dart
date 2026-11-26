import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:system_design_peonia/system_design_peonia.dart';

Widget _wrap(Widget child, {Brightness brightness = Brightness.light}) {
  return MaterialApp(
    theme: ThemeData(brightness: brightness),
    home: Scaffold(body: Center(child: child)),
  );
}

void main() {
  group('PeoniaCard', () {
    testWidgets('renders child', (tester) async {
      await tester.pumpWidget(_wrap(const PeoniaCard(child: Text('hello'))));
      expect(find.text('hello'), findsOneWidget);
      expect(find.byType(InkWell), findsNothing);
    });

    testWidgets('fires onTap', (tester) async {
      var tapped = false;
      await tester.pumpWidget(_wrap(
        PeoniaCard(onTap: () => tapped = true, child: const Text('tap')),
      ));
      await tester.tap(find.text('tap'));
      expect(tapped, isTrue);
    });

    testWidgets('uses custom color', (tester) async {
      await tester.pumpWidget(_wrap(
        const PeoniaCard(color: Colors.pink, child: Text('c')),
      ));
      final material = tester.widget<Material>(
        find.ancestor(of: find.text('c'), matching: find.byType(Material)).first,
      );
      expect(material.color, Colors.pink);
    });
  });

  group('PeoniaButton', () {
    testWidgets('renders label and fires onPressed', (tester) async {
      var pressed = false;
      await tester.pumpWidget(_wrap(
        PeoniaButton(label: 'Go', onPressed: () => pressed = true),
      ));
      await tester.tap(find.text('Go'));
      expect(pressed, isTrue);
    });

    testWidgets('null onPressed disables the button', (tester) async {
      await tester.pumpWidget(_wrap(const PeoniaButton(label: 'Off')));
      final button = tester.widget<TextButton>(find.byType(TextButton));
      expect(button.onPressed, isNull);
    });

    testWidgets('isLoading replaces label with spinner and blocks taps',
        (tester) async {
      var pressed = false;
      await tester.pumpWidget(_wrap(
        PeoniaButton(
          label: 'Load',
          isLoading: true,
          onPressed: () => pressed = true,
        ),
      ));
      expect(find.text('Load'), findsNothing);
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      await tester.tap(find.byType(TextButton), warnIfMissed: false);
      expect(pressed, isFalse);
    });

    testWidgets('renders all variants with icon', (tester) async {
      for (final variant in PeoniaButtonVariant.values) {
        await tester.pumpWidget(_wrap(
          PeoniaButton(
            label: variant.name,
            variant: variant,
            icon: Icons.add,
            onPressed: () {},
          ),
        ));
        expect(find.text(variant.name), findsOneWidget);
        expect(find.byIcon(Icons.add), findsOneWidget);
      }
    });

    testWidgets('expanded stretches to full width', (tester) async {
      await tester.pumpWidget(_wrap(
        PeoniaButton(label: 'Wide', expanded: true, onPressed: () {}),
      ));
      expect(find.byType(SizedBox), findsWidgets);
      final size = tester.getSize(find.byType(TextButton));
      final screen = tester.getSize(find.byType(Scaffold));
      expect(size.width, screen.width);
    });
  });

  group('PeoniaIconButton', () {
    testWidgets('fires onPressed', (tester) async {
      var pressed = false;
      await tester.pumpWidget(_wrap(
        PeoniaIconButton(icon: Icons.add, tooltip: 'Añadir foto', onPressed: () => pressed = true),
      ));
      await tester.tap(find.byTooltip('Añadir foto'));
      expect(pressed, isTrue);
    });

    testWidgets('renders all styles', (tester) async {
      for (final style in PeoniaIconButtonStyle.values) {
        await tester.pumpWidget(_wrap(
          PeoniaIconButton(icon: Icons.close, style: style, onPressed: () {}),
        ));
        expect(find.byIcon(Icons.close), findsOneWidget);
      }
    });
  });

  group('PeoniaChip', () {
    testWidgets('renders label and icon', (tester) async {
      await tester.pumpWidget(_wrap(
        const PeoniaChip(label: 'Info', icon: Icons.info),
      ));
      expect(find.text('Info'), findsOneWidget);
      expect(find.byIcon(Icons.info), findsOneWidget);
    });
  });

  group('PeoniaFilterChip', () {
    testWidgets('reports selection changes', (tester) async {
      bool? reported;
      await tester.pumpWidget(_wrap(
        PeoniaFilterChip(
          label: 'Cactus',
          selected: false,
          onSelected: (v) => reported = v,
        ),
      ));
      await tester.tap(find.text('Cactus'));
      expect(reported, isTrue);
    });

    testWidgets('selected state renders', (tester) async {
      await tester.pumpWidget(_wrap(
        PeoniaFilterChip(label: 'Sel', selected: true, onSelected: (_) {}),
      ));
      final chip = tester.widget<FilterChip>(find.byType(FilterChip));
      expect(chip.selected, isTrue);
    });
  });

  group('PeoniaTextField', () {
    testWidgets('shows label, hint and error', (tester) async {
      await tester.pumpWidget(_wrap(
        const PeoniaTextField(label: 'Name', hint: 'Type', errorText: 'Bad'),
      ));
      expect(find.text('Name'), findsOneWidget);
      expect(find.text('Bad'), findsOneWidget);
    });

    testWidgets('fires onChanged', (tester) async {
      String? value;
      await tester.pumpWidget(_wrap(
        PeoniaTextField(onChanged: (v) => value = v),
      ));
      await tester.enterText(find.byType(TextField), 'rosa');
      expect(value, 'rosa');
    });
  });

  group('PeoniaBadge', () {
    testWidgets('renders label and icon', (tester) async {
      await tester.pumpWidget(_wrap(
        const PeoniaBadge(label: 'OK', icon: Icons.check),
      ));
      expect(find.text('OK'), findsOneWidget);
      expect(find.byIcon(Icons.check), findsOneWidget);
    });

    testWidgets('tones resolve to distinct colors', (tester) async {
      final colors = PeoniaBadgeTone.values
          .map((t) => t.foreground(Brightness.light))
          .toSet();
      expect(colors, hasLength(PeoniaBadgeTone.values.length));
      expect(
        PeoniaBadgeTone.success.foreground(Brightness.light),
        PeoniaColors.green500,
      );
      expect(
        PeoniaBadgeTone.success.foreground(Brightness.dark),
        PeoniaColors.green400,
      );
    });

    testWidgets('renders every tone', (tester) async {
      for (final tone in PeoniaBadgeTone.values) {
        await tester.pumpWidget(_wrap(
          PeoniaBadge(label: tone.name, tone: tone),
        ));
        expect(find.text(tone.name), findsOneWidget);
      }
    });
  });

  group('PeoniaProgressBar', () {
    testWidgets('clamps value and applies tone color', (tester) async {
      await tester.pumpWidget(_wrap(
        const PeoniaProgressBar(value: 1.5, tone: PeoniaBadgeTone.warning),
      ));
      final bar = tester.widget<LinearProgressIndicator>(
        find.byType(LinearProgressIndicator),
      );
      expect(bar.value, 1.0);
      expect(
        bar.valueColor!.value,
        PeoniaBadgeTone.warning.foreground(Brightness.light),
      );
    });
  });

  group('PeoniaLoader', () {
    testWidgets('sizes match the enum', (tester) async {
      for (final size in PeoniaLoaderSize.values) {
        await tester.pumpWidget(_wrap(PeoniaLoader(size: size)));
        final box = tester.getSize(find.byType(CircularProgressIndicator));
        expect(box.width, size.dimension);
      }
    });
  });

  group('PeoniaSectionHeader', () {
    testWidgets('renders icon, title and trailing', (tester) async {
      await tester.pumpWidget(_wrap(
        const PeoniaSectionHeader(
          icon: Icons.yard,
          title: 'Garden',
          trailing: Icon(Icons.chevron_right),
        ),
      ));
      expect(find.byIcon(Icons.yard), findsOneWidget);
      expect(find.text('Garden'), findsOneWidget);
      expect(find.byIcon(Icons.chevron_right), findsOneWidget);
    });

    testWidgets('applies custom icon color', (tester) async {
      await tester.pumpWidget(_wrap(
        const PeoniaSectionHeader(
          icon: Icons.water_drop,
          title: 'Water',
          iconColor: Colors.blue,
        ),
      ));
      final icon = tester.widget<Icon>(find.byIcon(Icons.water_drop));
      expect(icon.color, Colors.blue);
    });
  });

  group('PeoniaLogo', () {
    testWidgets('mark variant draws bloom, no wordmark', (tester) async {
      await tester.pumpWidget(
        _wrap(const PeoniaLogo(variant: PeoniaLogoVariant.mark)),
      );
      expect(find.byType(CustomPaint), findsWidgets);
      expect(find.textContaining('peon'), findsNothing);
    });

    testWidgets('horizontal variant renders wordmark', (tester) async {
      await tester.pumpWidget(_wrap(const PeoniaLogo()));
      expect(find.text('peonIA'), findsOneWidget);
    });

    testWidgets('size scales the bloom mark', (tester) async {
      await tester.pumpWidget(_wrap(
        const PeoniaLogo(size: 64, variant: PeoniaLogoVariant.mark),
      ));
      final box = tester.getSize(find.byType(PeoniaLogo));
      expect(box, const Size(64, 64));
    });
  });
}
