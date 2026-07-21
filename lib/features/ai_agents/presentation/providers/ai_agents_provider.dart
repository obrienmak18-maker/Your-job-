import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:your_job/features/ai_agents/domain/models/agent_request.dart';
import 'package:your_job/features/ai_agents/domain/models/career_agent_models.dart';
import 'package:your_job/features/ai_agents/domain/models/learning_agent_models.dart';
import 'package:your_job/features/ai_agents/domain/models/resource_models.dart';
import 'package:your_job/features/ai_agents/domain/models/tutor_models.dart';
import 'package:your_job/features/ai_agents/domain/models/progress_models.dart';
import 'package:your_job/features/ai_agents/domain/models/certification_models.dart';
import 'package:your_job/features/ai_agents/domain/services/ai_agent_orchestrator.dart';

/// State for AI agents operations.
class AIAgentsState {
  const AIAgentsState({
    this.isLoading = false,
    this.error,
    this.lastRecommendations = const [],
    this.currentPath,
    this.explanations = const {},
  });

  final bool isLoading;
  final String? error;
  final List<CareerRecommendationAI> lastRecommendations;
  final LearningPathAI? currentPath;
  final Map<String, TutorExplanation> explanations;

  AIAgentsState copyWith({
    bool? isLoading,
    String? error,
    List<CareerRecommendationAI>? lastRecommendations,
    LearningPathAI? currentPath,
    Map<String, TutorExplanation>? explanations,
  }) {
    return AIAgentsState(
      isLoading: isLoading ?? this.isLoading,
      error: error,
      lastRecommendations: lastRecommendations ?? this.lastRecommendations,
      currentPath: currentPath ?? this.currentPath,
      explanations: explanations ?? this.explanations,
    );
  }
}

/// Notifier for AI agents orchestration.
class AIAgentsNotifier extends StateNotifier<AIAgentsState> {
  AIAgentsNotifier() : super(const AIAgentsState()) {
    _initializeAgents();
  }

  final AIAgentOrchestrator _orchestrator = const AIAgentOrchestrator();

  void _initializeAgents() {
    // Agents are stateless, no initialization needed
  }

  Future<void> runCareerAnalysis({
    required String userId,
    required Map<String, dynamic> userContext,
  }) async {
    state = state.copyWith(isLoading: true, error: null);

    final response = await _orchestrator.runCareerAnalysis(
      userId: userId,
      userContext: userContext,
    );

    if (response.success && response.data != null) {
      state = state.copyWith(
        isLoading: false,
        lastRecommendations: response.data!,
      );
    } else {
      state = state.copyWith(
        isLoading: false,
        error: response.error ?? 'Unknown error',
      );
    }
  }

  Future<void> generateLearningPath({
    required String userId,
    required String careerId,
    required String userLevel,
    required Map<String, dynamic> preferences,
  }) async {
    state = state.copyWith(isLoading: true, error: null);

    final response = await _orchestrator.generateLearningPath(
      userId: userId,
      careerId: careerId,
      userLevel: userLevel,
      preferences: preferences,
    );

    if (response.success && response.data != null) {
      state = state.copyWith(
        isLoading: false,
        currentPath: response.data,
      );
    } else {
      state = state.copyWith(
        isLoading: false,
        error: response.error ?? 'Unknown error',
      );
    }
  }

  Future<List<ResourceAI>> findResources({
    required String userId,
    required String topic,
    required String userLevel,
    required String language,
    required Map<String, dynamic> preferences,
  }) async {
    state = state.copyWith(isLoading: true, error: null);

    final response = await _orchestrator.findResources(
      userId: userId,
      topic: topic,
      userLevel: userLevel,
      language: language,
      preferences: preferences,
    );

    state = state.copyWith(isLoading: false);

    if (response.success && response.data != null) {
      return response.data!;
    }

    return [];
  }

  Future<TutorExplanation?> explainResource({
    required String userId,
    required String resourceId,
    required Map<String, dynamic> userContext,
  }) async {
    state = state.copyWith(isLoading: true, error: null);

    final response = await _orchestrator.explainResource(
      userId: userId,
      resourceId: resourceId,
      userContext: userContext,
    );

    state = state.copyWith(isLoading: false);

    if (response.success && response.data != null) {
      final explanations = Map<String, TutorExplanation>.from(state.explanations);
      explanations[resourceId] = response.data!;
      state = state.copyWith(explanations: explanations);
      return response.data;
    }

    return null;
  }

  Future<ProgressAnalysis?> analyzeProgress({
    required String userId,
    required Map<String, dynamic> learningData,
  }) async {
    state = state.copyWith(isLoading: true, error: null);

    final response = await _orchestrator.analyzeProgress(
      userId: userId,
      learningData: learningData,
    );

    state = state.copyWith(isLoading: false);

    if (response.success && response.data != null) {
      return response.data;
    }

    return null;
  }

  Future<CareerPack?> generateCareerPack({
    required String userId,
    required Map<String, dynamic> userProfile,
    required Map<String, dynamic> completedSkills,
  }) async {
    state = state.copyWith(isLoading: true, error: null);

    final response = await _orchestrator.generateCareerPack(
      userId: userId,
      userProfile: userProfile,
      completedSkills: completedSkills,
    );

    state = state.copyWith(isLoading: false);

    if (response.success && response.data != null) {
      return response.data;
    }

    return null;
  }

  void clearError() {
    state = state.copyWith(error: null);
  }
}

final aiAgentsProvider = StateNotifierProvider<AIAgentsNotifier, AIAgentsState>(
  AIAgentsNotifier.new,
);