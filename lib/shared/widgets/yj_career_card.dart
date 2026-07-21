import 'package:flutter/material.dart';
import 'package:your_job/core/theme/app_colors.dart';
import 'package:your_job/core/theme/app_radius.dart';
import 'package:your_job/core/theme/app_spacing.dart';
import 'package:your_job/core/theme/app_typography.dart';
import 'package:your_job/features/orientation/domain/models/career.dart';
import 'package:your_job/shared/widgets/yj_card.dart';

/// Card displaying a career recommendation with match score.
class YJCareerCard extends StatelessWidget {
  const YJCareerCard({
    required this.recommendation,
    super.key,
    this.onTap,
    this.isSelected = false,
    this.showRank = true,
  });

  final CareerRecommendation recommendation;
  final VoidCallback? onTap;
  final bool isSelected;
  final bool showRank;

  @override
  Widget build(BuildContext context) {
    final career = recommendation.career;

    return YJCard(
      onTap: onTap,
      elevated: isSelected,
      color: isSelected ? AppColors.cardElevated : null,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              if (showRank) ...[
                _RankBadge(rank: recommendation.rank),
                const SizedBox(width: AppSpacing.sm),
              ],
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: career.color.withValues(alpha: 0.15),
                  borderRadius: AppRadius.mdAll,
                ),
                child: Icon(career.icon, color: career.color, size: 24),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(career.title, style: AppTypography.h3),
                    Text(
                      career.estimatedDuration,
                      style: AppTypography.caption,
                    ),
                  ],
                ),
              ),
              _MatchBadge(score: recommendation.matchScore),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            career.shortDescription,
            style: AppTypography.bodySmall,
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            recommendation.explanation,
            style: AppTypography.bodySmall.copyWith(
              color: AppColors.textSecondary,
              fontStyle: FontStyle.italic,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Wrap(
            spacing: AppSpacing.xxs,
            runSpacing: AppSpacing.xxs,
            children: career.skills.take(3).map((skill) {
              return Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.xs,
                  vertical: AppSpacing.xxs,
                ),
                decoration: BoxDecoration(
                  color: career.color.withValues(alpha: 0.1),
                  borderRadius: AppRadius.fullAll,
                  border: Border.all(
                    color: career.color.withValues(alpha: 0.3),
                  ),
                ),
                child: Text(
                  skill,
                  style: AppTypography.caption.copyWith(color: career.color),
                ),
              );
            }).toList(),
          ),
          if (isSelected) ...[
            const SizedBox(height: AppSpacing.sm),
            Row(
              children: [
                Icon(
                  Icons.check_circle_rounded,
                  color: AppColors.success,
                  size: 18,
                ),
                const SizedBox(width: AppSpacing.xxs),
                Text(
                  'Métier sélectionné',
                  style: AppTypography.caption.copyWith(
                    color: AppColors.success,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _RankBadge extends StatelessWidget {
  const _RankBadge({required this.rank});

  final int rank;

  @override
  Widget build(BuildContext context) {
    final colors = [
      AppColors.accent,
      AppColors.textSecondary,
      const Color(0xFFCD7F32),
    ];
    final color = colors[(rank - 1).clamp(0, colors.length - 1)];

    return Container(
      width: 28,
      height: 28,
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.2),
        shape: BoxShape.circle,
        border: Border.all(color: color),
      ),
      alignment: Alignment.center,
      child: Text(
        '#$rank',
        style: AppTypography.caption.copyWith(
          color: color,
          fontWeight: FontWeight.w700,
          fontSize: 11,
        ),
      ),
    );
  }
}

class _MatchBadge extends StatelessWidget {
  const _MatchBadge({required this.score});

  final int score;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.xxs,
      ),
      decoration: BoxDecoration(
        gradient: AppColors.primaryGradient,
        borderRadius: AppRadius.fullAll,
      ),
      child: Text(
        '$score%',
        style: AppTypography.caption.copyWith(
          color: AppColors.textPrimary,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
