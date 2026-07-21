import 'package:your_job/features/ai_agents/domain/models/progress_models.dart';

/// The Adaptive Engine calculates dynamic difficulty and learning velocity.
class AdaptiveEngine {
  /// Calculate the dynamic score based on various inputs.
  /// Score is between 0.0 and 1.0.
  static double calculateDynamicScore({
    required double currentScore,
    required double quizScore, // 0.0 to 1.0
    required int timeTakenSeconds,
    required int expectedTimeSeconds,
    required int errorsCount,
    required int currentStreak,
  }) {
    double newScore = currentScore;
    
    // Impact from quiz score
    if (quizScore >= 0.8) {
      newScore += 0.05;
    } else if (quizScore < 0.5) {
      newScore -= 0.05;
    }

    // Impact from speed
    if (timeTakenSeconds < expectedTimeSeconds * 0.8) {
      newScore += 0.02; // fast and accurate
    } else if (timeTakenSeconds > expectedTimeSeconds * 1.5) {
      newScore -= 0.02; // slow
    }

    // Impact from errors
    if (errorsCount == 0) {
      newScore += 0.01;
    } else {
      newScore -= (0.01 * errorsCount);
    }

    // Impact from streak
    if (currentStreak > 3) {
      newScore += 0.02;
    }

    return newScore.clamp(0.0, 1.0);
  }

  /// Get descriptive level based on score.
  static String getAdaptiveLevel(double score) {
    if (score < 0.2) return 'Débutant absolu';
    if (score < 0.4) return 'Débutant';
    if (score < 0.6) return 'Intermédiaire';
    if (score < 0.8) return 'Avancé';
    return 'Expert';
  }

  /// Calculates learning velocity (how fast score is improving).
  static double calculateVelocity(List<double> historicalScores) {
    if (historicalScores.length < 2) return 1.0;
    final last = historicalScores.last;
    final previous = historicalScores[historicalScores.length - 2];
    return (last - previous).clamp(-1.0, 1.0);
  }
}
