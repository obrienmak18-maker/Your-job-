import 'package:your_job/features/orientation/data/careers_catalog.dart';
import 'package:your_job/features/orientation/domain/models/career.dart';

/// Scores and ranks careers based on onboarding answers.
/// Simulates Orientation AI until real AI integration is available.
class CareerMatcher {
  const CareerMatcher();

  static const int _interestWeight = 3;
  static const int _motivationWeight = 2;
  static const int _workStyleWeight = 1;

  List<CareerRecommendation> match(Map<String, String> answers) {
    final interests = _splitMultiValue(answers['interests']);
    final motivation = answers['motivation'] ?? '';
    final workStyle = answers['work_style'] ?? '';

    final scored = CareersCatalog.all.map((career) {
      var score = 0;

      for (final interest in interests) {
        if (career.interestTags.contains(interest)) {
          score += _interestWeight;
        }
      }

      if (career.motivationTags.contains(motivation)) {
        score += _motivationWeight;
      }

      if (career.workStyleTags.contains(workStyle)) {
        score += _workStyleWeight;
      }

      return _ScoredCareer(career: career, score: score);
    }).toList();

    scored.sort((a, b) => b.score.compareTo(a.score));

    final topThree = scored.take(3).toList();
    final maxScore = topThree.first.score.clamp(1, 999);

    return topThree.asMap().entries.map((entry) {
      final index = entry.key;
      final item = entry.value;
      final matchScore = ((item.score / maxScore) * 100).round().clamp(60, 98);

      return CareerRecommendation(
        career: item.career,
        matchScore: matchScore,
        explanation: _buildExplanation(
          career: item.career,
          interests: interests,
          motivation: motivation,
        ),
        rank: index + 1,
      );
    }).toList();
  }

  List<String> _splitMultiValue(String? value) {
    if (value == null || value.isEmpty) return [];
    return value.split(',').map((s) => s.trim()).where((s) => s.isNotEmpty).toList();
  }

  String _buildExplanation({
    required Career career,
    required List<String> interests,
    required String motivation,
  }) {
    final matchedInterests =
        interests.where((i) => career.interestTags.contains(i)).toList();

    if (matchedInterests.isNotEmpty && motivation.isNotEmpty) {
      return 'Nous pensons que ${career.title} est fait pour toi car tu t\'intéresses à '
          '${matchedInterests.first.toLowerCase()} et que tu es motivé(e) par '
          '${motivation.toLowerCase()}.';
    }

    if (matchedInterests.isNotEmpty) {
      return 'Nous pensons que ${career.title} est fait pour toi car tu t\'intéresses à '
          '${matchedInterests.first.toLowerCase()}.';
    }

    return 'Ton profil correspond bien à ${career.title} : '
        '${career.shortDescription.toLowerCase()}';
  }
}

class _ScoredCareer {
  const _ScoredCareer({required this.career, required this.score});

  final Career career;
  final int score;
}
