import 'package:material_ui/material_ui.dart';

import '../services/notification_service.dart';
import '../theme/app_theme.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({
    super.key,
    this.service,
  });

  final NotificationService? service;

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  late final NotificationService _service;

  @override
  void initState() {
    super.initState();
    _service = widget.service ?? NotificationService();
  }

  IconData _iconFor(NotificationKind kind) {
    switch (kind) {
      case NotificationKind.kitReview:
        return Icons.inventory_2_outlined;
      case NotificationKind.pendingSupplies:
        return Icons.checklist_rounded;
      case NotificationKind.documentExpiry:
        return Icons.description_outlined;
    }
  }

  @override
  Widget build(BuildContext context) {
    final items = _service.items;

    return Scaffold(
      backgroundColor: AppTheme.surfaceLight,
      appBar: AppBar(
        title: const Text(
          'Notifications',
          style: TextStyle(fontWeight: FontWeight.w800, color: AppTheme.navy),
        ),
        backgroundColor: AppTheme.white,
        elevation: 0,
        actions: [
          if (_service.unreadCount > 0)
            TextButton(
              key: const Key('mark_all_read_button'),
              onPressed: () => setState(() => _service.markAllAsRead()),
              style: TextButton.styleFrom(foregroundColor: AppTheme.teal),
              child: const Text('Mark all read'),
            ),
        ],
      ),
      body: SafeArea(
        child: items.isEmpty
            ? const Center(
                child: Text(
                  'No scheduled reminders.',
                  style: TextStyle(color: Color(0xFF64748B)),
                ),
              )
            : ListView.separated(
                padding: const EdgeInsets.all(20),
                itemCount: items.length,
                separatorBuilder: (_, _) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final item = items[index];
                  return Material(
                    color: item.isRead
                        ? AppTheme.white
                        : const Color(0xFFF0FDFA),
                    borderRadius: BorderRadius.circular(18),
                    child: InkWell(
                      key: Key('notification_${item.id}'),
                      borderRadius: BorderRadius.circular(18),
                      onTap: () => setState(() => _service.markAsRead(item.id)),
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(
                            color: item.isRead
                                ? const Color(0xFFE2E8F0)
                                : AppTheme.teal,
                          ),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: const Color(0xFFCCFBF1),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Icon(
                                _iconFor(item.kind),
                                color: AppTheme.teal,
                                size: 22,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item.kind.label,
                                    style: const TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w700,
                                      color: AppTheme.teal,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    item.title,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w800,
                                      fontSize: 14,
                                      color: AppTheme.navy,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    item.body,
                                    style: const TextStyle(
                                      fontSize: 13,
                                      color: Color(0xFF475569),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            IconButton(
                              key: Key('dismiss_${item.id}'),
                              tooltip: 'Dismiss reminder',
                              icon: const Icon(
                                Icons.close,
                                size: 18,
                                color: Color(0xFF64748B),
                              ),
                              onPressed: () =>
                                  setState(() => _service.cancelReminder(item.id)),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
      ),
    );
  }
}
