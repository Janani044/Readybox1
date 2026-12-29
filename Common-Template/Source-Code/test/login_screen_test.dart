import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:rainwater_calculator/screens/login_screen.dart';

void main() {
  testWidgets('ReadyBox LoginScreen renders core fields and actions', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: LoginScreen()));

    expect(find.text('ReadyBox'), findsOneWidget);
    expect(find.text('Welcome back'), findsOneWidget);
    expect(find.byKey(const Key('login_email_field')), findsOneWidget);
    expect(find.byKey(const Key('login_password_field')), findsOneWidget);
    expect(find.byKey(const Key('toggle_password_visibility')), findsOneWidget);
    expect(find.byKey(const Key('forgot_password_button')), findsOneWidget);
    expect(find.byKey(const Key('login_submit_button')), findsOneWidget);
    expect(find.byKey(const Key('signup_nav_button')), findsOneWidget);
  });

  testWidgets('Password visibility toggle switches obscureText', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: LoginScreen()));

    final passwordField = tester.widget<TextField>(
      find.descendant(
        of: find.byKey(const Key('login_password_field')),
        matching: find.byType(TextField),
      ),
    );
    expect(passwordField.obscureText, isTrue);

    await tester.tap(find.byKey(const Key('toggle_password_visibility')));
    await tester.pump();

    final updatedField = tester.widget<TextField>(
      find.descendant(
        of: find.byKey(const Key('login_password_field')),
        matching: find.byType(TextField),
      ),
    );
    expect(updatedField.obscureText, isFalse);
  });

  testWidgets('Validates email and password before submitting', (tester) async {
    var loggedIn = false;
    await tester.pumpWidget(
      MaterialApp(home: LoginScreen(onLoginSuccess: () => loggedIn = true)),
    );

    final submitButton = find.byKey(const Key('login_submit_button'));
    await tester.ensureVisible(submitButton);
    await tester.tap(submitButton);
    await tester.pump();

    expect(find.text('Please enter your email address'), findsOneWidget);
    expect(find.text('Please enter your password'), findsOneWidget);
    expect(loggedIn, isFalse);

    await tester.enterText(
      find.byKey(const Key('login_email_field')),
      'user@readybox.app',
    );
    await tester.enterText(
      find.byKey(const Key('login_password_field')),
      'secret123',
    );
    await tester.ensureVisible(submitButton);
    await tester.tap(submitButton);
    await tester.pump(const Duration(milliseconds: 300));

    expect(loggedIn, isTrue);
  });

  testWidgets('Triggers forgot password and sign-up callbacks', (tester) async {
    var forgotTapped = false;
    var signUpTapped = false;

    await tester.pumpWidget(
      MaterialApp(
        home: LoginScreen(
          onForgotPassword: () => forgotTapped = true,
          onSignUp: () => signUpTapped = true,
        ),
      ),
    );

    final forgotButton = find.byKey(const Key('forgot_password_button'));
    await tester.ensureVisible(forgotButton);
    await tester.tap(forgotButton);
    final signUpButton = find.byKey(const Key('signup_nav_button'));
    await tester.ensureVisible(signUpButton);
    await tester.tap(signUpButton);
    await tester.pump();

    expect(forgotTapped, isTrue);
    expect(signUpTapped, isTrue);
  });
}
