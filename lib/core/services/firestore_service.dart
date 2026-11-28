import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:your_job/features/orientation/domain/models/career.dart';

/// User profile data persisted in Firestore.
class UserProfile {
  final String uid;
  final String displayName;
  final String? email;
  final String? photoUrl;
  final String? selectedCareerId;
  final String? selectedCareerTitle;
  final double xp;
  final int level;
  final int streak;
  final DateTime createdAt;
  final DateTime lastActiveAt;
  final Map<String, String> onboardingAnswers;
  final List<String> earnedBadges;

  const UserProfile({
    required this.uid,
    required this.displayName,
    this.email,
    this.photoUrl,
    this.selectedCareerId,
    this.selectedCareerTitle,
    this.xp = 0,
    this.level = 1,
    this.streak = 0,
    required this.createdAt,
    required this.lastActiveAt,
    this.onboardingAnswers = const {},
    this.earnedBadges = const [],
  });

  Map<String, dynamic> toMap() => {
        'uid': uid,
        'displayName': displayName,
        'email': email,
        'photoUrl': photoUrl,
        'selectedCareerId': selectedCareerId,
        'selectedCareerTitle': selectedCareerTitle,
        'xp': xp,
        'level': level,
        'streak': streak,
        'createdAt': Timestamp.fromDate(createdAt),
        'lastActiveAt': Timestamp.fromDate(lastActiveAt),
        'onboardingAnswers': onboardingAnswers,
        'earnedBadges': earnedBadges,
      };

  factory UserProfile.fromMap(Map<String, dynamic> map, String uid) {
    return UserProfile(
      uid: uid,
      displayName: map['displayName'] as String? ?? '',
      email: map['email'] as String?,
      photoUrl: map['photoUrl'] as String?,
      selectedCareerId: map['selectedCareerId'] as String?,
      selectedCareerTitle: map['selectedCareerTitle'] as String?,
      xp: (map['xp'] as num?)?.toDouble() ?? 0,
      level: (map['level'] as num?)?.toInt() ?? 1,
      streak: (map['streak'] as num?)?.toInt() ?? 0,
      createdAt: (map['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      lastActiveAt:
          (map['lastActiveAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      onboardingAnswers:
          Map<String, String>.from(map['onboardingAnswers'] as Map? ?? {}),
      earnedBadges: List<String>.from(map['earnedBadges'] as List? ?? []),
    );
  }

  UserProfile copyWith({
    String? displayName,
    String? photoUrl,
    String? selectedCareerId,
    String? selectedCareerTitle,
    double? xp,
    int? level,
    int? streak,
    DateTime? lastActiveAt,
    Map<String, String>? onboardingAnswers,
    List<String>? earnedBadges,
    bool clearCareer = false,
  }) {
    return UserProfile(
      uid: uid,
      displayName: displayName ?? this.displayName,
      email: email,
      photoUrl: photoUrl ?? this.photoUrl,
      selectedCareerId:
          clearCareer ? null : (selectedCareerId ?? this.selectedCareerId),
      selectedCareerTitle:
          clearCareer ? null : (selectedCareerTitle ?? this.selectedCareerTitle),
      xp: xp ?? this.xp,
      level: level ?? this.level,
      streak: streak ?? this.streak,
      createdAt: createdAt,
      lastActiveAt: lastActiveAt ?? this.lastActiveAt,
      onboardingAnswers: onboardingAnswers ?? this.onboardingAnswers,
      earnedBadges: earnedBadges ?? this.earnedBadges,
    );
  }
}

/// Firestore service for user data persistence.
final class FirestoreService {
  final FirebaseFirestore? _firestore;

  FirestoreService({FirebaseFirestore? firestore}) : _firestore = firestore;

  FirebaseFirestore get _database => _firestore ?? FirebaseFirestore.instance;

  static const String _usersCollection = 'users';

  /// Save or update user profile in Firestore.
  Future<void> saveUserProfile(UserProfile profile) async {
    await _database
        .collection(_usersCollection)
        .doc(profile.uid)
        .set(profile.toMap(), SetOptions(merge: true));
  }

  /// Get user profile by UID.
  Future<UserProfile?> getUserProfile(String uid) async {
    final doc =
        await _database.collection(_usersCollection).doc(uid).get();
    if (!doc.exists || doc.data() == null) return null;
    return UserProfile.fromMap(doc.data()!, doc.id);
  }

  /// Stream user profile for real-time updates.
  Stream<UserProfile?> streamUserProfile(String uid) {
    return _database
        .collection(_usersCollection)
        .doc(uid)
        .snapshots()
        .map((snapshot) {
      if (!snapshot.exists || snapshot.data() == null) return null;
      return UserProfile.fromMap(snapshot.data()!, snapshot.id);
    });
  }

  /// Update user XP and recalculate level.
  Future<UserProfile> addXp(String uid, double xpAmount) async {
    return await _database.runTransaction((transaction) async {
      final ref = _database.collection(_usersCollection).doc(uid);
      final doc = await transaction.get(ref);
      if (!doc.exists) throw Exception('User not found');

      final profile = UserProfile.fromMap(doc.data()!, doc.id);
      final newXp = profile.xp + xpAmount;
      final newLevel = _calculateLevel(newXp);

      final updated = profile.copyWith(xp: newXp, level: newLevel);

      transaction.set(ref, updated.toMap(), SetOptions(merge: true));
      return updated;
    });
  }

  /// Update the selected career for a user.
  Future<void> updateSelectedCareer(String uid, Career career) async {
    await _database.collection(_usersCollection).doc(uid).update({
      'selectedCareerId': career.id,
      'selectedCareerTitle': career.title,
    });
  }

  /// Update streak and last active date.
  Future<void> updateStreak(String uid) async {
    await _database.runTransaction((transaction) async {
      final ref = _database.collection(_usersCollection).doc(uid);
      final doc = await transaction.get(ref);
      if (!doc.exists) return;

      final profile = UserProfile.fromMap(doc.data()!, doc.id);
      final now = DateTime.now();
      final lastActive = profile.lastActiveAt;
      final isConsecutiveDay =
          now.difference(lastActive).inDays <= 1 && !_isSameDay(now, lastActive);
      final newStreak = isConsecutiveDay ? profile.streak + 1 : 1;

      final updated = profile.copyWith(
        streak: newStreak,
        lastActiveAt: now,
      );
      transaction.set(ref, updated.toMap(), SetOptions(merge: true));
    });
  }

  /// Delete a user's profile data.
  Future<void> deleteUserProfile(String uid) async {
    await _database.collection(_usersCollection).doc(uid).delete();
  }

  /// Calculate level from XP (simple formula: level = 1 + XP / 100).
  int _calculateLevel(double xp) {
    return 1 + (xp / 100).floor();
  }

  /// Check if two dates are the same day.
  bool _isSameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }
}