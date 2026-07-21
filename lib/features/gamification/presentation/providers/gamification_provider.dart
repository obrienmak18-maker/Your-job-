import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:your_job/core/providers/auth_provider.dart';
import 'package:your_job/features/gamification/domain/models/badge.dart';
import 'package:your_job/features/gamification/domain/models/mission.dart';

/// State for gamification features (XP, badges, missions, streak).
class GamificationState {
  const GamificationState({
    this.xp = 0,
    this.level = 1,
    this.streak = 0,
    this.badges = const [],
    this.dailyMissions = const [],
    this.weeklyMissions = const [],
    this.isLoading = false,
  });

  final int xp;
  final int level;
  final int streak;
  final List<Badge> badges;
  final List<Mission> dailyMissions;
  final List<Mission> weeklyMissions;
  final bool isLoading;

  int get xpForNextLevel => level * 100;
  int get xpProgress => xp - ((level - 1) * 100);
  double get levelProgress => xpProgress / xpForNextLevel;
  int get earnedBadgeCount => badges.where((b) => b.isEarned).length;
  int get completedDailyMissions => dailyMissions.where((m) => m.isCompleted).length;

  GamificationState copyWith({
    int? xp,
    int? level,
    int? streak,
    List<Badge>? badges,
    List<Mission>? dailyMissions,
    List<Mission>? weeklyMissions,
    bool? isLoading,
  }) {
    return GamificationState(
      xp: xp ?? this.xp,
      level: level ?? this.level,
      streak: streak ?? this.streak,
      badges: badges ?? this.badges,
      dailyMissions: dailyMissions ?? this.dailyMissions,
      weeklyMissions: weeklyMissions ?? this.weeklyMissions,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

/// Notifier managing all gamification logic.
class GamificationNotifier extends StateNotifier<GamificationState> {
  GamificationNotifier(this._ref) : super(const GamificationState()) {
    _initialize();
  }

  final Ref _ref;

  void _initialize() {
    // Load initial state from session / Firestore
    final badges = BadgeCatalog.badges.map((b) => b).toList();
    final dailyMissions = MissionCatalog.dailyMissions.map((m) => m).toList();
    final weeklyMissions = MissionCatalog.weeklyMissions.map((m) => m).toList();

    state = state.copyWith(
      badges: badges,
      dailyMissions: dailyMissions,
      weeklyMissions: weeklyMissions,
    );
  }

  /// Add XP and check for level up.
  Future<void> addXp(int amount) async {
    final newXp = state.xp + amount;
    final newLevel = _calculateLevel(newXp);

    state = state.copyWith(xp: newXp, level: newLevel);

    // Check badge progress
    _checkXpBadges(newXp);

    // Persist to Firestore if authenticated
    final authState = _ref.read(authProvider);
    if (authState.user != null) {
      try {
        final firestoreService = _ref.read(firestoreServiceProvider);
        await firestoreService.addXp(authState.user!.uid, amount.toDouble());
      } catch (_) {}
    }
  }

  /// Update streak.
  Future<void> updateStreak(int newStreak) async {
    state = state.copyWith(streak: newStreak);
    _checkStreakBadges(newStreak);

    final authState = _ref.read(authProvider);
    if (authState.user != null) {
      try {
        final firestoreService = _ref.read(firestoreServiceProvider);
        await firestoreService.updateStreak(authState.user!.uid);
      } catch (_) {}
    }
  }

  /// Complete a mission and earn XP.
  Future<void> completeMission(String missionId) async {
    final dailyIndex = state.dailyMissions.indexWhere((m) => m.id == missionId);
    if (dailyIndex >= 0) {
      final mission = state.dailyMissions[dailyIndex];
      if (!mission.isCompleted) {
        final updated = [...state.dailyMissions];
        updated[dailyIndex] = mission.copyWith(isCompleted: true, progress: 1.0);
        state = state.copyWith(dailyMissions: updated);
        await addXp(mission.xpReward);
      }
      return;
    }

    final weeklyIndex = state.weeklyMissions.indexWhere((m) => m.id == missionId);
    if (weeklyIndex >= 0) {
      final mission = state.weeklyMissions[weeklyIndex];
      if (!mission.isCompleted) {
        final updated = [...state.weeklyMissions];
        updated[weeklyIndex] = mission.copyWith(isCompleted: true, progress: 1.0);
        state = state.copyWith(weeklyMissions: updated);
        await addXp(mission.xpReward);
      }
    }
  }

  /// Earn a badge by ID.
  void earnBadge(String badgeId) {
    final index = state.badges.indexWhere((b) => b.id == badgeId);
    if (index < 0 || state.badges[index].isEarned) return;

    final updated = [...state.badges];
    updated[index] = updated[index].copyWith(
      isEarned: true,
      earnedAt: DateTime.now(),
    );
    state = state.copyWith(badges: updated);
  }

  void _checkXpBadges(int xp) {
    if (xp >= 100) earnBadge('xp-100');
    if (xp >= 500) earnBadge('xp-500');
    if (xp >= 1000) earnBadge('xp-1000');
    if (xp >= 5000) earnBadge('xp-5000');
  }

  void _checkStreakBadges(int streak) {
    if (streak >= 3) earnBadge('streak-3');
    if (streak >= 7) earnBadge('streak-7');
    if (streak >= 30) earnBadge('streak-30');
    if (streak >= 100) earnBadge('streak-100');
  }

  int _calculateLevel(int xp) => 1 + (xp / 100).floor();
}

final gamificationProvider =
    StateNotifierProvider<GamificationNotifier, GamificationState>(
  GamificationNotifier.new,
);