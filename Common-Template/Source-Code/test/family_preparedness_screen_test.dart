import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:rainwater_calculator/screens/family_preparedness_screen.dart';

void main() {
  testWidgets('FamilyPreparednessScreen renders members, meeting points, and plan',
      (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: FamilyPreparednessScreen()),
    );

    expect(find.text('Family Preparedness'), findsOneWidget);
    expect(find.text('Family Members'), findsOneWidget);
    expect(find.text('Meeting Points'), findsOneWidget);
    expect(find.text('Communication Plan'), findsOneWidget);
  });

  testWidgets('Adds a new family member via dialog', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: FamilyPreparednessScreen()),
    );

    await tester.tap(find.byKey(const Key('add_family_member_button')));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('member_name_input')), 'Dad');
    await tester.enterText(
      find.byKey(const Key('member_phone_input')),
      '9876543211',
    );
    await tester.tap(find.byKey(const Key('save_member_button')));
    await tester.pumpAndSettle();

    expect(find.text('Dad'), findsOneWidget);
  });
}
