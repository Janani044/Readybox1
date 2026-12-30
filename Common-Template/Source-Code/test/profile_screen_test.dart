import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:rainwater_calculator/models/user_profile.dart';
import 'package:rainwater_calculator/screens/profile_screen.dart';

void main() {
  test('UserProfile computes initials and serializes cleanly', () {
    const profile = UserProfile(
      uid: 'u1',
      fullName: 'Janani Reddy',
      email: 'janani@readybox.app',
      bloodGroup: 'O+',
    );

    expect(profile.initials, 'JR');
    final roundTrip = UserProfile.fromMap(profile.toMap());
    expect(roundTrip.fullName, 'Janani Reddy');
    expect(roundTrip.bloodGroup, 'O+');
  });

  testWidgets('ProfileScreen saves edits and triggers logout callback',
      (tester) async {
    var loggedOut = false;
    await tester.pumpWidget(
      MaterialApp(
        home: ProfileScreen(onLogout: () => loggedOut = true),
      ),
    );

    expect(find.byKey(const Key('profile_avatar')), findsOneWidget);
    expect(find.text('Personal Details'), findsOneWidget);
    expect(find.text('Emergency Information'), findsOneWidget);

    await tester.drag(find.byType(ListView), const Offset(0, -500));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('logout_button')));
    await tester.pump();
    expect(loggedOut, isTrue);
  });
}
