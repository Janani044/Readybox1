enum NotificationKind {
  kitReview,
  pendingSupplies,
  documentExpiry;

  String get label {
    switch (this) {
      case NotificationKind.kitReview:
        return 'Kit Review';
      case NotificationKind.pendingSupplies:
        return 'Pending Supplies';
      case NotificationKind.documentExpiry:
        return 'Document Expiry';
    }
  }
}

class LocalNotificationItem {
  const LocalNotificationItem({
    required this.id,
    required this.title,
    required this.body,
    required this.kind,
    required this.scheduledAt,
    this.isRead = false,
  });

  final String id;
  final String title;
  final String body;
  final NotificationKind kind;
  final DateTime scheduledAt;
  final bool isRead;

  LocalNotificationItem copyWith({bool? isRead}) => LocalNotificationItem(
        id: id,
        title: title,
        body: body,
        kind: kind,
        scheduledAt: scheduledAt,
        isRead: isRead ?? this.isRead,
      );
}

/// Manages local reminder notifications for ReadyBox.
class NotificationService {
  NotificationService({List<LocalNotificationItem>? seed})
      : _items = List<LocalNotificationItem>.from(seed ?? defaultReminders);

  final List<LocalNotificationItem> _items;

  List<LocalNotificationItem> get items => List.unmodifiable(_items);
  int get unreadCount => _items.where((i) => !i.isRead).length;

  void scheduleReminder(LocalNotificationItem item) {
    _items.removeWhere((existing) => existing.id == item.id);
    _items.add(item);
  }

  void cancelReminder(String id) {
    _items.removeWhere((existing) => existing.id == id);
  }

  void markAsRead(String id) {
    final idx = _items.indexWhere((i) => i.id == id);
    if (idx != -1) {
      _items[idx] = _items[idx].copyWith(isRead: true);
    }
  }

  void markAllAsRead() {
    for (var i = 0; i < _items.length; i++) {
      _items[i] = _items[i].copyWith(isRead: true);
    }
  }

  static final List<LocalNotificationItem> defaultReminders = [
    LocalNotificationItem(
      id: 'rem_kit_review',
      title: 'Monthly Emergency Kit Review',
      body: 'Check water expiry dates, flashlight batteries, and first aid supplies.',
      kind: NotificationKind.kitReview,
      scheduledAt: DateTime(2027, 1, 1, 9, 0),
    ),
    LocalNotificationItem(
      id: 'rem_pending_supplies',
      title: 'Pending Supplies Alert',
      body: 'You still have unpacked items in your emergency checklist.',
      kind: NotificationKind.pendingSupplies,
      scheduledAt: DateTime(2026, 12, 31, 10, 0),
    ),
    LocalNotificationItem(
      id: 'rem_doc_expiry',
      title: 'Document Expiry Reminder',
      body: 'Your Health Insurance Policy expires soon. Review and renew in Document Manager.',
      kind: NotificationKind.documentExpiry,
      scheduledAt: DateTime(2027, 1, 10, 8, 30),
    ),
  ];
}
