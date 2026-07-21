import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:your_job/core/constants/app_routes.dart';
import 'package:your_job/core/theme/app_colors.dart';
import 'package:your_job/core/theme/app_radius.dart';
import 'package:your_job/core/theme/app_spacing.dart';
import 'package:your_job/core/theme/app_typography.dart';
import 'package:your_job/features/orientation/domain/models/career.dart';
import 'package:your_job/features/orientation/presentation/providers/orientation_provider.dart';
import 'package:your_job/shared/widgets/widgets.dart';
import 'package:your_job/shared/widgets/yj_career_card.dart';

/// Screen to confirm career selection and start the learning path.
class CareerSelectionScreen extends ConsumerWidget {
  const CareerSelectionScreen({
    required this.recommendation,
    super.key,
  });

  final CareerRecommendation recommendation;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final career = recommendation.career;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppColors.backgroundGradient,
        ),
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(AppSpacing.md),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back_rounded),
                      onPressed: () => context.pop(),
                    ),
                    Expanded(
                      child: Text(
                        'Choisir ce métier',
                        style: AppTypography.h3,
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(width: 48),
                  ],
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.md,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _CareerHero(career: career, matchScore: recommendation.matchScore)
                          .animate()
                          .fadeIn(duration: 400.ms)
                          .scale(
                            begin: const Offset(0.95, 0.95),
                            end: const Offset(1, 1),
                          ),
                      const SizedBox(height: AppSpacing.lg),
                      YJCareerCard(
                        recommendation: recommendation,
                        showRank: false,
                        isSelected: true,
                      )
                          .animate(delay: 100.ms)
                          .fadeIn(duration: 400.ms),
                      const SizedBox(height: AppSpacing.lg),
                      Text('Compétences à acquérir', style: AppTypography.h3)
                          .animate(delay: 200.ms)
                          .fadeIn(duration: 400.ms),
                      const SizedBox(height: AppSpacing.sm),
                      _SkillsGrid(skills: career.skills)
                          .animate(delay: 250.ms)
                          .fadeIn(duration: 400.ms),
                      const SizedBox(height: AppSpacing.lg),
                      YJCard(
                        child: Row(
                          children: [
                            Icon(
                              PhosphorIconsRegular.clock,
                              color: AppColors.textSecondary,
                            ),
                            const SizedBox(width: AppSpacing.sm),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Durée estimée',
                                    style: AppTypography.caption,
                                  ),
                                  Text(
                                    career.estimatedDuration,
                                    style: AppTypography.body,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      )
                          .animate(delay: 300.ms)
                          .fadeIn(duration: 400.ms),
                      const SizedBox(height: AppSpacing.xxl),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(AppSpacing.md),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    YJButton(
                      label: 'Commencer mon parcours',
                      icon: Icons.rocket_launch_rounded,
                      onPressed: () {
                        ref
                            .read(orientationProvider.notifier)
                            .selectCareer(career);
                        context.go(AppRoutes.home);
                      },
                    )
                        .animate(delay: 350.ms)
                        .fadeIn(duration: 400.ms)
                        .slideY(begin: 0.2, end: 0),
                    const SizedBox(height: AppSpacing.sm),
                    YJButton(
                      label: 'Voir les autres métiers',
                      variant: YJButtonVariant.ghost,
                      isExpanded: true,
                      onPressed: () => context.pop(),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CareerHero extends StatelessWidget {
  const _CareerHero({
    required this.career,
    required this.matchScore,
  });

  final Career career;
  final int matchScore;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            career.color.withValues(alpha: 0.25),
            AppColors.card,
          ],
        ),
        borderRadius: AppRadius.xlAll,
        border: Border.all(color: career.color.withValues(alpha: 0.3)),
      ),
      child: Column(
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: career.color.withValues(alpha: 0.2),
              borderRadius: AppRadius.lgAll,
            ),
            child: Icon(career.icon, color: career.color, size: 40),
          ),
          const SizedBox(height: AppSpacing.md),
          Text(career.title, style: AppTypography.h1, textAlign: TextAlign.center),
          const SizedBox(height: AppSpacing.xs),
          Text(
            '$matchScore% de compatibilité',
            style: AppTypography.body.copyWith(color: career.color),
          ),
        ],
      ),
    );
  }
}

class _SkillsGrid extends StatelessWidget {
  const _SkillsGrid({required this.skills});

  final List<String> skills;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: AppSpacing.xs,
      runSpacing: AppSpacing.xs,
      children: skills.map((skill) {
        return Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: AppSpacing.sm,
          ),
          decoration: BoxDecoration(
            color: AppColors.card,
            borderRadius: AppRadius.fullAll,
            border: Border.all(color: AppColors.border),
          ),
          child: Text(skill, style: AppTypography.body),
        );
      }).toList(),
    );
  }
}
