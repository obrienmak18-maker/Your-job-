import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

/// Represents a portfolio project built during the learning journey.
class PortfolioProject extends Equatable {
  const PortfolioProject({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
    required this.tags,
    required this.createdAt,
    this.imageUrl,
    this.isPublic = false,
    this.likes = 0,
    this.views = 0,
    this.githubUrl,
    this.liveUrl,
  });

  final String id;
  final String title;
  final String description;
  final IconData icon;
  final Color color;
  final List<String> tags;
  final DateTime createdAt;
  final String? imageUrl;
  final bool isPublic;
  final int likes;
  final int views;
  final String? githubUrl;
  final String? liveUrl;

  String get timeAgo {
    final diff = DateTime.now().difference(createdAt);
    if (diff.inDays < 1) return "Aujourd'hui";
    if (diff.inDays < 7) return 'Il y a ${diff.inDays}j';
    if (diff.inDays < 30) return 'Il y a ${(diff.inDays / 7).floor()} semaines';
    return '${createdAt.day}/${createdAt.month}/${createdAt.year}';
  }

  PortfolioProject copyWith({
    bool? isPublic,
    int? likes,
    int? views,
    String? githubUrl,
    String? liveUrl,
  }) {
    return PortfolioProject(
      id: id,
      title: title,
      description: description,
      icon: icon,
      color: color,
      tags: tags,
      createdAt: createdAt,
      imageUrl: imageUrl,
      isPublic: isPublic ?? this.isPublic,
      likes: likes ?? this.likes,
      views: views ?? this.views,
      githubUrl: githubUrl ?? this.githubUrl,
      liveUrl: liveUrl ?? this.liveUrl,
    );
  }

  @override
  List<Object?> get props => [id];
}

/// Represents the user's public portfolio profile.
class PortfolioProfile extends Equatable {
  const PortfolioProfile({
    required this.userId,
    this.languages = const [],
    this.socialLinks = const {},
    this.githubUrl,
    this.gitlabUrl,
    this.linkedinUrl,
    this.behanceUrl,
    this.dribbbleUrl,
    this.websiteUrl,
    this.cvPdfUrl,
  });

  final String userId;
  final List<String> languages;
  final Map<String, String> socialLinks;
  final String? githubUrl;
  final String? gitlabUrl;
  final String? linkedinUrl;
  final String? behanceUrl;
  final String? dribbbleUrl;
  final String? websiteUrl;
  final String? cvPdfUrl;

  @override
  List<Object?> get props => [userId, languages, socialLinks];
}

/// Sample portfolio projects.
class PortfolioSampleData {
  static final List<PortfolioProject> projects = [
    PortfolioProject(
      id: 'portfolio-1',
      title: 'Site Portfolio Personnel',
      description: 'Site web personnel présentant mes projets et compétences en développement web. Créé avec HTML, CSS et JavaScript.',
      icon: Icons.language_rounded,
      color: const Color(0xFF5B5FEF),
      tags: ['HTML', 'CSS', 'JavaScript'],
      createdAt: DateTime.now().subtract(const Duration(days: 5)),
      isPublic: true,
      likes: 12,
      views: 148,
      githubUrl: 'https://github.com/example/portfolio',
    ),
    PortfolioProject(
      id: 'portfolio-2',
      title: 'Application de Gestion de Tâches',
      description: 'Application mobile permettant de gérer ses tâches quotidiennes avec notifications et synchronisation.',
      icon: Icons.checklist_rtl_rounded,
      color: const Color(0xFF34C759),
      tags: ['Flutter', 'Firebase', 'UI/UX'],
      createdAt: DateTime.now().subtract(const Duration(days: 12)),
      isPublic: true,
      likes: 8,
      views: 95,
      githubUrl: 'https://github.com/example/todo',
    ),
  ];
}