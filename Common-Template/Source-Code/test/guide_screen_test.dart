import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:rainwater_calculator/screens/guide_screen.dart';

void main() {
  testWidgets('GuideScreen renders all 7 disaster guides', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: GuideScreen()));

    expect(find.text('Disaster Guides'), findsOneWidget);
    for (final title in [
      'Floods',
      'Earthquakes',
      'Cyclones',
      'Fires',
      'Landslides',
      'Thunderstorms',
      'Heatwaves',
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

  testWidgets('Tapping a disaster guide opens Before/During/After details',
      (tester) async {
    await tester.pumpWidget(const MaterialApp(home: GuideScreen()));

    await tester.tap(find.byKey(const Key('guide_card_floods')));
    await tester.pumpAndSettle();

    expect(find.text('Before'), findsOneWidget);
    expect(find.text('During'), findsOneWidget);
    expect(find.text('After'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Precautions'),
      150,
      scrollable: find.byType(Scrollable),
    );
    expect(find.text('Precautions'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text("Do's"),
      150,
      scrollable: find.byType(Scrollable),
    );
    expect(find.text("Do's"), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text("Don'ts"),
      150,
      scrollable: find.byType(Scrollable),
    );
    expect(find.text("Don'ts"), findsOneWidget);
  });
}
