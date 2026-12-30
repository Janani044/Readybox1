import '../models/checklist_item.dart';
import 'offline_storage_service.dart';

/// Result returned when attempting to synchronize local data with the cloud.
class SyncResult {
  const SyncResult({
    required this.synced,
    required this.message,
  });

  final bool synced;
  final String message;
}

/// Coordinates offline-first storage and resilient cloud synchronization.
class SyncService {
  SyncService({
    required this.offlineStorage,
    required this.remoteUpload,
  });

  final OfflineStorageService offlineStorage;
  final Future<void> Function(List<ChecklistItem> items) remoteUpload;

  Future<SyncResult> saveAndSync(List<ChecklistItem> items) async {
    await offlineStorage.saveChecklist(items);
    await offlineStorage.setPendingSync(true);
    return syncPending();
  }

  Future<SyncResult> syncPending() async {
    final pending = await offlineStorage.hasPendingSync();
    if (!pending) {
      return const SyncResult(
        synced: true,
        message: 'Everything is already up to date.',
      );
    }
    final items = await offlineStorage.loadChecklist();
    try {
      await remoteUpload(items);
      await offlineStorage.setPendingSync(false);
      return const SyncResult(
        synced: true,
        message: 'Synced local changes to the cloud.',
      );
    } catch (_) {
      return const SyncResult(
        synced: false,
        message: 'Offline: changes saved locally and will sync when back online.',
      );
    }
  }
}
