import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:rainwater_calculator/screens/settings_screen.dart';

void main() {
  testWidgets('SettingsScreen toggles dark mode and opens Privacy/About dialogs',
      (tester) async {
    bool? darkMode;
    await tester.pumpWidget(
      MaterialApp(
        home: SettingsScreen(onThemeChanged: (v) => darkMode = v),
      ),
    );

    await tester.tap(find.byKey(const Key('toggle_dark_mode')));
    await tester.pump();
    expect(darkMode, isTrue);

    await tester.drag(find.byType(ListView), const Offset(0, -300));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('privacy_policy_tile')));
    await tester.pumpAndSettle();
    expect(find.text('Privacy Policy'), findsWidgets);
    await tester.tap(find.text('Close'));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('about_readybox_tile')));
    await tester.pumpAndSettle();
    expect(find.text('About ReadyBox'), findsWidgets);
  });
}
