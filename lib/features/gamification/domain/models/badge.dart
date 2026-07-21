import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

/// Represents an achievement badge in YOUR JOB.
class Badge extends Equatable {
  const Badge({
    required this.id,
    required this.name,
    required this.description,
    required this.icon,
    required this.color,
    required this.rarity,
    this.isEarned = false,
    this.earnedAt,
    this.progress = 0.0,
    this.progressMax = 1,
    this.progressLabel,
  });

  final String id;
  final String name;
  final String description;
  final IconData icon;
  final Color color;
  final BadgeRarity rarity;
  final bool isEarned;
  final DateTime? earnedAt;
  final double progress;
  final int progressMax;
  final String? progressLabel;

  Badge copyWith({
    bool? isEarned,
    DateTime? earnedAt,
    double? progress,
  }) {
    return Badge(
      id: id,
      name: name,
      description: description,
      icon: icon,
      color: color,
      rarity: rarity,
      isEarned: isEarned ?? this.isEarned,
      earnedAt: earnedAt ?? this.earnedAt,
      progress: progress ?? this.progress,
      progressMax: progressMax,
      progressLabel: progressLabel,
    );
  }

  @override
  List<Object?> get props => [id];
}

/// Rarity level for badges.
enum BadgeRarity {
  common,
  rare,
  epic,
  legendary;

  String get label => switch (this) {
        BadgeRarity.common => 'Commun',
        BadgeRarity.rare => 'Rare',
        BadgeRarity.epic => 'Épique',
        BadgeRarity.legendary => 'Légendaire',
      };

  Color get color => switch (this) {
        BadgeRarity.common => const Color(0xFFAEB6C5),
        BadgeRarity.rare => const Color(0xFF5B5FEF),
        BadgeRarity.epic => const Color(0xFFFFB800),
        BadgeRarity.legendary => const Color(0xFFFF3B30),
      };
}

/// All available badges in YOUR JOB.
class BadgeCatalog {
  static const List<Badge> badges = [
    // Onboarding & Discovery
    Badge(
      id: 'first-course',
      name: 'Premier pas',
      description: 'Termine ton premier cours',
      icon: Icons.school_rounded,
      color: Color(0xFF5B5FEF),
      rarity: BadgeRarity.common,
      progressMax: 1,
    ),
    Badge(
      id: 'career-choice',
      name: 'Cap vers l\'avenir',
      description: 'Choisis ton métier',
      icon: Icons.compass_calibration_rounded,
      color: Color(0xFF6C63FF),
      rarity: BadgeRarity.common,
      progressMax: 1,
    ),
    Badge(
      id: 'profile-complete',
      name: 'Identité',
      description: 'Complète ton profil utilisateur',
      icon: Icons.person_rounded,
      color: Color(0xFF34C759),
      rarity: BadgeRarity.common,
      progressMax: 1,
    ),

    // Streak badges
    Badge(
      id: 'streak-3',
      name: 'Régulier',
      description: '3 jours d\'affilée',
      icon: Icons.local_fire_department_rounded,
      color: Color(0xFFFF6B35),
      rarity: BadgeRarity.common,
      progressMax: 3,
    ),
    Badge(
      id: 'streak-7',
      name: 'Assidu',
      description: '7 jours d\'affilée',
      icon: Icons.local_fire_department_rounded,
      color: Color(0xFFFF9500),
      rarity: BadgeRarity.rare,
      progressMax: 7,
    ),
    Badge(
      id: 'streak-30',
      name: 'Inarrêtable',
      description: '30 jours d\'affilée',
      icon: Icons.whatshot_rounded,
      color: Color(0xFFFF3B30),
      rarity: BadgeRarity.epic,
      progressMax: 30,
    ),
    Badge(
      id: 'streak-100',
      name: 'Légende vivante',
      description: '100 jours d\'affilée',
      icon: Icons.auto_awesome_rounded,
      color: Color(0xFFFFB800),
      rarity: BadgeRarity.legendary,
      progressMax: 100,
    ),

    // XP badges
    Badge(
      id: 'xp-100',
      name: 'Apprenti',
      description: 'Gagne 100 XP',
      icon: Icons.bolt_rounded,
      color: Color(0xFF5B5FEF),
      rarity: BadgeRarity.common,
      progressMax: 100,
    ),
    Badge(
      id: 'xp-500',
      name: 'Confirmé',
      description: 'Gagne 500 XP',
      icon: Icons.bolt_rounded,
      color: Color(0xFF6C63FF),
      rarity: BadgeRarity.rare,
      progressMax: 500,
    ),
    Badge(
      id: 'xp-1000',
      name: 'Expert',
      description: 'Gagne 1000 XP',
      icon: Icons.bolt_rounded,
      color: Color(0xFFFFB800),
      rarity: BadgeRarity.epic,
      progressMax: 1000,
    ),
    Badge(
      id: 'xp-5000',
      name: 'Maître',
      description: 'Gagne 5000 XP',
      icon: Icons.bolt_rounded,
      color: Color(0xFFFF3B30),
      rarity: BadgeRarity.legendary,
      progressMax: 5000,
    ),

    // Course badges
    Badge(
      id: 'courses-5',
      name: 'Étudiant',
      description: 'Termine 5 cours',
      icon: Icons.library_books_rounded,
      color: Color(0xFF34C759),
      rarity: BadgeRarity.common,
      progressMax: 5,
    ),
    Badge(
      id: 'courses-10',
      name: 'Dévoué',
      description: 'Termine 10 cours',
      icon: Icons.library_books_rounded,
      color: Color(0xFF5B5FEF),
      rarity: BadgeRarity.rare,
      progressMax: 10,
    ),
    Badge(
      id: 'courses-25',
      name: 'Passionné',
      description: 'Termine 25 cours',
      icon: Icons.library_books_rounded,
      color: Color(0xFFFFB800),
      rarity: BadgeRarity.epic,
      progressMax: 25,
    ),

    // Quiz badges
    Badge(
      id: 'quiz-perfect',
      name: 'Sans faute',
      description: 'Obtiens 100% à un quiz',
      icon: Icons.quiz_rounded,
      color: Color(0xFF34C759),
      rarity: BadgeRarity.rare,
      progressMax: 1,
    ),
    Badge(
      id: 'quiz-10',
      name: 'Quiz master',
      description: 'Réponds à 10 quiz',
      icon: Icons.quiz_rounded,
      color: Color(0xFF6C63FF),
      rarity: BadgeRarity.epic,
      progressMax: 10,
    ),

    // Community badges
    Badge(
      id: 'first-post',
      name: 'Communicatif',
      description: 'Publie ton premier message',
      icon: Icons.forum_rounded,
      color: Color(0xFF5AC8FA),
      rarity: BadgeRarity.common,
      progressMax: 1,
    ),
    Badge(
      id: 'helper',
      name: 'Entraide',
      description: 'Aide un membre de la communauté',
      icon: Icons.favorite_rounded,
      color: Color(0xFFFF3B30),
      rarity: BadgeRarity.rare,
      progressMax: 1,
    ),

    // Project badges
    Badge(
      id: 'first-project',
      name: 'Créateur',
      description: 'Termine ton premier projet',
      icon: Icons.rocket_launch_rounded,
      color: Color(0xFFFF6B35),
      rarity: BadgeRarity.rare,
      progressMax: 1,
    ),
    Badge(
      id: 'portfolio',
      name: 'Portfolio',
      description: 'Construis ton portfolio',
      icon: Icons.folder_rounded,
      color: Color(0xFF5B5FEF),
      rarity: BadgeRarity.epic,
      progressMax: 1,
    ),

    // Certificate
    Badge(
      id: 'first-certificate',
      name: 'Diplômé',
      description: 'Obtiens ton premier certificat',
      icon: Icons.verified_rounded,
      color: Color(0xFFFFB800),
      rarity: BadgeRarity.legendary,
      progressMax: 1,
    ),
  ];

  static Badge getById(String id) =>
      badges.firstWhere((b) => b.id == id);
}