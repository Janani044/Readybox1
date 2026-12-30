import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:rainwater_calculator/screens/global_search_screen.dart';

void main() {
  testWidgets('GlobalSearchScreen filters across items, guides, first aid, and contacts',
      (tester) async {
    await tester.pumpWidget(const MaterialApp(home: GlobalSearchScreen()));

    await tester.enterText(find.byKey(const Key('global_search_input')), 'Floods');
    await tester.pump();
    expect(find.text('Floods'), findsWidgets);

    await tester.enterText(find.byKey(const Key('global_search_input')), '112');
    await tester.pump();
    expect(find.text('National Emergency (112)'), findsOneWidget);
  });

  testWidgets('Tapping a search result navigates to its detail screen',
      (tester) async {
    await tester.pumpWidget(const MaterialApp(home: GlobalSearchScreen()));

    await tester.enterText(find.byKey(const Key('global_search_input')), 'Burns');
    await tester.pump();

    await tester.tap(find.byKey(const Key('search_result_aid_burns')));
    await tester.pumpAndSettle();

    expect(find.text('Recommended Steps'), findsOneWidget);
  });
}
