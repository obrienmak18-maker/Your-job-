import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:your_job/core/theme/app_colors.dart';
import 'package:your_job/core/theme/app_radius.dart';
import 'package:your_job/core/theme/app_spacing.dart';
import 'package:your_job/core/theme/app_typography.dart';
import 'package:your_job/features/courses/domain/models/course.dart';
import 'package:your_job/shared/widgets/widgets.dart';

/// Lesson screen — interactive learning content.
class LessonScreen extends ConsumerStatefulWidget {
  const LessonScreen({
    required this.course,
    required this.lesson,
    super.key,
  });

  final Course course;
  final Lesson lesson;

  @override
  ConsumerState<LessonScreen> createState() => _LessonScreenState();
}

class _LessonScreenState extends ConsumerState<LessonScreen> {
  bool _isCompleted = false;

  @override
  Widget build(BuildContext context) {
    final lesson = widget.lesson;
    final course = widget.course;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppColors.backgroundGradient,
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Top bar
              Padding(
                padding: const EdgeInsets.all(AppSpacing.md),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back_rounded),
                      onPressed: () => context.pop(),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            course.title,
                            style: AppTypography.caption,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          Text(
                            lesson.title,
                            style: AppTypography.body.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.sm,
                        vertical: AppSpacing.xxs,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withValues(alpha: 0.15),
                        borderRadius: AppRadius.fullAll,
                      ),
                      child: Text(
                        '+${lesson.xpReward} XP',
                        style: AppTypography.caption.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Content
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  child: _LessonContent(
                    lesson: lesson,
                    isCompleted: _isCompleted,
                  ),
                ),
              ),

              // Bottom actions
              Padding(
                padding: const EdgeInsets.all(AppSpacing.md),
                child: YJButton(
                  label: _isCompleted ? 'Continuer' : 'Marquer comme terminé',
                  icon: _isCompleted
                      ? Icons.arrow_forward_rounded
                      : Icons.check_rounded,
                  variant: _isCompleted
                      ? YJButtonVariant.primary
                      : YJButtonVariant.secondary,
                  onPressed: () {
                    setState(() => _isCompleted = !_isCompleted);
                    if (_isCompleted) {
                      Future.delayed(const Duration(milliseconds: 600), () {
                        if (mounted) context.pop();
                      });
                    }
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(AppSpacing.md, 0, AppSpacing.md, AppSpacing.md),
                child: TextButton.icon(
                  onPressed: () {
                    context.push('/ai-coach', extra: {'resourceId': lesson.id});
                  },
                  icon: const Icon(PhosphorIconsRegular.robot, size: 18),
                  label: const Text('Je suis bloqué'),
                  style: TextButton.styleFrom(
                    foregroundColor: AppColors.primary,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LessonContent extends StatelessWidget {
  const _LessonContent({
    required this.lesson,
    required this.isCompleted,
  });

  final Lesson lesson;
  final bool isCompleted;

  @override
  Widget build(BuildContext context) {
    // Placeholder: render different content types
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (lesson.type == LessonType.video)
          Container(
            height: 200,
            width: double.infinity,
            decoration: BoxDecoration(
              color: AppColors.card,
              borderRadius: AppRadius.lgAll,
              border: Border.all(color: AppColors.border),
            ),
            child: const Center(
              child: Icon(PhosphorIconsRegular.playCircle, size: 48, color: AppColors.textSecondary),
            ),
          )
        else if (lesson.type == LessonType.quiz)
          Container(
            padding: const EdgeInsets.all(AppSpacing.md),
            decoration: BoxDecoration(
              color: AppColors.card,
              borderRadius: AppRadius.lgAll,
              border: Border.all(color: AppColors.border),
            ),
            child: Text('Quiz: ${lesson.title}', style: AppTypography.body),
          )
        else
          Container(
            padding: const EdgeInsets.all(AppSpacing.md),
            decoration: BoxDecoration(
              color: AppColors.card,
              borderRadius: AppRadius.lgAll,
              border: Border.all(color: AppColors.border),
            ),
            child: Text(lesson.title, style: AppTypography.body),
          ),
        const SizedBox(height: AppSpacing.md),
        Text('Description', style: AppTypography.h3),
        const SizedBox(height: AppSpacing.sm),
        Text(
          'Cette leçon couvre les concepts essentiels.',
          style: AppTypography.body.copyWith(color: AppColors.textSecondary),
        ),
      ],
    );
  }
}