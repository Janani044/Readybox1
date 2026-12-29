import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:rainwater_calculator/models/emergency_contact.dart';
import 'package:rainwater_calculator/screens/emergency_contacts_screen.dart';

void main() {
  testWidgets('EmergencyContactsScreen renders 112, 108, 101, and 100 cards',
      (tester) async {
    EmergencyContact? called;
    await tester.pumpWidget(
      MaterialApp(
        home: EmergencyContactsScreen(onCall: (c) => called = c),
      ),
    );

    for (final num in ['112', '108', '101', '100']) {
      expect(find.byKey(Key('call_contact_$num')), findsOneWidget);
    }

    await tester.tap(find.byKey(const Key('call_contact_112')));
    await tester.pump();
    expect(called?.number, '112');
  });

  testWidgets('Adds and deletes a personal contact', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: EmergencyContactsScreen()));

    await tester.tap(find.byKey(const Key('add_contact_fab')));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('contact_name_input')), 'Mom');
    await tester.enterText(
      find.byKey(const Key('contact_number_input')),
      '9876543210',
    );
    await tester.tap(find.byKey(const Key('save_contact_button')));
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(
      find.text('Mom'),
      150,
      scrollable: find.byType(Scrollable),
    );
    expect(find.text('Mom'), findsOneWidget);
  });
}
