import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/checklist_item.dart';

/// Reliable local storage for essential ReadyBox data using SharedPreferences.
class OfflineStorageService {
  static const _kChecklist = 'offline_checklist_items';
  static const _kPendingSync = 'offline_pending_sync';

  Future<void> saveChecklist(List<ChecklistItem> items) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(items.map((i) => i.toMap()).toList());
    await prefs.setString(_kChecklist, encoded);
  }

  Future<List<ChecklistItem>> loadChecklist() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_kChecklist);
    if (raw == null || raw.isEmpty) {
      return List<ChecklistItem>.from(ChecklistItem.defaults);
    }
    try {
      final decoded = jsonDecode(raw) as List<dynamic>;
      return decoded
          .map((e) => ChecklistItem.fromMap(Map<String, dynamic>.from(e as Map)))
          .toList();
    } catch (_) {
      return List<ChecklistItem>.from(ChecklistItem.defaults);
    }
  }

  Future<void> setPendingSync(bool pending) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_kPendingSync, pending);
  }

  Future<bool> hasPendingSync() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_kPendingSync) ?? false;
  }
}
