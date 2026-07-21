import 'package:equatable/equatable.dart';

/// External resource recommended by Resource Agent.
class ResourceAI extends Equatable {
  const ResourceAI({
    required this.resourceId,
    required this.title,
    required this.type,
    required this.url,
    required this.duration,
    required this.language,
    required this.qualityScore,
    required this.relevanceScore,
    this.author,
    this.thumbnailUrl,
    this.description,
    this.chapters = const [],
    this.completedChapters = const [],
  });

  final String resourceId;
  final String title;
  final String type;
  final String url;
  final int duration;
  final String language;
  final double qualityScore;
  final double relevanceScore;
  final String? author;
  final String? thumbnailUrl;
  final String? description;
  final List<ResourceChapter> chapters;
  final List<String> completedChapters;

  bool get isLong => duration > 1200; // 20 minutes in seconds

  @override
  List<Object?> get props => [resourceId, title, type, url, duration, qualityScore, relevanceScore, chapters, completedChapters];
}

/// Chapter split for long videos.
class ResourceChapter extends Equatable {
  const ResourceChapter({
    required this.chapterId,
    required this.title,
    required this.startTime,
    required this.endTime,
    this.description,
  });

  final String chapterId;
  final String title;
  final int startTime;
  final int endTime;
  final String? description;

  int get duration => endTime - startTime;

  @override
  List<Object?> get props => [chapterId, title, startTime, endTime];
}