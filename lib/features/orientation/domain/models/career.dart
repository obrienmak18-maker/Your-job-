import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

/// Represents a career path available in YOUR JOB.
class Career extends Equatable {
  const Career({
    required this.id,
    required this.title,
    required this.shortDescription,
    required this.icon,
    required this.color,
    required this.skills,
    required this.estimatedDuration,
    required this.interestTags,
    required this.motivationTags,
    required this.workStyleTags,
  });

  final String id;
  final String title;
  final String shortDescription;
  final IconData icon;
  final Color color;
  final List<String> skills;
  final String estimatedDuration;
  final List<String> interestTags;
  final List<String> motivationTags;
  final List<String> workStyleTags;

  @override
  List<Object?> get props => [id];
}

/// A career recommendation with match score and AI explanation.
class CareerRecommendation extends Equatable {
  const CareerRecommendation({
    required this.career,
    required this.matchScore,
    required this.explanation,
    required this.rank,
  });

  final Career career;
  final int matchScore;
  final String explanation;
  final int rank;

  @override
  List<Object?> get props => [career.id, rank];
}
