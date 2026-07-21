import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:your_job/core/theme/app_colors.dart';
import 'package:your_job/core/theme/app_radius.dart';
import 'package:your_job/core/theme/app_spacing.dart';
import 'package:your_job/core/theme/app_typography.dart';
import 'package:your_job/features/portfolio/domain/models/portfolio_project.dart';
import 'package:your_job/shared/widgets/widgets.dart';

/// Portfolio screen — showcase of built projects.
class PortfolioScreen extends ConsumerWidget {
  const PortfolioScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final projects = PortfolioSampleData.projects;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppColors.backgroundGradient,
        ),
        child: SafeArea(
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text('Mon Portfolio', style: AppTypography.h1)
                              .animate()
                              .fadeIn(duration: 400.ms),
                          const Spacer(),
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
                              '${projects.length} projets',
                              style: AppTypography.caption.copyWith(
                                color: AppColors.primary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.xxs),
                      Text(
                        'Construis ton portfolio au fil de ta progression',
                        style: AppTypography.body.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ).animate(delay: 100.ms).fadeIn(duration: 400.ms),
                      const SizedBox(height: AppSpacing.lg),
                      _PortfolioProfileHeader(),
                    ],
                  ),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                sliver: SliverGrid(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: AppSpacing.sm,
                    crossAxisSpacing: AppSpacing.sm,
                    childAspectRatio: 0.75,
                  ),
                  itemCount: projects.length + 1, // +1 for add button
                  itemBuilder: (context, index) {
                    final delay = (100 * index).ms;
                    if (index == 0) {
                      return _AddProjectCard()
                          .animate(delay: delay)
                          .fadeIn(duration: 400.ms);
                    }
                    final project = projects[index - 1];
                    return _ProjectCard(project: project)
                        .animate(delay: delay)
                        .fadeIn(duration: 400.ms);
                  },
                ),
              ),
              const SliverToBoxAdapter(child: SizedBox(height: AppSpacing.xxl)),
            ],
          ),
        ),
      ),
    );
  }
}

class _PortfolioProfileHeader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Liens professionnels', style: AppTypography.h3),
        const SizedBox(height: AppSpacing.sm),
        Row(
          children: [
            _LinkButton(icon: PhosphorIconsRegular.githubLogo, label: 'GitHub'),
            const SizedBox(width: AppSpacing.sm),
            _LinkButton(icon: PhosphorIconsRegular.linkedinLogo, label: 'LinkedIn'),
            const SizedBox(width: AppSpacing.sm),
            _LinkButton(icon: PhosphorIconsRegular.globe, label: 'Site Web'),
          ],
        ),
      ],
    );
  }
}

class _LinkButton extends StatelessWidget {
  const _LinkButton({required this.icon, required this.label});
  
  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        // Open URL logic
      },
      borderRadius: AppRadius.smAll,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: AppRadius.smAll,
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          children: [
            Icon(icon, size: 16, color: AppColors.textSecondary),
            const SizedBox(width: 6),
            Text(label, style: AppTypography.caption.copyWith(fontWeight: FontWeight.w600)),
          ],
        ),
      ),
    );
  }
}

class _AddProjectCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _showAddProjectDialog(context),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: AppRadius.lgAll,
          border: Border.all(color: AppColors.border, style: BorderStyle.solid),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              PhosphorIconsRegular.plus,
              color: AppColors.textTertiary,
              size: 32,
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              'Nouveau projet',
              style: AppTypography.bodySmall.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

void _showAddProjectDialog(BuildContext context) {
  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      backgroundColor: AppColors.surface,
      shape: RoundedRectangleBorder(borderRadius: AppRadius.lgAll),
      title: Text('Nouveau projet', style: AppTypography.h3),
      content: const Text(
        'Cette fonctionnalité sera disponible prochainement. '
        'Tu pourras créer et partager tes projets ici.',
        style: AppTypography.bodySmall,
      ),
      actions: [
        YJButton(
          label: 'Compris',
          isExpanded: false,
          onPressed: () => Navigator.pop(context),
        ),
      ],
    ),
  );
}

class _ProjectCard extends StatelessWidget {
  const _ProjectCard({required this.project});

  final PortfolioProject project;

  @override
  Widget build(BuildContext context) {
    return YJCard(
      onTap: () => _showProjectDetails(context, project),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            height: 100,
            decoration: BoxDecoration(
              color: project.color.withValues(alpha: 0.15),
              borderRadius: BorderRadius.vertical(
                top: Radius.circular(AppRadius.lg),
              ),
            ),
            child: Icon(
              project.icon,
              size: 40,
              color: project.color,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(AppSpacing.sm),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  project.title,
                  style: AppTypography.body.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  project.description,
                  style: AppTypography.caption.copyWith(
                    color: AppColors.textSecondary,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: AppSpacing.xs),
                Wrap(
                  spacing: 4,
                  runSpacing: 4,
                  children: project.tags.take(3).map((tag) {
                    return Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.cardElevated,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        tag,
                        style: AppTypography.caption.copyWith(fontSize: 9),
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

void _showProjectDetails(BuildContext context, PortfolioProject project) {
  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (context) => Container(
      decoration: const BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 8),
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: AppColors.textTertiary.withValues(alpha: 0.3),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Column(
              children: [
                Row(
                  children: [
                    Icon(project.icon, color: project.color, size: 32),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: Text(project.title, style: AppTypography.h2),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(project.description, style: AppTypography.body),
                const SizedBox(height: AppSpacing.md),
                Row(
                  children: [
                    _ProjectStat(icon: PhosphorIconsRegular.eye, value: '${project.views}'),
                    const SizedBox(width: AppSpacing.md),
                    _ProjectStat(icon: PhosphorIconsRegular.heart, value: '${project.likes}'),
                    const SizedBox(width: AppSpacing.md),
                    _ProjectStat(icon: PhosphorIconsRegular.calendar, value: project.timeAgo),
                  ],
                ),
                if (project.githubUrl != null || project.liveUrl != null) ...[
                  const SizedBox(height: AppSpacing.md),
                  Row(
                    children: [
                      if (project.githubUrl != null)
                        Expanded(
                          child: YJButton(
                            text: 'Code',
                            icon: PhosphorIconsRegular.githubLogo,
                            variant: YJButtonVariant.secondary,
                            onPressed: () {},
                          ),
                        ),
                      if (project.githubUrl != null && project.liveUrl != null)
                        const SizedBox(width: AppSpacing.sm),
                      if (project.liveUrl != null)
                        Expanded(
                          child: YJButton(
                            text: 'Voir',
                            icon: PhosphorIconsRegular.globe,
                            onPressed: () {},
                          ),
                        ),
                    ],
                  ),
                ],
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
            child: YJButton(
              label: 'Fermer',
              variant: YJButtonVariant.outline,
              isExpanded: true,
              onPressed: () => Navigator.pop(context),
            ),
          ),
        ],
      ),
    ),
  );
}

class _ProjectStat extends StatelessWidget {
  const _ProjectStat({required this.icon, required this.value});

  final IconData icon;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 16, color: AppColors.textTertiary),
        const SizedBox(width: 4),
        Text(value, style: AppTypography.caption),
      ],
    );
  }
}