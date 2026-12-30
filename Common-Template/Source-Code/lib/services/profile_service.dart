import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/user_profile.dart';

/// Reads and writes user profile details under `users/{uid}` in Cloud Firestore.
class ProfileService {
  ProfileService({FirebaseFirestore? firestore})
      : _firestore = firestore; // ignore: prefer_initializing_formals

  final FirebaseFirestore? _firestore;

  FirebaseFirestore get _db => _firestore ?? FirebaseFirestore.instance;

  Future<UserProfile> loadProfile(String uid) async {
    try {
      final snap = await _db.collection('users').doc(uid).get();
      if (!snap.exists || snap.data() == null) {
        return UserProfile.demo;
      }
      return UserProfile.fromMap(snap.data()!);
    } catch (_) {
      return UserProfile.demo;
    }
  }

  Future<void> saveProfile(UserProfile profile) async {
    try {
      await _db
          .collection('users')
          .doc(profile.uid)
          .set(profile.toMap(), SetOptions(merge: true));
    } catch (_) {
      // Allow local UI use when Firestore is not configured.
    }
  }
}
