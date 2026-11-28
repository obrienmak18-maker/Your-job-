import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:your_job/core/constants/app_routes.dart';
import 'package:your_job/core/providers/connectivity_provider.dart';
import 'package:your_job/core/providers/user_session_provider.dart';
import 'package:your_job/core/theme/app_colors.dart';
import 'package:your_job/core/theme/app_spacing.dart';
import 'package:your_job/core/theme/app_typography.dart';
import 'package:your_job/features/gamification/presentation/providers/gamification_provider.dart';
import 'package:your_job/shared/widgets/widgets.dart';

/// Home screen — main dashboard with daily goals, streak, and continue CTA.
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(userSessionProvider);
    final game = ref.watch(gamificationProvider);
    final connectivity = ref.watch(connectivityProvider);
    final career = session.selectedCareer;
    final displayName = session.displayName ?? 'Explorateur';
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppColors.backgroundGradient,
        ),
        child: SafeArea(
          child: Column(
            children: [
              if (!connectivity.isOnline)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.md,
                    vertical: AppSpacing.xs,
                  ),
                  color: AppColors.streak.withValues(alpha: 0.2),
                  child: Row(
                    children: [
                      Icon(PhosphorIconsRegular.warningCircle, size: 16, color: AppColors.streak),
                      const SizedBox(width: AppSpacing.xs),
                      Text(
                        'Mode hors ligne',
                        style: AppTypography.caption.copyWith(color: AppColors.streak),
                      ),
                    ],
                  ),
                ),
              Expanded(
                child: CustomScrollView(
                  slivers: [
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.all(AppSpacing.md),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _HeaderSection(
                              displayName: displayName,
                              level: game.level,
                              xp: game.xp,
                            )
                                .animate()
                                .fadeIn(duration: 400.ms),
                            const SizedBox(height: AppSpacing.lg),
                            _ContinueCourseCard(
                              careerTitle: career?.title,
                              onTap: () => context.push(AppRoutes.path),
                            )
                                .animate(delay: 100.ms)
                                .fadeIn(duration: 400.ms)
                                .slideY(begin: 0.1, end: 0),
                            const SizedBox(height: AppSpacing.md),
                            _StatsRow(game: game)
                                .animate(delay: 200.ms)
                                .fadeIn(duration: 400.ms),
                            const SizedBox(height: AppSpacing.lg),
                            Text('Objectif du jour', style: AppTypography.h3)
                                .animate(delay: 300.ms)
                                .fadeIn(duration: 400.ms),
                            const SizedBox(height: AppSpacing.sm),
                            _DailyGoalCard(hasCareer: career != null)
                                .animate(delay: 350.ms)
                                .fadeIn(duration: 400.ms)
                                .slideY(begin: 0.1, end: 0),
                            const SizedBox(height: AppSpacing.lg),
                            Text('Mission quotidienne', style: AppTypography.h3)
                                .animate(delay: 400.ms)
                                .fadeIn(duration: 400.ms),
                            const SizedBox(height: AppSpacing.sm),
                            _DailyMissionCard(careerTitle: career?.title)
                                .animate(delay: 450.ms)
                                .fadeIn(duration: 400.ms)
                                .slideY(begin: 0.1, end: 0),
                            const SizedBox(height: AppSpacing.xxl),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push(AppRoutes.aiCoach),
        label: const Text('Coach IA'),
        backgroundColor: AppColors.primary,
        child: const Icon(PhosphorIconsRegular.robot, color: AppColors.textPrimary),
      ),
    );
  }
}

class _HeaderSection extends StatelessWidget {
  const _HeaderSection({
    this.displayName,
    this.level,
    this.xp,
  });

  final String? displayName;
  final int? level;
  final int? xp;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        YJAvatar(
          name: displayName ?? 'User',
          size: YJAvatarSize.medium,
          showBorder: true,
        ),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Bonjour ! 👋', style: AppTypography.bodySmall),
              Text(displayName ?? 'Explorateur', style: AppTypography.h3),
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
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(PhosphorIconsRegular.lightning, size: 16, color: AppColors.primary),
              const SizedBox(width: 4),
              Text(
                'Nv.${level ?? 1}',
                style: AppTypography.caption.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ContinueCourseCard extends StatelessWidget {
  const _ContinueCourseCard({this.careerTitle, required this.onTap});

  final String? careerTitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final hasCareer = careerTitle != null;

    return YJCard(
      elevated: true,
      onTap: onTap,
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(AppSpacing.xs),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(AppSpacing.xs),
                ),
                child: const Icon(
                  PhosphorIconsRegular.play,
                  color: AppColors.primary,
                  size: 20,
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Continuer le cours', style: AppTypography.label),
                    Text(
                      hasCareer ? careerTitle! : 'Découvre ton parcours',
                      style: AppTypography.h3,
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.arrow_forward_ios_rounded,
                size: 16,
                color: AppColors.textTertiary,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          YJProgressBar(
            progress: hasCareer ? 0.05 : 0,
            showLabel: true,
            label: hasCareer ? '5% complété' : '0% complété',
          ),
        ],
      ),
    );
  }
}

class _StatsRow extends StatelessWidget {
  const _StatsRow({required this.game});

  final dynamic game;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: YJCard(
            padding: const EdgeInsets.all(AppSpacing.sm),
            child: Column(
              children: [
                Icon(PhosphorIconsRegular.fire, color: AppColors.streak, size: 24),
                const SizedBox(height: AppSpacing.xxs),
                Text('${game.streak}', style: AppTypography.h3.copyWith(fontSize: 16)),
                Text('Série', style: AppTypography.caption),
              ],
            ),
          ),
        ),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: _StatCard(
            icon: PhosphorIconsRegular.lightning,
            iconColor: AppColors.xp,
            value: '${game.xp} XP',
            label: 'Niveau ${game.level}',
          ),
        ),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: _StatCard(
            icon: PhosphorIconsRegular.trophy,
            iconColor: AppColors.accent,
            value: '—',
            label: 'Classement',
          ),
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.icon,
    required this.iconColor,
    required this.value,
    required this.label,
  });

  final IconData icon;
  final Color iconColor;
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return YJCard(
      padding: const EdgeInsets.all(AppSpacing.sm),
      child: Column(
        children: [
          Icon(icon, color: iconColor, size: 24),
          const SizedBox(height: AppSpacing.xxs),
          Text(value, style: AppTypography.h3.copyWith(fontSize: 16)),
          Text(label, style: AppTypography.caption),
        ],
      ),
    );
  }
}

class _DailyGoalCard extends StatelessWidget {
  const _DailyGoalCard({required this.hasCareer});

  final bool hasCareer;

  @override
  Widget build(BuildContext context) {
    return YJCard(
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: AppColors.success.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              hasCareer ? PhosphorIconsRegular.bookOpen : PhosphorIconsRegular.target,
              color: AppColors.success,
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  hasCareer ? 'Objectif du jour' : 'Complète ton profil',
                  style: AppTypography.body,
                ),
                Text(
                  hasCareer
                      ? 'Termine ta première leçon'
                      : 'Choisis ton métier pour débloquer ton parcours',
                  style: AppTypography.bodySmall,
                ),
              ],
            ),
          ),
          const Icon(
            Icons.chevron_right_rounded,
            color: AppColors.textTertiary,
          ),
        ],
      ),
    );
  }
}

class _DailyMissionCard extends StatelessWidget {
  const _DailyMissionCard({this.careerTitle});

  final String? careerTitle;

  @override
  Widget build(BuildContext context) {
    final isReady = careerTitle != null;

    return YJCard(
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: AppColors.accent.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              PhosphorIconsRegular.rocket,
              color: AppColors.accent,
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isReady ? 'Introduction — $careerTitle' : 'Première leçon',
                  style: AppTypography.body,
                ),
                Text(
                  '+25 XP • 5 min',
                  style: AppTypography.bodySmall.copyWith(
                    color: AppColors.xp,
                  ),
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
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              isReady ? 'Commencer' : 'Bientôt',
              style: AppTypography.caption.copyWith(
                color: AppColors.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}