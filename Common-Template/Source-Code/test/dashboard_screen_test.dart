import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:rainwater_calculator/screens/dashboard_screen.dart';

void main() {
  testWidgets('DashboardScreen renders welcome, progress, quick actions, and shortcuts',
      (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: DashboardScreen(
          userName: 'Janani',
          preparednessPercent: 0.72,
          packedItems: 18,
          totalItems: 25,
        ),
      ),
    );

    expect(find.text('Welcome back,'), findsOneWidget);
    expect(find.text('Janani'), findsOneWidget);
    expect(find.text('Preparedness Progress'), findsOneWidget);
    expect(find.text('72%'), findsOneWidget);
    expect(find.text('18 of 25 essential items packed'), findsOneWidget);
    expect(find.text('Quick Actions'), findsOneWidget);
    expect(find.text('Emergency Kit'), findsOneWidget);
    expect(find.text('Emergency Shortcuts'), findsOneWidget);
    expect(find.text('Call Emergency Services'), findsOneWidget);
  });

  testWidgets('Quick action and emergency shortcut callbacks fire', (tester) async {
    String? lastAction;
    String? lastShortcut;

    await tester.pumpWidget(
      MaterialApp(
        home: DashboardScreen(
          onQuickAction: (action) => lastAction = action,
          onEmergencyShortcut: (shortcut) => lastShortcut = shortcut,
        ),
      ),
    );

    await tester.ensureVisible(find.text('Checklist'));
    await tester.tap(find.text('Checklist'));
    await tester.pump();
    expect(lastAction, 'Checklist');

    await tester.ensureVisible(find.byKey(const Key('shortcut_call_emergency')));
    await tester.tap(find.byKey(const Key('shortcut_call_emergency')));
    await tester.pump();
    expect(lastShortcut, 'Call Emergency Services');
  });
}
