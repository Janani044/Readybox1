import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:rainwater_calculator/screens/notifications_screen.dart';
import 'package:rainwater_calculator/services/notification_service.dart';

void main() {
  test('NotificationService schedules, reads, and cancels reminders', () {
    final service = NotificationService(seed: []);
    expect(service.items, isEmpty);

    service.scheduleReminder(
      LocalNotificationItem(
        id: 'n1',
        title: 'Kit Review',
        body: 'Review your emergency kit.',
        kind: NotificationKind.kitReview,
        scheduledAt: DateTime(2027, 1, 1),
      ),
    );
    expect(service.items.length, 1);
    expect(service.unreadCount, 1);

    service.markAsRead('n1');
    expect(service.unreadCount, 0);

    service.cancelReminder('n1');
    expect(service.items, isEmpty);
  });

  testWidgets('NotificationsScreen displays reminders and marks all read',
      (tester) async {
    final service = NotificationService();
    await tester.pumpWidget(
      MaterialApp(home: NotificationsScreen(service: service)),
    );

    expect(find.text('Monthly Emergency Kit Review'), findsOneWidget);
    expect(find.text('Pending Supplies Alert'), findsOneWidget);
    expect(find.text('Document Expiry Reminder'), findsOneWidget);

    await tester.tap(find.byKey(const Key('mark_all_read_button')));
    await tester.pump();
    expect(service.unreadCount, 0);
  });
}
