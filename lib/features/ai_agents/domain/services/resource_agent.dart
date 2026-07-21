import 'dart:async';
import 'package:your_job/features/ai_agents/domain/models/agent_request.dart';
import 'package:your_job/features/ai_agents/domain/models/resource_models.dart';

/// Resource Agent — finds best external resources.
class ResourceAgent {
  const ResourceAgent();

  /// Search resources for a lesson/topic.
  Future<AgentResponse<List<ResourceAI>>> searchResources({
    required String userId,
    required String topic,
    required String userLevel,
    required String language,
    required Map<String, dynamic> preferences,
  }) async {
    await Future.delayed(const Duration(milliseconds: 700));

    // Mock resources
    final resources = <ResourceAI>[
      ResourceAI(
        resourceId: 'res-1',
        title: 'Introduction à $topic',
        type: 'video',
        url: 'https://youtube.com/watch?v=example1',
        duration: 600,
        language: language,
        qualityScore: 0.9,
        relevanceScore: 0.95,
        author: 'Expert Tech',
        description: 'Vidéo complète pour débutants',
      ),
      ResourceAI(
        resourceId: 'res-2',
        title: 'Guide complet $topic',
        type: 'blog',
        url: 'https://medium.com/example',
        duration: 900,
        language: language,
        qualityScore: 0.85,
        relevanceScore: 0.88,
        author: 'Pro Blog',
        description: 'Article détaillé avec exemples',
      ),
      ResourceAI(
        resourceId: 'res-3',
        title: 'Tutoriel pratique $topic',
        type: 'tutorial',
        url: 'https://tutorial.com/example',
        duration: 1200,
        language: language,
        qualityScore: 0.92,
        relevanceScore: 0.90,
        author: 'Code Academy',
        description: 'Tutoriel pas à pas',
      ),
    ];

    // Sort by relevance
    resources.sort((a, b) => b.relevanceScore.compareTo(a.relevanceScore));

    return AgentResponse(success: true, data: resources);
  }

  /// Split long video into chapters.
  Future<AgentResponse<List<ResourceChapter>>> splitIntoChapters({
    required String resourceId,
    required int totalDuration,
    required int maxChapterDuration,
  }) async {
    await Future.delayed(const Duration(milliseconds: 500));

    final chapters = <ResourceChapter>[];
    int start = 0;
    int chapterNum = 1;

    while (start < totalDuration) {
      final end = (start + maxChapterDuration > totalDuration)
          ? totalDuration
          : start + maxChapterDuration;

      chapters.add(ResourceChapter(
        chapterId: 'ch-$resourceId-$chapterNum',
        title: 'Chapitre $chapterNum',
        startTime: start,
        endTime: end,
      ));

      start = end;
      chapterNum++;
    }

    return AgentResponse(success: true, data: chapters);
  }

  /// Score a resource based on multiple factors.
  Future<AgentResponse<double>> scoreResource({
    required Map<String, dynamic> resource,
    required String userLevel,
    required String language,
  }) async {
    await Future.delayed(const Duration(milliseconds: 200));

    // Mock scoring
    final score = 0.85 + (DateTime.now().millisecondsSinceEpoch % 100) / 1000;

    return AgentResponse(success: true, data: score);
  }
}