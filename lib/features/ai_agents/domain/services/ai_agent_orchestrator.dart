import 'dart:async';
import 'package:your_job/features/ai_agents/domain/models/agent_request.dart';
import 'package:your_job/features/ai_agents/domain/models/career_agent_models.dart';
import 'package:your_job/features/ai_agents/domain/models/learning_agent_models.dart';
import 'package:your_job/features/ai_agents/domain/models/resource_models.dart';
import 'package:your_job/features/ai_agents/domain/models/tutor_models.dart';
import 'package:your_job/features/ai_agents/domain/models/progress_models.dart';
import 'package:your_job/features/ai_agents/domain/models/certification_models.dart';
import 'package:your_job/features/ai_agents/domain/services/career_agent.dart';
import 'package:your_job/features/ai_agents/domain/services/learning_agent.dart';
import 'package:your_job/features/ai_agents/domain/services/resource_agent.dart';
import 'package:your_job/features/ai_agents/domain/services/tutor_agent.dart';
import 'package:your_job/features/ai_agents/domain/services/progress_agent.dart';
import 'package:your_job/features/ai_agents/domain/services/certification_agent.dart';

/// Orchestrator — coordinates all AI agents.
class AIAgentOrchestrator {
  const AIAgentOrchestrator({
    this.careerAgent = const CareerAgent(),
    this.learningAgent = const LearningAgent(),
    this.resourceAgent = const ResourceAgent(),
    this.tutorAgent = const TutorAgent(),
    this.progressAgent = const ProgressAgent(),
    this.certificationAgent = const CertificationAgent(),
  });

  final CareerAgent careerAgent;
  final LearningAgent learningAgent;
  final ResourceAgent resourceAgent;
  final TutorAgent tutorAgent;
  final ProgressAgent progressAgent;
  final CertificationAgent certificationAgent;

  /// Full onboarding flow with Career Agent.
  Future<AgentResponse<List<CareerRecommendationAI>>> runCareerAnalysis({
    required String userId,
    required Map<String, dynamic> userContext,
  }) {
    return careerAgent.analyzeAndRecommend(
      userId: userId,
      userContext: userContext,
    );
  }

  /// Generate adaptive learning path.
  Future<AgentResponse<LearningPathAI>> generateLearningPath({
    required String userId,
    required String careerId,
    required String userLevel,
    required Map<String, dynamic> preferences,
  }) {
    return learningAgent.generatePath(
      userId: userId,
      careerId: careerId,
      userLevel: userLevel,
      preferences: preferences,
    );
  }

  /// Find best resources for a lesson.
  Future<AgentResponse<List<ResourceAI>>> findResources({
    required String userId,
    required String topic,
    required String userLevel,
    required String language,
    required Map<String, dynamic> preferences,
  }) {
    return resourceAgent.searchResources(
      userId: userId,
      topic: topic,
      userLevel: userLevel,
      language: language,
      preferences: preferences,
    );
  }

  /// Tutor explanation before resource.
  Future<AgentResponse<TutorExplanation>> explainResource({
    required String userId,
    required String resourceId,
    required Map<String, dynamic> userContext,
  }) {
    return tutorAgent.explainBeforeResource(
      userId: userId,
      resourceId: resourceId,
      userContext: userContext,
    );
  }

  /// Analyze progress and adapt.
  Future<AgentResponse<ProgressAnalysis>> analyzeProgress({
    required String userId,
    required Map<String, dynamic> learningData,
  }) {
    return progressAgent.analyzeProgress(
      userId: userId,
      learningData: learningData,
    );
  }

  /// Generate Career Pack.
  Future<AgentResponse<CareerPack>> generateCareerPack({
    required String userId,
    required Map<String, dynamic> userProfile,
    required Map<String, dynamic> completedSkills,
  }) {
    return certificationAgent.generateCareerPack(
      userId: userId,
      userProfile: userProfile,
      completedSkills: completedSkills,
    );
  }
}