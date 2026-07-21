import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

/// Represents a post in the community feed.
class CommunityPost extends Equatable {
  const CommunityPost({
    required this.id,
    required this.authorName,
    required this.authorAvatar,
    required this.careerTitle,
    required this.content,
    required this.timestamp,
    this.imageUrl,
    this.likes = 0,
    this.commentCount = 0,
    this.isLiked = false,
    this.isPinned = false,
    this.tags = const [],
  });

  final String id;
  final String authorName;
  final String authorAvatar;
  final String careerTitle;
  final String content;
  final DateTime timestamp;
  final String? imageUrl;
  final int likes;
  final int commentCount;
  final bool isLiked;
  final bool isPinned;
  final List<String> tags;

  String get timeAgo {
    final diff = DateTime.now().difference(timestamp);
    if (diff.inMinutes < 1) return 'À l\'instant';
    if (diff.inMinutes < 60) return 'Il y a ${diff.inMinutes} min';
    if (diff.inHours < 24) return 'Il y a ${diff.inHours}h';
    if (diff.inDays < 7) return 'Il y a ${diff.inDays}j';
    return '${timestamp.day}/${timestamp.month}/${timestamp.year}';
  }

  CommunityPost copyWith({
    int? likes,
    int? commentCount,
    bool? isLiked,
  }) {
    return CommunityPost(
      id: id,
      authorName: authorName,
      authorAvatar: authorAvatar,
      careerTitle: careerTitle,
      content: content,
      timestamp: timestamp,
      imageUrl: imageUrl,
      likes: likes ?? this.likes,
      commentCount: commentCount ?? this.commentCount,
      isLiked: isLiked ?? this.isLiked,
      isPinned: isPinned,
      tags: tags,
    );
  }

  @override
  List<Object?> get props => [id];
}

/// Represents a comment on a post.
class CommunityComment extends Equatable {
  const CommunityComment({
    required this.id,
    required this.postId,
    required this.authorName,
    required this.authorAvatar,
    required this.content,
    required this.timestamp,
    this.likes = 0,
    this.isLiked = false,
  });

  final String id;
  final String postId;
  final String authorName;
  final String authorAvatar;
  final String content;
  final DateTime timestamp;
  final int likes;
  final bool isLiked;

  String get timeAgo {
    final diff = DateTime.now().difference(timestamp);
    if (diff.inMinutes < 1) return 'À l\'instant';
    if (diff.inMinutes < 60) return 'Il y a ${diff.inMinutes} min';
    if (diff.inHours < 24) return 'Il y a ${diff.inHours}h';
    if (diff.inDays < 7) return 'Il y a ${diff.inDays}j';
    return '${timestamp.day}/${timestamp.month}/${timestamp.year}';
  }

  @override
  List<Object?> get props => [id];
}

/// Sample community data.
class CommunitySampleData {
  static final List<CommunityPost> posts = [
    CommunityPost(
      id: 'post-1',
      authorName: 'Thomas',
      authorAvatar: 'T',
      careerTitle: 'Développeur Web',
      content: 'Je viens de terminer mon premier site portfolio ! 🎉 Après 3 semaines d\'apprentissage, j\'ai enfin un site à montrer aux recruteurs. Merci à la communauté pour les conseils !',
      timestamp: DateTime.now().subtract(const Duration(minutes: 25)),
      likes: 24,
      commentCount: 5,
      isPinned: true,
      tags: ['projet', 'portfolio', 'html-css'],
    ),
    CommunityPost(
      id: 'post-2',
      authorName: 'Sophie',
      authorAvatar: 'S',
      careerTitle: 'UI Designer',
      content: 'Petite question : vous utilisez quel outil pour vos wireframes ? Je commence un nouveau projet et j\'hésite entre Figma et Sketch.',
      timestamp: DateTime.now().subtract(const Duration(hours: 2)),
      likes: 12,
      commentCount: 8,
      tags: ['design', 'figma', 'question'],
    ),
    CommunityPost(
      id: 'post-3',
      authorName: 'Lucas',
      authorAvatar: 'L',
      careerTitle: 'Data Analyst',
      content: 'Je partage mon tableau de bord Excel pour le suivi des KPIs. N\'hésitez pas à l\'utiliser comme template ! 📊',
      timestamp: DateTime.now().subtract(const Duration(hours: 5)),
      likes: 31,
      commentCount: 3,
      imageUrl: null,
      tags: ['data', 'excel', 'partage'],
    ),
    CommunityPost(
      id: 'post-4',
      authorName: 'Emma',
      authorAvatar: 'E',
      careerTitle: 'Développeur Mobile',
      content: 'Jour 30 de ma série d\'apprentissage ! 🔥 Je n\'ai jamais été aussi constante. YOUR JOB rend l\'apprentissage vraiment addictif.',
      timestamp: DateTime.now().subtract(const Duration(hours: 8)),
      likes: 45,
      commentCount: 7,
      tags: ['motivation', 'streak', 'flutter'],
    ),
    CommunityPost(
      id: 'post-5',
      authorName: 'Camille',
      authorAvatar: 'C',
      careerTitle: 'Marketing Digital',
      content: 'Quelqu\'un a déjà passé la certification Google Ads ? Des conseils pour la préparer ?',
      timestamp: DateTime.now().subtract(const Duration(days: 1)),
      likes: 8,
      commentCount: 12,
      tags: ['marketing', 'certification', 'google-ads'],
    ),
  ];

  static final Map<String, List<CommunityComment>> comments = {
    'post-1': [
      const CommunityComment(
        id: 'c1',
        postId: 'post-1',
        authorName: 'Lucas',
        authorAvatar: 'L',
        content: 'Félicitations ! Tu peux partager le lien ?',
        timestamp: DateTime.now().subtract(Duration(minutes: 20)),
        likes: 3,
      ),
      const CommunityComment(
        id: 'c2',
        postId: 'post-1',
        authorName: 'Sophie',
        authorAvatar: 'S',
        content: 'Super travail ! Le design a l\'air propre 👏',
        timestamp: DateTime.now().subtract(Duration(minutes: 15)),
        likes: 5,
      ),
    ],
    'post-2': [
      const CommunityComment(
        id: 'c3',
        postId: 'post-2',
        authorName: 'Thomas',
        authorAvatar: 'T',
        content: 'Figma sans hésitation ! La collaboration en temps réel est imbattable.',
        timestamp: DateTime.now().subtract(Duration(hours: 1, minutes: 45)),
        likes: 8,
      ),
    ],
  };
}