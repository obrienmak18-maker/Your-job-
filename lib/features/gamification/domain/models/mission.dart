import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

/// Represents a daily or special mission.
class Mission extends Equatable {
  const Mission({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
    required this.xpReward,
    required this.difficulty,
    this.isCompleted = false,
    this.isDaily = true,
    this.progress = 0.0,
    this.progressMax = 1,
    this.progressLabel,
  });

  final String id;
  final String title;
  final String description;
  final IconData icon;
  final Color color;
  final int xpReward;
  final MissionDifficulty difficulty;
  final bool isCompleted;
  final bool isDaily;
  final double progress;
  final int progressMax;
  final String? progressLabel;

  Mission copyWith({
    bool? isCompleted,
    double? progress,
  }) {
    return Mission(
      id: id,
      title: title,
      description: description,
      icon: icon,
      color: color,
      xpReward: xpReward,
      difficulty: difficulty,
      isCompleted: isCompleted ?? this.isCompleted,
      isDaily: isDaily,
      progress: progress ?? this.progress,
      progressMax: progressMax,
      progressLabel: progressLabel,
    );
  }

  @override
  List<Object?> get props => [id];
}

enum MissionDifficulty {
  easy,
  medium,
  hard;

  String get label => switch (this) {
        MissionDifficulty.easy => 'Facile',
        MissionDifficulty.medium => 'Moyen',
        MissionDifficulty.hard => 'Difficile',
      };
}

/// Available daily and special missions.
class MissionCatalog {
  static const List<Mission> dailyMissions = [
    Mission(
      id: 'daily-lesson',
      title: 'Leçon du jour',
      description: 'Termine une leçon aujourd\'hui',
      icon: Icons.menu_book_rounded,
      color: Color(0xFF5B5FEF),
      xpReward: 25,
      difficulty: MissionDifficulty.easy,
      progressMax: 1,
    ),
    Mission(
      id: 'daily-xp',
      title: 'Chasseur d\'XP',
      description: 'Gagne 50 XP aujourd\'hui',
      icon: Icons.bolt_rounded,
      color: Color(0xFFFFB800),
      xpReward: 30,
      difficulty: MissionDifficulty.easy,
      progressMax: 50,
      progressLabel: '/50 XP',
    ),
    Mission(
      id: 'daily-streak',
      title: 'Série victorieuse',
      description: 'Maintiens ta série de connexion',
      icon: Icons.local_fire_department_rounded,
      color: Color(0xFFFF6B35),
      xpReward: 20,
      difficulty: MissionDifficulty.easy,
      progressMax: 1,
    ),
    Mission(
      id: 'daily-quiz',
      title: 'Défi quiz',
      description: 'Complète un quiz avec au moins 80%',
      icon: Icons.quiz_rounded,
      color: Color(0xFF6C63FF),
      xpReward: 40,
      difficulty: MissionDifficulty.medium,
      progressMax: 1,
    ),
  ];

  static const List<Mission> weeklyMissions = [
    Mission(
      id: 'weekly-courses',
      title: 'Semaine studieuse',
      description: 'Termine 3 cours cette semaine',
      icon: Icons.library_books_rounded,
      color: Color(0xFF5B5FEF),
      xpReward: 100,
      difficulty: MissionDifficulty.medium,
      isDaily: false,
      progressMax: 3,
    ),
    Mission(
      id: 'weekly-xp',
      title: 'Grand chasseur',
      description: 'Gagne 500 XP cette semaine',
      icon: Icons.rocket_launch_rounded,
      color: Color(0xFFFFB800),
      xpReward: 150,
      difficulty: MissionDifficulty.hard,
      isDaily: false,
      progressMax: 500,
      progressLabel: '/500 XP',
    ),
    Mission(
      id: 'weekly-project',
      title: 'Architecte',
      description: 'Travaille sur un projet',
      icon: Icons.construction_rounded,
      color: Color(0xFF34C759),
      xpReward: 200,
      difficulty: MissionDifficulty.hard,
      isDaily: false,
      progressMax: 1,
    ),
  ];
}