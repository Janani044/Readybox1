import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/checklist_item.dart';

/// Persists emergency checklist items to Cloud Firestore under
/// `users/{userId}/checklist/{itemId}`.
class ChecklistService {
  ChecklistService({FirebaseFirestore? firestore})
      : _firestore = firestore; // ignore: prefer_initializing_formals

  final FirebaseFirestore? _firestore;

  FirebaseFirestore get _db => _firestore ?? FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> _collection(String userId) {
    return _db.collection('users').doc(userId).collection('checklist');
  }

  Future<List<ChecklistItem>> loadItems(String userId) async {
    try {
      final snapshot = await _collection(userId).get();
      if (snapshot.docs.isEmpty) {
        return List<ChecklistItem>.from(ChecklistItem.defaults);
      }
      return snapshot.docs
          .map((doc) => ChecklistItem.fromMap(doc.data()))
          .toList();
    } catch (_) {
      return List<ChecklistItem>.from(ChecklistItem.defaults);
    }
  }

  Future<void> saveItem(String userId, ChecklistItem item) async {
    try {
      await _collection(userId).doc(item.id).set(
            item.toMap(),
            SetOptions(merge: true),
          );
    } catch (_) {
      // Allow offline/local UI updates when Firestore is not configured.
    }
  }

  Future<void> deleteItem(String userId, String itemId) async {
    try {
      await _collection(userId).doc(itemId).delete();
    } catch (_) {
      // Allow offline/local UI updates when Firestore is not configured.
    }
  }

  Future<void> saveAll(String userId, List<ChecklistItem> items) async {
    try {
      final batch = _db.batch();
      final col = _collection(userId);
      for (final item in items) {
        batch.set(col.doc(item.id), item.toMap(), SetOptions(merge: true));
      }
      await batch.commit();
    } catch (_) {
      // Non-fatal in unconfigured environments.
    }
  }
}
