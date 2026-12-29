import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:rainwater_calculator/models/kit_category.dart';
import 'package:rainwater_calculator/screens/kit_categories_screen.dart';

void main() {
  testWidgets('KitCategoriesScreen renders all 7 emergency kit categories',
      (tester) async {
    await tester.pumpWidget(const MaterialApp(home: KitCategoriesScreen()));

    expect(find.text('Emergency Kit Categories'), findsOneWidget);
    for (final name in [
      'Food',
      'Water',
      'First Aid',
      'Documents',
      'Communication',
      'Clothing',
      'Hygiene',
    ]) {
      final finder = find.text(name);
      await tester.scrollUntilVisible(
        finder,
        200,
        scrollable: find.byType(Scrollable),
      );
      expect(finder, findsOneWidget);
    }
  });

  testWidgets('Tapping a category card fires onCategoryTap', (tester) async {
    KitCategory? tapped;
    await tester.pumpWidget(
      MaterialApp(
        home: KitCategoriesScreen(onCategoryTap: (cat) => tapped = cat),
      ),
    );

    await tester.tap(find.byKey(const Key('category_card_food')));
    await tester.pump();

    expect(tapped?.id, 'food');
  });
}
