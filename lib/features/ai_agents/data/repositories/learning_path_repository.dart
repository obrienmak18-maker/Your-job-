import 'package:your_job/core/storage/offline_storage.dart';

/// Repository to persist the dynamic learning path both locally and remotely.
class LearningPathRepository {
  final OfflineStorageService _offlineStorage;

  LearningPathRepository(this._offlineStorage);

  /// Saves the user's generated or updated learning path.
  Future<void> saveLearningPath(String userId, Map<String, dynamic> path) async {
    // 1. Save locally via Hive
    await _offlineStorage.saveLearningPath(path);

    // 2. TODO: Sync to Firestore
    // e.g. FirebaseFirestore.instance.collection('users').doc(userId).collection('learning').doc('path').set(path);
  }

  /// Retrieves the current learning path.
  Future<Map<String, dynamic>?> getLearningPath(String userId) async {
    // 1. Try local cache
    final localPath = _offlineStorage.getLearningPath();
    if (localPath != null) return localPath;

    // 2. TODO: Fetch from Firestore
    return null;
  }
}
