import 'package:flutter_test/flutter_test.dart';
import 'package:rainwater_calculator/models/checklist_item.dart';
import 'package:rainwater_calculator/services/offline_storage_service.dart';
import 'package:rainwater_calculator/services/sync_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('OfflineStorageService saves and restores checklist items', () async {
    final storage = OfflineStorageService();
    const items = [
      ChecklistItem(
        id: 'w1',
        name: 'Drinking Water',
        category: 'Water',
        quantity: 4,
        isPacked: true,
      ),
    ];

    await storage.saveChecklist(items);
    final restored = await storage.loadChecklist();
    expect(restored.length, 1);
    expect(restored.first.name, 'Drinking Water');
    expect(restored.first.isPacked, isTrue);
  });

  test('SyncService retains pending flag on network failure and syncs on retry',
      () async {
    final storage = OfflineStorageService();
    var shouldFail = true;
    List<ChecklistItem>? uploaded;

    final sync = SyncService(
      offlineStorage: storage,
      remoteUpload: (items) async {
        if (shouldFail) throw Exception('No network');
        uploaded = items;
      },
    );

    const items = [
      ChecklistItem(id: 'f1', name: 'Food', category: 'Food', quantity: 2),
    ];

    final first = await sync.saveAndSync(items);
    expect(first.synced, isFalse);
    expect(await storage.hasPendingSync(), isTrue);

    shouldFail = false;
    final second = await sync.syncPending();
    expect(second.synced, isTrue);
    expect(await storage.hasPendingSync(), isFalse);
    expect(uploaded?.first.id, 'f1');
  });
}
