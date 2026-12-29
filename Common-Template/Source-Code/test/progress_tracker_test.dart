import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:rainwater_calculator/models/checklist_item.dart';
import 'package:rainwater_calculator/screens/progress_tracker_screen.dart';
import 'package:rainwater_calculator/utils/progress_tracker.dart';

void main() {
  const sampleItems = [
    ChecklistItem(id: '1', name: 'Water', category: 'Water', quantity: 2, isPacked: true),
    ChecklistItem(id: '2', name: 'Filter', category: 'Water', quantity: 1, isPacked: false),
    ChecklistItem(id: '3', name: 'Bandages', category: 'First Aid', quantity: 1, isPacked: true),
    ChecklistItem(id: '4', name: 'Cans', category: 'Food', quantity: 4, isPacked: false),
  ];

  test('ProgressTracker calculates overall and category-wise progress', () {
    final summary = ProgressTracker.calculate(sampleItems);

    expect(summary.totalItems, 4);
    expect(summary.completedItems, 2);
    expect(summary.pendingItems, 2);
    expect(summary.percentage, 50);

    final firstAid = summary.byCategory.firstWhere((c) => c.category == 'First Aid');
    expect(firstAid.completed, 1);
    expect(firstAid.pending, 0);
    expect(firstAid.percentage, 100);

    final water = summary.byCategory.firstWhere((c) => c.category == 'Water');
    expect(water.completed, 1);
    expect(water.pending, 1);
    expect(water.percentage, 50);
  });

  testWidgets('ProgressTrackerScreen renders summary and category cards', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: ProgressTrackerScreen(items: sampleItems)),
    );

    expect(find.text('Overall Readiness'), findsOneWidget);
    expect(find.text('50%'), findsWidgets);
    expect(find.text('Completed'), findsOneWidget);
    expect(find.text('Pending'), findsOneWidget);
    expect(find.text('First Aid'), findsOneWidget);
    expect(find.text('Water'), findsOneWidget);
    expect(find.text('Food'), findsOneWidget);
  });
}
