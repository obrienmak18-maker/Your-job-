import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:your_job/core/providers/auth_provider.dart';
import 'package:your_job/core/providers/user_session_provider.dart';
import 'package:your_job/features/onboarding/domain/models/onboarding_question.dart';

/// State for the onboarding conversation flow.
class OnboardingState {
  const OnboardingState({
    this.messages = const [],
    this.currentQuestionIndex = 0,
    this.answers = const {},
    this.isAiTyping = false,
    this.isComplete = false,
    this.selectedOptions = const [],
  });

  final List<OnboardingMessage> messages;
  final int currentQuestionIndex;
  final Map<String, String> answers;
  final bool isAiTyping;
  final bool isComplete;
  final List<String> selectedOptions;

  OnboardingQuestion? get currentQuestion {
    if (currentQuestionIndex >= OnboardingQuestions.questions.length) {
      return null;
    }
    return OnboardingQuestions.questions[currentQuestionIndex];
  }

  double get progress =>
      currentQuestionIndex / OnboardingQuestions.questions.length;

  OnboardingState copyWith({
    List<OnboardingMessage>? messages,
    int? currentQuestionIndex,
    Map<String, String>? answers,
    bool? isAiTyping,
    bool? isComplete,
    List<String>? selectedOptions,
  }) {
    return OnboardingState(
      messages: messages ?? this.messages,
      currentQuestionIndex: currentQuestionIndex ?? this.currentQuestionIndex,
      answers: answers ?? this.answers,
      isAiTyping: isAiTyping ?? this.isAiTyping,
      isComplete: isComplete ?? this.isComplete,
      selectedOptions: selectedOptions ?? this.selectedOptions,
    );
  }
}

/// Notifier managing the onboarding conversation flow.
class OnboardingNotifier extends StateNotifier<OnboardingState> {
  OnboardingNotifier(this._ref) : super(const OnboardingState()) {
    _startConversation();
  }

  final Ref _ref;

  Future<void> _startConversation() async {
    state = state.copyWith(isAiTyping: true);

    await Future<void>.delayed(const Duration(milliseconds: 800));

    state = state.copyWith(
      isAiTyping: false,
      messages: [
        const OnboardingMessage(
          content: 'Salut ! Je suis ton coach YOUR JOB. 👋',
          isFromAi: true,
        ),
      ],
    );

    await Future<void>.delayed(const Duration(milliseconds: 600));
    state = state.copyWith(isAiTyping: true);
    await Future<void>.delayed(const Duration(milliseconds: 1000));

    state = state.copyWith(
      isAiTyping: false,
      messages: [
        ...state.messages,
        const OnboardingMessage(
          content:
              'Avant de te proposer un parcours, j\'aimerais te connaître un peu. Pas de formulaire, juste une conversation.',
          isFromAi: true,
        ),
      ],
    );

    await Future<void>.delayed(const Duration(milliseconds: 800));
    await _askCurrentQuestion();
  }

  Future<void> _askCurrentQuestion() async {
    final question = state.currentQuestion;
    if (question == null) return;

    state = state.copyWith(isAiTyping: true);
    await Future<void>.delayed(const Duration(milliseconds: 1200));

    state = state.copyWith(
      isAiTyping: false,
      messages: [
        ...state.messages,
        OnboardingMessage(content: question.aiMessage, isFromAi: true),
      ],
      selectedOptions: [],
    );
  }

  Future<void> selectOption(String option) async {
    final question = state.currentQuestion;
    if (question == null || state.isAiTyping) return;

    // For multi-select (interests), toggle selection
    if (question.id == 'interests') {
      final updated = List<String>.from(state.selectedOptions);
      if (updated.contains(option)) {
        updated.remove(option);
      } else {
        updated.add(option);
      }
      state = state.copyWith(selectedOptions: updated);
      return;
    }

    await _submitAnswer(option);
  }

  Future<void> confirmMultiSelect() async {
    if (state.selectedOptions.isEmpty) return;
    await _submitAnswer(state.selectedOptions.join(', '));
  }

  Future<void> _submitAnswer(String answer) async {
    final question = state.currentQuestion;
    if (question == null) return;

    state = state.copyWith(
      messages: [
        ...state.messages,
        OnboardingMessage(content: answer, isFromAi: false),
      ],
      answers: {...state.answers, question.id: answer},
    );

    final nextIndex = state.currentQuestionIndex + 1;

    if (nextIndex >= OnboardingQuestions.questions.length) {
      await _completeOnboarding();
      return;
    }

    state = state.copyWith(currentQuestionIndex: nextIndex);
    await Future<void>.delayed(const Duration(milliseconds: 400));
    await _askCurrentQuestion();
  }

  Future<void> _completeOnboarding() async {
    state = state.copyWith(isAiTyping: true);
    await Future<void>.delayed(const Duration(milliseconds: 1500));

    _ref
        .read(userSessionProvider.notifier)
        .saveOnboardingAnswers(state.answers);

    // Persist onboarding answers to Firestore if authenticated
    final authState = _ref.read(authProvider);
    if (authState.user != null) {
      try {
        final firestoreService = _ref.read(firestoreServiceProvider);
        final existingProfile =
            await firestoreService.getUserProfile(authState.user!.uid);
        if (existingProfile != null) {
          await firestoreService.saveUserProfile(
            existingProfile.copyWith(
              onboardingAnswers: state.answers,
            ),
          );
        }
      } catch (_) {
        // Silently fail — session state is preserved locally
      }
    }

    state = state.copyWith(
      isAiTyping: false,
      isComplete: true,
      messages: [
        ...state.messages,
        const OnboardingMessage(
          content:
              'Merci ! J\'ai analysé ton profil. Je vais te proposer 3 métiers qui te correspondent vraiment. Prêt(e) à les découvrir ? 🎯',
          isFromAi: true,
        ),
      ],
    );
  }
}

final onboardingProvider =
    StateNotifierProvider<OnboardingNotifier, OnboardingState>(
  OnboardingNotifier.new,
);
