import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:rainwater_calculator/models/checklist_item.dart';
import 'package:rainwater_calculator/screens/checklist_screen.dart';

void main() {
  testWidgets('ChecklistScreen toggles packed state and updates progress',
      (tester) async {
    const items = [
      ChecklistItem(
        id: 'water',
        name: 'Drinking Water',
        category: 'Water',
        quantity: 2,
        unit: 'gal',
        isPacked: false,
      ),
      ChecklistItem(
        id: 'food',
        name: 'Canned Food',
        category: 'Food',
        quantity: 4,
        unit: 'cans',
        isPacked: true,
      ),
    ];

    await tester.pumpWidget(
      const MaterialApp(home: ChecklistScreen(initialItems: items)),
    );

    expect(find.text('50% packed'), findsOneWidget);
    expect(find.text('1 of 2 essential items packed'), findsOneWidget);

    await tester.tap(find.byKey(const Key('checkbox_water')));
    await tester.pump();

    expect(find.text('100% packed'), findsOneWidget);
    expect(find.text('2 of 2 essential items packed'), findsOneWidget);
  });

  testWidgets('ChecklistScreen increments and decrements item quantity',
      (tester) async {
    const items = [
      ChecklistItem(
        id: 'water',
        name: 'Drinking Water',
        category: 'Water',
        quantity: 2,
      ),
    ];

    await tester.pumpWidget(
      const MaterialApp(home: ChecklistScreen(initialItems: items)),
    );

    expect(find.text('2'), findsOneWidget);

    await tester.tap(find.byKey(const Key('inc_water')));
    await tester.pump();
    expect(find.text('3'), findsOneWidget);

    await tester.tap(find.byKey(const Key('dec_water')));
    await tester.pump();
    expect(find.text('2'), findsOneWidget);
  });

  testWidgets('ChecklistScreen adds, edits, and deletes items with confirmation',
      (tester) async {
    const items = [
      ChecklistItem(
        id: 'water',
        name: 'Drinking Water',
        category: 'Water',
        quantity: 2,
      ),
    ];

    await tester.pumpWidget(
      const MaterialApp(home: ChecklistScreen(initialItems: items)),
    );

    // Add item
    await tester.tap(find.byKey(const Key('add_item_fab')));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('item_name_input')), 'Radio');
    await tester.enterText(find.byKey(const Key('item_qty_input')), '1');
    await tester.tap(find.byKey(const Key('save_item_button')));
    await tester.pumpAndSettle();
    expect(find.text('Radio'), findsOneWidget);

    // Edit item
    await tester.tap(find.byKey(const Key('edit_water')));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const Key('item_name_input')),
      'Bottled Water',
    );
    await tester.tap(find.byKey(const Key('save_item_button')));
    await tester.pumpAndSettle();
    expect(find.text('Bottled Water'), findsOneWidget);

    // Delete item with confirmation dialog
    await tester.tap(find.byKey(const Key('delete_water')));
    await tester.pumpAndSettle();
    expect(find.text('Delete item?'), findsOneWidget);
    await tester.tap(find.byKey(const Key('confirm_delete_button')));
    await tester.pumpAndSettle();
    expect(find.text('Bottled Water'), findsNothing);
  });
}
