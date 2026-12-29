import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:rainwater_calculator/screens/forgot_password_screen.dart';

void main() {
  testWidgets('ForgotPasswordScreen renders email field and actions', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: ForgotPasswordScreen()));

    expect(find.text('Reset password'), findsOneWidget);
    expect(find.byKey(const Key('forgot_email_field')), findsOneWidget);
    expect(find.byKey(const Key('send_reset_button')), findsOneWidget);
    expect(find.byKey(const Key('reset_back_to_login_button')), findsOneWidget);
  });

  testWidgets('Validates empty and invalid email addresses', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: ForgotPasswordScreen()));

    await tester.tap(find.byKey(const Key('send_reset_button')));
    await tester.pump();
    expect(find.text('Please enter your email address'), findsOneWidget);

    await tester.enterText(
      find.byKey(const Key('forgot_email_field')),
      'not-an-email',
    );
    await tester.tap(find.byKey(const Key('send_reset_button')));
    await tester.pump();
    expect(find.text('Enter a valid email address'), findsOneWidget);
  });

  testWidgets('Triggers back to login callback', (tester) async {
    var wentBack = false;
    await tester.pumpWidget(
      MaterialApp(
        home: ForgotPasswordScreen(onBackToLogin: () => wentBack = true),
      ),
    );

    await tester.tap(find.byKey(const Key('reset_back_to_login_button')));
    await tester.pump();

    expect(wentBack, isTrue);
  });
}
