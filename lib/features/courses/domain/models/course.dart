import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

/// Represents a course/module in a career path.
class Course extends Equatable {
  const Course({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
    required this.estimatedMinutes,
    required this.xpReward,
    required this.order,
    this.isLocked = false,
    this.isCompleted = false,
    this.progress = 0.0,
    this.lessons = const [],
  });

  final String id;
  final String title;
  final String description;
  final IconData icon;
  final Color color;
  final int estimatedMinutes;
  final int xpReward;
  final int order;
  final bool isLocked;
  final bool isCompleted;
  final double progress;
  final List<Lesson> lessons;

  Course copyWith({
    bool? isLocked,
    bool? isCompleted,
    double? progress,
    List<Lesson>? lessons,
  }) {
    return Course(
      id: id,
      title: title,
      description: description,
      icon: icon,
      color: color,
      estimatedMinutes: estimatedMinutes,
      xpReward: xpReward,
      order: order,
      isLocked: isLocked ?? this.isLocked,
      isCompleted: isCompleted ?? this.isCompleted,
      progress: progress ?? this.progress,
      lessons: lessons ?? this.lessons,
    );
  }

  @override
  List<Object?> get props => [id];
}

/// Represents a single lesson within a course.
class Lesson extends Equatable {
  const Lesson({
    required this.id,
    required this.title,
    required this.type,
    required this.order,
    this.isCompleted = false,
    this.xpReward = 10,
  });

  final String id;
  final String title;
  final LessonType type;
  final int order;
  final bool isCompleted;
  final int xpReward;

  Lesson copyWith({bool? isCompleted}) {
    return Lesson(
      id: id,
      title: title,
      type: type,
      order: order,
      isCompleted: isCompleted ?? this.isCompleted,
      xpReward: xpReward,
    );
  }

  @override
  List<Object?> get props => [id];
}

/// Type of lesson content.
enum LessonType {
  introduction,
  video,
  reading,
  interactive,
  quiz,
  exercise,
  project,
  summary,
}

/// Represents a career path with all its courses.
class CareerPath extends Equatable {
  const CareerPath({
    required this.careerId,
    required this.careerTitle,
    required this.courses,
    this.totalXp = 0,
    this.completedCourses = 0,
  });

  final String careerId;
  final String careerTitle;
  final List<Course> courses;
  final int totalXp;
  final int completedCourses;

  double get overallProgress {
    if (courses.isEmpty) return 0;
    return completedCourses / courses.length;
  }

  CareerPath copyWith({
    List<Course>? courses,
    int? totalXp,
    int? completedCourses,
  }) {
    return CareerPath(
      careerId: careerId,
      careerTitle: careerTitle,
      courses: courses ?? this.courses,
      totalXp: totalXp ?? this.totalXp,
      completedCourses: completedCourses ?? this.completedCourses,
    );
  }

  @override
  List<Object?> get props => [careerId];
}