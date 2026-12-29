import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:rainwater_calculator/screens/onboarding_screen.dart';

void main() {
  testWidgets('OnboardingScreen steps through all 3 pages to Get Started',
      (tester) async {
    var completed = false;
    await tester.pumpWidget(
      MaterialApp(
        home: OnboardingScreen(onComplete: () => completed = true),
      ),
    );

    expect(find.text('Welcome to ReadyBox'), findsOneWidget);
    expect(find.byKey(const Key('onboarding_next_button')), findsOneWidget);

    await tester.tap(find.byKey(const Key('onboarding_next_button')));
    await tester.pumpAndSettle();
    expect(find.text('Build Emergency Kits'), findsOneWidget);

    await tester.tap(find.byKey(const Key('onboarding_next_button')));
    await tester.pumpAndSettle();
    expect(find.text('Disaster Safety Ready'), findsOneWidget);
    expect(
      find.byKey(const Key('onboarding_get_started_button')),
      findsOneWidget,
    );

    await tester.tap(find.byKey(const Key('onboarding_get_started_button')));
    await tester.pump();
    expect(completed, isTrue);
  });

  testWidgets('Skip button completes onboarding immediately', (tester) async {
    var completed = false;
    await tester.pumpWidget(
      MaterialApp(
        home: OnboardingScreen(onComplete: () => completed = true),
      ),
    );

    await tester.tap(find.byKey(const Key('onboarding_skip_button')));
    await tester.pump();
    expect(completed, isTrue);
  });
}
