import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:your_job/core/theme/app_colors.dart';
import 'package:your_job/core/theme/app_radius.dart';
import 'package:your_job/core/theme/app_spacing.dart';
import 'package:your_job/core/theme/app_typography.dart';
import 'package:your_job/features/ai_agents/domain/models/resource_models.dart';

/// A widget that displays a list of chapters for a long video resource.
class YJChapterList extends StatelessWidget {
  const YJChapterList({
    super.key,
    required this.chapters,
    required this.completedChapters,
    required this.onChapterTap,
  });

  final List<ResourceChapter> chapters;
  final List<String> completedChapters;
  final ValueChanged<ResourceChapter> onChapterTap;

  String _formatDuration(int seconds) {
    final m = seconds ~/ 60;
    final s = seconds % 60;
    return '${m}m ${s.toString().padLeft(2, '0')}s';
  }

  @override
  Widget build(BuildContext context) {
    if (chapters.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Chapitres',
          style: AppTypography.h3,
        ),
        const SizedBox(height: AppSpacing.sm),
        ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: chapters.length,
          separatorBuilder: (_, __) => const SizedBox(height: AppSpacing.xs),
          itemBuilder: (context, index) {
            final chapter = chapters[index];
            final isCompleted = completedChapters.contains(chapter.chapterId);
            
            return InkWell(
              onTap: () => onChapterTap(chapter),
              borderRadius: AppRadius.mdAll,
              child: Container(
                padding: const EdgeInsets.all(AppSpacing.md),
                decoration: BoxDecoration(
                  color: AppColors.card,
                  borderRadius: AppRadius.mdAll,
                  border: Border.all(
                    color: isCompleted ? AppColors.success.withValues(alpha: 0.3) : AppColors.border,
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: isCompleted ? AppColors.success.withValues(alpha: 0.2) : AppColors.surface,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        isCompleted ? PhosphorIconsRegular.check : PhosphorIconsRegular.play,
                        color: isCompleted ? AppColors.success : AppColors.textSecondary,
                        size: 16,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            chapter.title,
                            style: AppTypography.body.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          if (chapter.description != null) ...[
                            const SizedBox(height: 2),
                            Text(
                              chapter.description!,
                              style: AppTypography.caption.copyWith(
                                color: AppColors.textSecondary,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ],
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Text(
                      _formatDuration(chapter.duration),
                      style: AppTypography.caption.copyWith(
                        color: AppColors.textTertiary,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}
