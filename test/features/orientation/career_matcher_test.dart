import 'package:flutter_test/flutter_test.dart';
import 'package:your_job/features/orientation/domain/services/career_matcher.dart';

void main() {
  const matcher = CareerMatcher();

  group('CareerMatcher', () {
    test('returns exactly 3 recommendations', () {
      final results = matcher.match({
        'interests': 'Technologie & code, Design & créativité',
        'motivation': 'Créer quelque chose de concret',
        'work_style': 'Seul(e), en autonomie',
      });

      expect(results.length, 3);
    });

    test('prioritizes tech careers for technology interests', () {
      final results = matcher.match({
        'interests': 'Technologie & code',
        'motivation': 'Apprendre en continu',
        'work_style': 'À distance, depuis chez moi',
      });

      expect(
        results.first.career.id,
        anyOf('web_developer', 'mobile_developer', 'data_analyst'),
      );
    });

    test('match scores are between 60 and 98', () {
      final results = matcher.match({
        'interests': 'Santé & bien-être',
        'motivation': 'Aider les autres',
        'work_style': 'En équipe, en collaboration',
      });

      for (final recommendation in results) {
        expect(recommendation.matchScore, inInclusiveRange(60, 98));
      }
    });

    test('each recommendation includes an explanation', () {
      final results = matcher.match({
        'interests': 'Business & entrepreneuriat',
        'motivation': 'Gagner de l\'argent',
        'work_style': 'Un mix des deux',
      });

      for (final recommendation in results) {
        expect(recommendation.explanation, isNotEmpty);
        expect(recommendation.explanation, contains(recommendation.career.title));
      }
    });

    test('ranks are sequential from 1 to 3', () {
      final results = matcher.match({
        'interests': 'Art & médias',
        'motivation': 'Avoir de la reconnaissance',
        'work_style': 'Seul(e), en autonomie',
      });

      expect(results.map((r) => r.rank).toList(), [1, 2, 3]);
    });
  });
}
