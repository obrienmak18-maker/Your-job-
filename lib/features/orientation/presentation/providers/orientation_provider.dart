import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:your_job/core/providers/auth_provider.dart';
import 'package:your_job/core/providers/user_session_provider.dart';
import 'package:your_job/features/orientation/domain/models/career.dart';
import 'package:your_job/features/orientation/domain/services/career_matcher.dart';

enum OrientationStatus { idle, analyzing, ready, error }

/// State for the orientation / career recommendation flow.
class OrientationState {
  const OrientationState({
    this.status = OrientationStatus.idle,
    this.recommendations = const [],
    this.errorMessage,
  });

  final OrientationStatus status;
  final List<CareerRecommendation> recommendations;
  final String? errorMessage;

  OrientationState copyWith({
    OrientationStatus? status,
    List<CareerRecommendation>? recommendations,
    String? errorMessage,
  }) {
    return OrientationState(
      status: status ?? this.status,
      recommendations: recommendations ?? this.recommendations,
      errorMessage: errorMessage,
    );
  }
}

class OrientationNotifier extends StateNotifier<OrientationState> {
  OrientationNotifier(this._ref) : super(const OrientationState());

  final Ref _ref;
  final _matcher = const CareerMatcher();

  Future<void> analyzeProfile() async {
    final answers = _ref.read(userSessionProvider).onboardingAnswers;

    if (answers.isEmpty) {
      state = state.copyWith(
        status: OrientationStatus.error,
        errorMessage: 'Aucune réponse d\'onboarding disponible.',
      );
      return;
    }

    state = state.copyWith(status: OrientationStatus.analyzing);

    await Future<void>.delayed(const Duration(milliseconds: 2200));

    final recommendations = _matcher.match(answers);

    state = state.copyWith(
      status: OrientationStatus.ready,
      recommendations: recommendations,
    );
  }

  Future<void> selectCareer(Career career) async {
    _ref.read(userSessionProvider.notifier).selectCareer(career);

    // Persist to Firestore if user is authenticated
    final authState = _ref.read(authProvider);
    if (authState.user != null) {
      try {
        final firestoreService = _ref.read(firestoreServiceProvider);
        await firestoreService.updateSelectedCareer(
          authState.user!.uid,
          career,
        );
      } catch (_) {
        // Silently fail — session state is preserved locally
      }
    }
  }
}

final orientationProvider =
    StateNotifierProvider<OrientationNotifier, OrientationState>(
  OrientationNotifier.new,
);

final careerMatcherProvider = Provider<CareerMatcher>(
  (ref) => const CareerMatcher(),
);
