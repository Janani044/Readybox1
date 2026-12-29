import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:rainwater_calculator/screens/register_screen.dart';

void main() {
  testWidgets('RegisterScreen renders all required fields', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: RegisterScreen()));

    expect(find.text('Create account'), findsOneWidget);
    expect(find.byKey(const Key('register_name_field')), findsOneWidget);
    expect(find.byKey(const Key('register_email_field')), findsOneWidget);
    expect(find.byKey(const Key('register_password_field')), findsOneWidget);
    expect(
      find.byKey(const Key('register_confirm_password_field')),
      findsOneWidget,
    );
    expect(find.byKey(const Key('register_submit_button')), findsOneWidget);
    expect(find.byKey(const Key('back_to_login_button')), findsOneWidget);
  });

  testWidgets('Validates empty fields and mismatched passwords', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: RegisterScreen()));

    final submitButton = find.byKey(const Key('register_submit_button'));
    await tester.ensureVisible(submitButton);
    await tester.tap(submitButton);
    await tester.pump();

    expect(find.text('Please enter your full name'), findsOneWidget);
    expect(find.text('Please enter your email address'), findsOneWidget);
    expect(
      find.text('Password must be at least 6 characters'),
      findsOneWidget,
    );
    expect(find.text('Please confirm your password'), findsOneWidget);

    await tester.enterText(
      find.byKey(const Key('register_name_field')),
      'Janani',
    );
    await tester.enterText(
      find.byKey(const Key('register_email_field')),
      'janani@readybox.app',
    );
    await tester.enterText(
      find.byKey(const Key('register_password_field')),
      'secret123',
    );
    await tester.enterText(
      find.byKey(const Key('register_confirm_password_field')),
      'different',
    );
    await tester.ensureVisible(submitButton);
    await tester.tap(submitButton);
    await tester.pump();

    expect(find.text('Passwords do not match'), findsOneWidget);
  });

  testWidgets('Triggers back to login callback', (tester) async {
    var wentBack = false;
    await tester.pumpWidget(
      MaterialApp(
        home: RegisterScreen(onBackToLogin: () => wentBack = true),
      ),
    );

    final backButton = find.byKey(const Key('back_to_login_button'));
    await tester.ensureVisible(backButton);
    await tester.tap(backButton);
    await tester.pump();

    expect(wentBack, isTrue);
  });
}
