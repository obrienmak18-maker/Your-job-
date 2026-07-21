import 'package:equatable/equatable.dart';

/// Career recommendation from Career Agent.
class CareerRecommendationAI extends Equatable {
  const CareerRecommendationAI({
    required this.careerId,
    required this.careerTitle,
    required this.compatibilityScore,
    required this.reasons,
    this.estimatedDuration,
    this.salaryRange,
  });

  final String careerId;
  final String careerTitle;
  final double compatibilityScore;
  final List<String> reasons;
  final String? estimatedDuration;
  final String? salaryRange;

  @override
  List<Object?> get props => [careerId, careerTitle, compatibilityScore, reasons];
}

/// User goal detected by Career Agent.
class UserGoal extends Equatable {
  const UserGoal({
    required this.id,
    required this.category,
    required this.description,
    this.priority = 1,
  });

  final String id;
  final String category;
  final String description;
  final int priority;

  @override
  List<Object?> get props => [id, category, description, priority];
}

/// User profile analysis by Career Agent.
class UserProfileAnalysis extends Equatable {
  const UserProfileAnalysis({
    required this.level,
    required this.strengths,
    required this.weaknesses,
    required this.interests,
    this.confidence = 0.5,
  });

  final String level;
  final List<String> strengths;
  final List<String> weaknesses;
  final List<String> interests;
  final double confidence;

  @override
  List<Object?> get props => [level, strengths, weaknesses, interests, confidence];
}