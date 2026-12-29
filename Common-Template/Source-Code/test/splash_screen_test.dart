import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:rainwater_calculator/screens/splash_screen.dart';

void main() {
  testWidgets('SplashScreen displays ReadyBox logo and tagline', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: SplashScreen(
          duration: const Duration(milliseconds: 500),
          onComplete: (_) {},
        ),
      ),
    );

    expect(find.byKey(const Key('splash_logo')), findsOneWidget);
    expect(find.text('ReadyBox'), findsOneWidget);
    expect(find.text('Be Prepared, Stay Safe.'), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 600));
  });

  testWidgets('SplashScreen navigates based on authenticated state', (tester) async {
    bool? result;
    await tester.pumpWidget(
      MaterialApp(
        home: SplashScreen(
          duration: const Duration(milliseconds: 300),
          isAuthenticatedResolver: () => true,
          onComplete: (authenticated) => result = authenticated,
        ),
      ),
    );

    await tester.pump(const Duration(milliseconds: 350));
    expect(result, isTrue);
  });

  testWidgets('SplashScreen navigates to login when unauthenticated', (tester) async {
    bool? result;
    await tester.pumpWidget(
      MaterialApp(
        home: SplashScreen(
          duration: const Duration(milliseconds: 300),
          isAuthenticatedResolver: () => false,
          onComplete: (authenticated) => result = authenticated,
        ),
      ),
    );

    await tester.pump(const Duration(milliseconds: 350));
    expect(result, isFalse);
  });
}
