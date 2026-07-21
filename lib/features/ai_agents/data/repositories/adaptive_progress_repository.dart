import 'package:your_job/core/storage/offline_storage.dart';

/// Repository to persist adaptive progress both locally and remotely.
class AdaptiveProgressRepository {
  final OfflineStorageService _offlineStorage;

  AdaptiveProgressRepository(this._offlineStorage);

  /// Saves the user's new adaptive score.
  Future<void> saveAdaptiveScore(String userId, double newScore) async {
    // 1. Save locally via Hive
    await _offlineStorage.saveAdaptiveScore(newScore);

    // 2. TODO: Sync to Firestore
    // e.g. FirebaseFirestore.instance.collection('users').doc(userId).update({'dynamicScore': newScore});
  }

  /// Retrieves the current adaptive score.
  Future<double> getAdaptiveScore(String userId) async {
    // 1. Try local cache
    final localScore = _offlineStorage.getAdaptiveScore();
    if (localScore != null) return localScore;

    // 2. fallback to default
    return 0.2; // default beginner score
  }

  /// Saves chapter progress.
  Future<void> saveChapterProgress(String userId, String chapterId, double progress) async {
    await _offlineStorage.saveChapterProgress(chapterId, progress);
    
    // TODO: Sync to Firestore
  }
}
