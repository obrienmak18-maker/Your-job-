import 'package:equatable/equatable.dart';

/// Progress analysis from Progress Agent.
class ProgressAnalysis extends Equatable {
  const ProgressAnalysis({
    required this.userId,
    required this.dynamicScore,
    required this.adaptiveLevel,
    required this.learningVelocity,
    required this.xp,
    required this.skillLevels,
    required this.weakAreas,
    required this.strongAreas,
    required this.recommendations,
    this.confidence = 0.5,
  });

  final String userId;
  final double dynamicScore; // 0.0 to 1.0 (dynamic level)
  final String adaptiveLevel; // descriptive calculated string (e.g. "Débutant avancé")
  final double learningVelocity; // speed of learning
  final int xp;
  final Map<String, double> skillLevels;
  final List<String> weakAreas;
  final List<String> strongAreas;
  final List<String> recommendations;
  final double confidence;

  @override
  List<Object?> get props => [userId, dynamicScore, adaptiveLevel, learningVelocity, xp, skillLevels, weakAreas, strongAreas, recommendations];
}

/// Skill tracked by Progress Agent.
class Skill extends Equatable {
  const Skill({
    required this.skillId,
    required this.name,
    required this.level,
    required this.xp,
    this.category,
  });

  final String skillId;
  final String name;
  final double level;
  final int xp;
  final String? category;

  @override
  List<Object?> get props => [skillId, name, level, xp];
}

/// Difficulty adjustment from Progress Agent.
class DifficultyAdjustment extends Equatable {
  const DifficultyAdjustment({
    required this.adjustmentId,
    required this.userId,
    required this.newDifficultyScore,
    required this.reason,
    required this.timestamp,
  });

  final String adjustmentId;
  final String userId;
  final double newDifficultyScore; // 0.0 to 1.0
  final String reason;
  final DateTime timestamp;

  @override
  List<Object?> get props => [adjustmentId, userId, newDifficultyScore, reason, timestamp];
}