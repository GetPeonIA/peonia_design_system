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
  group('PeoniaStatTile', () {
    testWidgets('renders icon, value and label', (tester) async {
      await tester.pumpWidget(_wrap(
        const PeoniaStatTile(
          icon: Icons.thermostat,
          value: '23.5',
          label: 'Temp',
          color: Colors.orange,
        ),
      ));
      expect(find.byIcon(Icons.thermostat), findsOneWidget);
      expect(find.text('23.5'), findsOneWidget);
      expect(find.text('Temp'), findsOneWidget);
      final icon = tester.widget<Icon>(find.byIcon(Icons.thermostat));
      expect(icon.color, Colors.orange);
    });
  });

  group('PeoniaInfoRow', () {
    testWidgets('renders label, value and trailing', (tester) async {
      await tester.pumpWidget(_wrap(
        const PeoniaInfoRow(
          icon: Icons.schedule,
          label: 'Next',
          value: '07:30',
          trailing: Icon(Icons.chevron_right),
        ),
      ));
      expect(find.text('Next'), findsOneWidget);
      expect(find.text('07:30'), findsOneWidget);
      expect(find.byIcon(Icons.chevron_right), findsOneWidget);
    });
  });

  group('PeoniaListTile', () {
    testWidgets('renders title and subtitle, fires onTap', (tester) async {
      var tapped = false;
      await tester.pumpWidget(_wrap(
        PeoniaListTile(
          leading: Icons.water_drop,
          title: 'Rosa',
          subtitle: 'Needs water',
          tone: PeoniaBadgeTone.warning,
          onTap: () => tapped = true,
        ),
      ));
      expect(find.text('Rosa'), findsOneWidget);
      expect(find.text('Needs water'), findsOneWidget);
      expect(find.byIcon(Icons.chevron_right), findsOneWidget);
      await tester.tap(find.text('Rosa'));
      expect(tapped, isTrue);
    });

    testWidgets('no chevron without onTap', (tester) async {
      await tester.pumpWidget(_wrap(
        const PeoniaListTile(leading: Icons.eco, title: 'Static'),
      ));
      expect(find.byIcon(Icons.chevron_right), findsNothing);
    });
  });

  group('PeoniaEmptyState', () {
    testWidgets('renders title, message and action', (tester) async {
      var actionTapped = false;
      await tester.pumpWidget(_wrap(
        PeoniaEmptyState(
          icon: Icons.yard,
          title: 'Empty',
          message: 'Nothing here',
          action: PeoniaButton(
            label: 'Add',
            onPressed: () => actionTapped = true,
          ),
        ),
      ));
      expect(find.text('Empty'), findsOneWidget);
      expect(find.text('Nothing here'), findsOneWidget);
      await tester.tap(find.text('Add'));
      expect(actionTapped, isTrue);
    });

    testWidgets('renders without optional parts', (tester) async {
      await tester.pumpWidget(_wrap(
        const PeoniaEmptyState(icon: Icons.yard, title: 'Bare'),
      ));
      expect(find.text('Bare'), findsOneWidget);
    });
  });

  group('PeoniaErrorState', () {
    testWidgets('renders message and fires onRetry', (tester) async {
      var retried = false;
      await tester.pumpWidget(_wrap(
        PeoniaErrorState(
          message: 'Boom',
          retryLabel: 'Retry',
          onRetry: () => retried = true,
        ),
      ));
      expect(find.text('Boom'), findsOneWidget);
      await tester.tap(find.text('Retry'));
      expect(retried, isTrue);
    });
  });

  group('PeoniaFilterChipGroup', () {
    const items = [
      PeoniaFilterItem(key: 'a', label: 'Alpha'),
      PeoniaFilterItem(key: 'b', label: 'Beta'),
    ];

    testWidgets('selects an item and reports its key', (tester) async {
      String? selected;
      await tester.pumpWidget(_wrap(
        PeoniaFilterChipGroup(
          items: items,
          allLabel: 'All',
          onSelected: (key) => selected = key,
        ),
      ));
      expect(find.text('All'), findsOneWidget);
      await tester.tap(find.text('Beta'));
      expect(selected, 'b');
    });

    testWidgets('tapping the selected item clears the selection',
        (tester) async {
      String? selected = 'a';
      await tester.pumpWidget(_wrap(
        PeoniaFilterChipGroup(
          items: items,
          selectedKey: 'a',
          onSelected: (key) => selected = key,
        ),
      ));
      await tester.tap(find.text('Alpha'));
      expect(selected, isNull);
    });

    testWidgets('all chip reports null', (tester) async {
      String? selected = 'a';
      await tester.pumpWidget(_wrap(
        PeoniaFilterChipGroup(
          items: items,
          selectedKey: 'a',
          allLabel: 'All',
          onSelected: (key) => selected = key,
        ),
      ));
      await tester.tap(find.text('All'));
      expect(selected, isNull);
    });
  });

  group('PeoniaBottomNav', () {
    const items = [
      PeoniaBottomNavItem(
        icon: Icons.dashboard_outlined,
        selectedIcon: Icons.dashboard,
        label: 'Home',
      ),
      PeoniaBottomNavItem(icon: Icons.yard_outlined, label: 'Garden'),
    ];

    testWidgets('renders items and reports taps', (tester) async {
      int? tappedIndex;
      await tester.pumpWidget(_wrap(
        Column(
          children: [
            const Spacer(),
            PeoniaBottomNav(
              items: items,
              currentIndex: 0,
              onSelected: (i) => tappedIndex = i,
            ),
          ],
        ),
      ));
      expect(find.text('Home'), findsOneWidget);
      expect(find.text('Garden'), findsOneWidget);
      await tester.tap(find.text('Garden'));
      expect(tappedIndex, 1);
    });

    testWidgets('highlights the current index', (tester) async {
      await tester.pumpWidget(_wrap(
        PeoniaBottomNav(items: items, currentIndex: 1, onSelected: (_) {}),
      ));
      final nav = tester.widget<NavigationBar>(find.byType(NavigationBar));
      expect(nav.selectedIndex, 1);
    });
  });
}
