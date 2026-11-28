import 'package:hive_ce/hive_ce.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';

/// Offline storage service using Hive.
/// Caches user data, courses, and progress for offline access.
class OfflineStorageService {
  static const String _userBox = 'user_box';
  static const String _coursesBox = 'courses_box';
  static const String _progressBox = 'progress_box';
  static const String _cacheBox = 'cache_box';

  /// Initialize Hive and open boxes.
  static Future<void> initialize() async {
    await Hive.initFlutter();
    await Hive.openBox(_userBox);
    await Hive.openBox(_coursesBox);
    await Hive.openBox(_progressBox);
    await Hive.openBox(_cacheBox);
  }

  /// Save user profile locally.
  Future<void> saveUserProfile(Map<String, dynamic> profile) async {
    final box = Hive.box(_userBox);
    await box.put('profile', profile);
  }

  /// Get cached user profile.
  Map<String, dynamic>? getUserProfile() {
    final box = Hive.box(_userBox);
    return box.get('profile') as Map<String, dynamic>?;
  }

  /// Save course progress locally.
  Future<void> saveCourseProgress(String courseId, double progress) async {
    final box = Hive.box(_progressBox);
    await box.put(courseId, progress);
  }

  /// Get cached course progress.
  double? getCourseProgress(String courseId) {
    final box = Hive.box(_progressBox);
    return box.get(courseId) as double?;
  }

  /// Save completed courses list.
  Future<void> saveCompletedCourses(List<String> courseIds) async {
    final box = Hive.box(_progressBox);
    await box.put('completed_courses', courseIds);
  }

  /// Get cached completed courses.
  List<String> getCompletedCourses() {
    final box = Hive.box(_progressBox);
    final list = box.get('completed_courses');
    if (list is List) return list.cast<String>();
    return [];
  }

  /// Cache courses data for offline access.
  Future<void> cacheCourses(Map<String, dynamic> courses) async {
    final box = Hive.box(_coursesBox);
    await box.put('all_courses', courses);
  }

  /// Get cached courses.
  Map<String, dynamic>? getCachedCourses() {
    final box = Hive.box(_coursesBox);
    return box.get('all_courses') as Map<String, dynamic>?;
  }

  /// Save adaptive score.
  Future<void> saveAdaptiveScore(double score) async {
    final box = Hive.box(_progressBox);
    await box.put('adaptive_score', score);
  }

  /// Get cached adaptive score.
  double? getAdaptiveScore() {
    final box = Hive.box(_progressBox);
    return box.get('adaptive_score') as double?;
  }

  /// Save chapter progress.
  Future<void> saveChapterProgress(String chapterId, double progress) async {
    final box = Hive.box(_progressBox);
    await box.put('chapter_$chapterId', progress);
  }

  /// Get chapter progress.
  double? getChapterProgress(String chapterId) {
    final box = Hive.box(_progressBox);
    return box.get('chapter_$chapterId') as double?;
  }

  /// Save learning path locally.
  Future<void> saveLearningPath(Map<String, dynamic> path) async {
    final box = Hive.box(_coursesBox);
    await box.put('learning_path', path);
  }

  /// Get learning path locally.
  Map<String, dynamic>? getLearningPath() {
    final box = Hive.box(_coursesBox);
    return box.get('learning_path') as Map<String, dynamic>?;
  }

  /// Clear all cached data.
  Future<void> clearCache() async {
    await Hive.box(_userBox).clear();
    await Hive.box(_coursesBox).clear();
    await Hive.box(_progressBox).clear();
    await Hive.box(_cacheBox).clear();
  }

  /// Check if data is cached.
  bool hasCachedData() {
    final box = Hive.box(_cacheBox);
    return box.isNotEmpty;
  }

  /// Get last sync timestamp.
  DateTime? getLastSyncTimestamp() {
    final box = Hive.box(_cacheBox);
    final timestamp = box.get('last_sync');
    if (timestamp is int) {
      return DateTime.fromMillisecondsSinceEpoch(timestamp);
    }
    return null;
  }

  /// Update last sync timestamp.
  Future<void> updateLastSyncTimestamp() async {
    final box = Hive.box(_cacheBox);
    await box.put('last_sync', DateTime.now().millisecondsSinceEpoch);
  }
}