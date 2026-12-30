import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/family_plan.dart';

/// Persists a user's family preparedness plan securely under
/// `users/{userId}/family_plan/default` in Cloud Firestore.
class FamilyPlanService {
  FamilyPlanService({FirebaseFirestore? firestore})
      : _firestore = firestore; // ignore: prefer_initializing_formals

  final FirebaseFirestore? _firestore;

  FirebaseFirestore get _db => _firestore ?? FirebaseFirestore.instance;

  DocumentReference<Map<String, dynamic>> _doc(String userId) {
    return _db
        .collection('users')
        .doc(userId)
        .collection('family_plan')
        .doc('default');
  }

  Future<FamilyPlan> loadPlan(String userId) async {
    try {
      final snap = await _doc(userId).get();
      if (!snap.exists || snap.data() == null) {
        return FamilyPlan.defaults;
      }
      return FamilyPlan.fromMap(snap.data()!);
    } catch (_) {
      return FamilyPlan.defaults;
    }
  }

  Future<void> savePlan(String userId, FamilyPlan plan) async {
    try {
      await _doc(userId).set(plan.toMap(), SetOptions(merge: true));
    } catch (_) {
      // Allow local UI use when Firestore is not configured.
    }
  }
}
