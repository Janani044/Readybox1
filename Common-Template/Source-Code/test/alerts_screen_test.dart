import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:rainwater_calculator/screens/alerts_screen.dart';

void main() {
  testWidgets('AlertsScreen clearly identifies demonstration data and alerts',
      (tester) async {
    await tester.pumpWidget(const MaterialApp(home: AlertsScreen()));

    expect(find.text('Emergency Alerts'), findsOneWidget);
    expect(find.byKey(const Key('demo_data_banner')), findsOneWidget);
    expect(find.text('Heavy Rainfall & Flash Flood Watch'), findsOneWidget);
    expect(find.text('DEMO'), findsWidgets);
  });

  testWidgets('Severity filter chips narrow displayed alerts', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: AlertsScreen()));

    await tester.tap(find.widgetWithText(ChoiceChip, 'Info'));
    await tester.pump();

    expect(find.text('Scheduled Power Maintenance'), findsOneWidget);
    expect(find.text('Heavy Rainfall & Flash Flood Watch'), findsNothing);
  });
}
