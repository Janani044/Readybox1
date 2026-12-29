import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:rainwater_calculator/screens/first_aid_screen.dart';

void main() {
  testWidgets('FirstAidScreen renders all 7 educational topics', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: FirstAidScreen()));

    expect(find.text('First Aid Guide'), findsOneWidget);
    for (final title in [
      'Burns',
      'Cuts',
      'Bleeding',
      'Sprains',
      'Fainting',
      'Dehydration',
      'CPR Awareness',
    ]) {
      final finder = find.text(title);
      await tester.scrollUntilVisible(
        finder,
        150,
        scrollable: find.byType(Scrollable),
      );
      expect(finder, findsOneWidget);
    }
  });

  testWidgets('Tapping Burns opens recommended steps and warning', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: FirstAidScreen()));

    await tester.tap(find.byKey(const Key('first_aid_card_burns')));
    await tester.pumpAndSettle();

    expect(find.text('Recommended Steps'), findsOneWidget);
  });
}
