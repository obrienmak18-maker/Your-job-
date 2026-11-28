import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:your_job/features/ai_agents/domain/services/tutor_agent.dart';
import 'package:your_job/features/ai_agents/domain/models/resource_models.dart';
import 'package:your_job/features/ai_agents/domain/services/resource_agent.dart';

import 'package:your_job/core/services/ai_failover_service.dart';

/// Chat message from AI Tutor.
class AITutorMessage {
  const AITutorMessage({
    required this.id,
    required this.role,
    required this.content,
    required this.timestamp,
    this.resourceId,
    this.isAlternate = false,
  });

  final String id;
  final String role;
  final String content;
  final DateTime timestamp;
  final String? resourceId;
  final bool isAlternate;
}

/// State for AI Tutor chat.
class AITutorChatState {
  const AITutorChatState({
    this.messages = const [],
    this.isLoading = false,
    this.suggestedResources = const [],
    this.error,
  });

  final List<AITutorMessage> messages;
  final bool isLoading;
  final List<ResourceAI> suggestedResources;
  final String? error;

  AITutorChatState copyWith({
    List<AITutorMessage>? messages,
    bool? isLoading,
    List<ResourceAI>? suggestedResources,
    String? error,
  }) {
    return AITutorChatState(
      messages: messages ?? this.messages,
      isLoading: isLoading ?? this.isLoading,
      suggestedResources: suggestedResources ?? this.suggestedResources,
      error: error,
    );
  }
}

class AITutorChatNotifier extends StateNotifier<AITutorChatState> {
  AITutorChatNotifier() : super(const AITutorChatState()) {
    _initGreeting();
  }

  final TutorAgent _tutorAgent = const TutorAgent();
  final ResourceAgent _resourceAgent = const ResourceAgent();
  final AIFailoverService _aiFailover = const AIFailoverService();

  void _initGreeting() {
    state = state.copyWith(
      messages: [
        AITutorMessage(
          id: 'greeting',
          role: 'assistant',
          content: "Salut ! Je suis ton coach IA. Je peux t'aider à comprendre tes cours, progresser dans ton métier et préparer tes prochaines étapes. Pose-moi une question.",
          timestamp: DateTime.now(),
        ),
      ],
    );
  }

  Future<void> sendMessage({
    required String userId,
    required String message,
    String? resourceId,
  }) async {
    state = state.copyWith(
      isLoading: true,
      messages: [...state.messages, AITutorMessage(id: 'u-${DateTime.now().millisecondsSinceEpoch}', role: 'user', content: message, timestamp: DateTime.now())],
    );

    try {
      final responseText = await _aiFailover.generateText(
        prompt: message,
        systemPrompt: "Tu es le coach IA personnel de YOUR JOB. Tu aides l'utilisateur à apprendre de nouvelles compétences liées à sa future carrière. Sois concis, encourageant et pédagogique en français.",
      );

      state = state.copyWith(
        isLoading: false,
        messages: [...state.messages, AITutorMessage(
          id: 'a-${DateTime.now().millisecondsSinceEpoch}', 
          role: 'assistant', 
          content: responseText, 
          timestamp: DateTime.now(), 
          resourceId: resourceId
        )],
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        messages: [...state.messages, AITutorMessage(
          id: 'err-${DateTime.now().millisecondsSinceEpoch}', 
          role: 'assistant', 
          content: "Le service IA n'est pas disponible pour le moment. Réessaie un peu plus tard.", 
          timestamp: DateTime.now(), 
          resourceId: resourceId
        )],
      );
    }
  }

  Future<void> getAlternative({
    required String userId,
    required String resourceId,
  }) async {
    state = state.copyWith(isLoading: true);

    final response = await _tutorAgent.provideAlternative(
      userId: userId,
      resourceId: resourceId,
      originalContent: 'current',
    );

    state = state.copyWith(
      isLoading: false,
      messages: [...state.messages, AITutorMessage(id: 'alt-${DateTime.now().millisecondsSinceEpoch}', role: 'assistant', content: response.data?.summary ?? "Voici une autre ressource.", timestamp: DateTime.now(), isAlternate: true)],
      suggestedResources: response.data?.alternativeResources ?? const [],
    );
  }

  void clearSuggestedResources() {
    state = state.copyWith(suggestedResources: const []);
  }
}

final aiTutorChatProvider = StateNotifierProvider<AITutorChatNotifier, AITutorChatState>(
  (ref) => AITutorChatNotifier(),
);
