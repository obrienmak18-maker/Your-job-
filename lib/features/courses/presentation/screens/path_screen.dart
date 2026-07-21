import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:your_job/core/providers/user_session_provider.dart';
import 'package:your_job/core/theme/app_colors.dart';
import 'package:your_job/core/theme/app_radius.dart';
import 'package:your_job/core/theme/app_spacing.dart';
import 'package:your_job/core/theme/app_typography.dart';
import 'package:your_job/features/courses/domain/models/course.dart';
import 'package:your_job/features/courses/presentation/providers/path_provider.dart';
import 'package:your_job/shared/widgets/widgets.dart';

/// Path screen — visual career journey with course progression.
class PathScreen extends ConsumerWidget {
  const PathScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pathState = ref.watch(pathProvider);
    final session = ref.watch(userSessionProvider);
    final hasCareer = session.hasSelectedCareer;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppColors.backgroundGradient,
        ),
        child: SafeArea(
          child: switch (pathState.isLoading) {
            true => const _PathLoadingView(),
            false => switch (pathState.careerPath) {
              null => _EmptyPathView(hasCareer: hasCareer),
              final path => _PathContentView(path: path),
            },
          },
        ),
      ),
    );
  }
}

class _PathLoadingView extends StatelessWidget {
  const _PathLoadingView();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: CircularProgressIndicator(strokeWidth: 2),
    );
  }
}

class _EmptyPathView extends StatelessWidget {
  const _EmptyPathView({required this.hasCareer});

  final bool hasCareer;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            hasCareer
                ? Icons.map_outlined
                : Icons.explore_outlined,
            size: 64,
            color: AppColors.textTertiary,
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            hasCareer ? 'Parcours en préparation' : 'Choisis ton métier',
            style: AppTypography.h2,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            hasCareer
                ? 'Ton parcours personnalisé arrive bientôt.'
                : 'Commence par découvrir le métier qui te correspond.',
            style: AppTypography.body.copyWith(color: AppColors.textSecondary),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _PathContentView extends ConsumerWidget {
  const _PathContentView({required this.path});

  final CareerPath path;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final progress = path.overallProgress;

    return CustomScrollView(
      slivers: [
        // Header
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.md,
              AppSpacing.md,
              AppSpacing.md,
              AppSpacing.sm,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Ton Parcours', style: AppTypography.h1)
                    .animate()
                    .fadeIn(duration: 400.ms)
                    .slideY(begin: 0.1, end: 0),
                const SizedBox(height: AppSpacing.xxs),
                Text(
                  path.careerTitle,
                  style: AppTypography.h3.copyWith(color: AppColors.primary),
                )
                    .animate(delay: 100.ms)
                    .fadeIn(duration: 400.ms),
                const SizedBox(height: AppSpacing.md),
                // Progress overview card
                YJCard(
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Progression', style: AppTypography.caption),
                            const SizedBox(height: AppSpacing.xxs),
                            Text(
                              '${path.completedCourses} / ${path.courses.length} modules',
                              style: AppTypography.h3,
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        width: 48,
                        height: 48,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            SizedBox(
                              width: 48,
                              height: 48,
                              child: CircularProgressIndicator(
                                value: progress,
                                strokeWidth: 3,
                                backgroundColor: AppColors.cardElevated,
                                color: AppColors.primary,
                              ),
                            ),
                            Text(
                              '${(progress * 100).toInt()}%',
                              style: AppTypography.caption.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ).animate(delay: 150.ms).fadeIn(duration: 400.ms),
                const SizedBox(height: AppSpacing.lg),
                Text('Modules', style: AppTypography.h3)
                    .animate(delay: 200.ms)
                    .fadeIn(duration: 400.ms),
                const SizedBox(height: AppSpacing.sm),
              ],
            ),
          ),
        ),
        // Course list
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
          sliver: SliverList.separated(
            itemCount: path.courses.length,
            separatorBuilder: (_, __) =>
                const SizedBox(height: AppSpacing.sm),
            itemBuilder: (context, index) {
              final delay = (150 * (index + 1)).ms;
              return _CourseCard(
                course: path.courses[index],
              ).animate(delay: delay).fadeIn(duration: 400.ms).slideY(
                    begin: 0.1,
                    end: 0,
                  );
            },
          ),
        ),
        const SliverToBoxAdapter(
          child: SizedBox(height: AppSpacing.xxl),
        ),
      ],
    );
  }
}

class _CourseCard extends StatelessWidget {
  const _CourseCard({
    required this.course,
  });

  final Course course;

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: course.isLocked ? 0.5 : 1.0,
      child: YJCard(
        onTap: course.isLocked ? null : () {},
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Row(
          children: [
            // Status indicator
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: course.isCompleted
                    ? AppColors.success.withValues(alpha: 0.15)
                    : course.isLocked
                        ? AppColors.cardElevated
                        : course.color.withValues(alpha: 0.15),
                borderRadius: AppRadius.mdAll,
              ),
              child: Icon(
                course.isCompleted
                    ? Icons.check_rounded
                    : course.isLocked
                        ? Icons.lock_outline_rounded
                        : course.icon,
                color: course.isCompleted
                    ? AppColors.success
                    : course.isLocked
                        ? AppColors.textDisabled
                        : course.color,
                size: 24,
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    course.title,
                    style: AppTypography.body.copyWith(
                      fontWeight: FontWeight.w600,
                      color: course.isLocked
                          ? AppColors.textDisabled
                          : AppColors.textPrimary,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${course.estimatedMinutes} min • ${course.xpReward} XP',
                    style: AppTypography.caption.copyWith(
                      color: course.isLocked
                          ? AppColors.textDisabled
                          : AppColors.xp,
                    ),
                  ),
                  if (course.progress > 0 && !course.isCompleted) ...[
                    const SizedBox(height: AppSpacing.xxs),
                    YJProgressBar(
                      progress: course.progress,
                      height: 3,
                      color: course.color,
                    ),
                  ],
                ],
              ),
            ),
            if (!course.isLocked)
              Icon(
                course.isCompleted
                    ? Icons.check_circle_rounded
                    : Icons.arrow_forward_ios_rounded,
                color: course.isCompleted
                    ? AppColors.success
                    : AppColors.textTertiary,
                size: 20,
              ),
          ],
        ),
      ),
    );
  }
}