import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:your_job/core/providers/user_session_provider.dart';
import 'package:your_job/features/courses/data/course_repository.dart';
import 'package:your_job/features/courses/domain/models/course.dart';
import 'package:your_job/features/ai_agents/domain/services/adaptive_engine.dart';

/// State for the career path / learning journey screen.
class PathState {
  const PathState({
    this.careerPath,
    this.isLoading = true,
    this.errorMessage,
    this.dynamicScore = 0.2,
  });

  final CareerPath? careerPath;
  final bool isLoading;
  final String? errorMessage;
  final double dynamicScore;

  String get adaptiveLevel => AdaptiveEngine.getAdaptiveLevel(dynamicScore);

  PathState copyWith({
    CareerPath? careerPath,
    bool? isLoading,
    String? errorMessage,
    double? dynamicScore,
    bool clearError = false,
  }) {
    return PathState(
      careerPath: careerPath ?? this.careerPath,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      dynamicScore: dynamicScore ?? this.dynamicScore,
    );
  }
}

/// Notifier managing the career path data.
class PathNotifier extends StateNotifier<PathState> {
  PathNotifier(this._ref) : super(const PathState()) {
    _loadPath();
  }

  final Ref _ref;
  final _repository = CourseRepository();

  Future<void> _loadPath() async {
    final session = _ref.read(userSessionProvider);
    final career = session.selectedCareer;

    if (career == null) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: 'Aucun métier sélectionné.',
      );
      return;
    }

    // Simulate loading delay
    await Future.delayed(const Duration(milliseconds: 500));

    final path = _repository.getPathForCareer(career.id, career.title);
    state = state.copyWith(careerPath: path, isLoading: false);
  }

  /// Mark a course as completed and unlock the next one.
  Future<void> completeCourse(String courseId, {double quizScore = 0.8, int timeTakenSeconds = 1200, int expectedTimeSeconds = 1200, int errorsCount = 0}) async {
    final path = state.careerPath;
    if (path == null) return;

    final updatedCourses = path.courses.map((course) {
      if (course.id == courseId) {
        return course.copyWith(isCompleted: true, progress: 1.0);
      }
      return course;
    }).toList();

    // Unlock the next course
    final courseIndex = updatedCourses.indexWhere((c) => c.id == courseId);
    if (courseIndex >= 0 && courseIndex + 1 < updatedCourses.length) {
      updatedCourses[courseIndex + 1] =
          updatedCourses[courseIndex + 1].copyWith(isLocked: false);
    }

    final completedCount = updatedCourses.where((c) => c.isCompleted).length;
    final updatedPath = path.copyWith(
      courses: updatedCourses,
      completedCourses: completedCount,
    );

    // Calculate new adaptive score
    final newScore = AdaptiveEngine.calculateDynamicScore(
      currentScore: state.dynamicScore,
      quizScore: quizScore,
      timeTakenSeconds: timeTakenSeconds,
      expectedTimeSeconds: expectedTimeSeconds,
      errorsCount: errorsCount,
      currentStreak: 1, // Mock streak
    );

    state = state.copyWith(careerPath: updatedPath, dynamicScore: newScore);
  }
}

final pathProvider = StateNotifierProvider<PathNotifier, PathState>(
  PathNotifier.new,
);