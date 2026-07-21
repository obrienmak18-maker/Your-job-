import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:your_job/features/orientation/domain/models/career.dart';

/// Persists onboarding answers and career selection across the app session.
class UserSessionState {
  const UserSessionState({
    this.onboardingAnswers = const {},
    this.selectedCareer,
    this.displayName,
  });

  final Map<String, String> onboardingAnswers;
  final Career? selectedCareer;
  final String? displayName;

  bool get hasCompletedOnboarding => onboardingAnswers.isNotEmpty;
  bool get hasSelectedCareer => selectedCareer != null;

  UserSessionState copyWith({
    Map<String, String>? onboardingAnswers,
    Career? selectedCareer,
    String? displayName,
    bool clearSelectedCareer = false,
  }) {
    return UserSessionState(
      onboardingAnswers: onboardingAnswers ?? this.onboardingAnswers,
      selectedCareer:
          clearSelectedCareer ? null : (selectedCareer ?? this.selectedCareer),
      displayName: displayName ?? this.displayName,
    );
  }
}

class UserSessionNotifier extends StateNotifier<UserSessionState> {
  UserSessionNotifier() : super(const UserSessionState());

  void saveOnboardingAnswers(Map<String, String> answers) {
    state = state.copyWith(onboardingAnswers: answers);
  }

  void selectCareer(Career career) {
    state = state.copyWith(selectedCareer: career);
  }

  void setDisplayName(String name) {
    state = state.copyWith(displayName: name);
  }

  void reset() {
    state = const UserSessionState();
  }
}

final userSessionProvider =
    StateNotifierProvider<UserSessionNotifier, UserSessionState>(
  (ref) => UserSessionNotifier(),
);
