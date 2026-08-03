// Widgetbook smoke test — just verifies the app builds.
import 'package:flutter_test/flutter_test.dart';

import 'package:peonia_widgetbook/main.dart';

void main() {
  testWidgets('PeoniaWidgetbook builds without error', (WidgetTester tester) async {
    await tester.pumpWidget(const PeoniaWidgetbook());
    expect(find.byType(PeoniaWidgetbook), findsOneWidget);
  });
}
