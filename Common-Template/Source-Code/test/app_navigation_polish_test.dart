import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:rainwater_calculator/screens/kit_categories_screen.dart';

void main() {
  testWidgets('Tapping a kit category opens the Emergency Checklist',
      (tester) async {
    await tester.pumpWidget(const MaterialApp(home: KitCategoriesScreen()));

    await tester.tap(find.byKey(const Key('category_card_food')));
    await tester.pumpAndSettle();

    expect(find.text('Emergency Checklist'), findsOneWidget);
  });
}
