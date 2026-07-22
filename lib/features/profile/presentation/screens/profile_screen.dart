import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:your_job/core/constants/app_routes.dart';
import 'package:your_job/core/providers/auth_provider.dart';
import 'package:your_job/core/providers/user_session_provider.dart';
import 'package:your_job/core/theme/app_colors.dart';
import 'package:your_job/core/theme/app_radius.dart';
import 'package:your_job/core/theme/app_spacing.dart';
import 'package:your_job/core/theme/app_typography.dart';
import 'package:your_job/features/gamification/presentation/providers/gamification_provider.dart';
import 'package:your_job/shared/widgets/widgets.dart';

/// Profile screen — user stats, badges, settings.
class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(userSessionProvider);
    final authState = ref.watch(authProvider);
    final game = ref.watch(gamificationProvider);
    final displayName = session.displayName ?? authState.user?.displayName ?? 'Explorateur';
    final email = authState.user?.email ?? 'Non connecté';
    final hasCareer = session.hasSelectedCareer;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppColors.backgroundGradient,
        ),
        child: SafeArea(
          child: CustomScrollView(
            slivers: [
              // Profile header
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  child: Column(
                    children: [
                      // Avatar + name
                      Row(
                        children: [
                          Container(
                            width: 64,
                            height: 64,
                            decoration: BoxDecoration(
                              gradient: AppColors.primaryGradient,
                              shape: BoxShape.circle,
                            ),
                            child: Center(
                              child: Text(
                                displayName[0].toUpperCase(),
                                style: AppTypography.h1.copyWith(
                                  color: AppColors.textPrimary,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: AppSpacing.md),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(displayName, style: AppTypography.h2),
                                const SizedBox(height: 2),
                                Text(
                                  session.selectedCareer?.title ?? 'Pas de métier choisi',
                                  style: AppTypography.body.copyWith(
                                    color: AppColors.primary,
                                  ),
                                ),
                                Text(
                                  email,
                                  style: AppTypography.caption.copyWith(
                                    color: AppColors.textTertiary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            icon: const Icon(PhosphorIconsRegular.gear,
                                color: AppColors.textSecondary),
                            onPressed: () => context.push(AppRoutes.settings),
                          ),
                        ],
                      ).animate().fadeIn(duration: 400.ms),
                      const SizedBox(height: AppSpacing.lg),

                      // XP & Level card
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(AppSpacing.md),
                        decoration: BoxDecoration(
                          color: AppColors.card,
                          borderRadius: AppRadius.lgAll,
                          border: Border.all(color: AppColors.border),
                        ),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Text('Niveau ${game.level}', style: AppTypography.h3),
                                const Spacer(),
                                Text(
                                  '${game.xp} XP',
                                  style: AppTypography.body.copyWith(
                                    color: AppColors.xp,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: AppSpacing.sm),
                            YJProgressBar(
                              progress: game.levelProgress,
                              showLabel: true,
                              label: '${game.xpProgress}/${game.xpForNextLevel} XP',
                              color: AppColors.primary,
                            ),
                          ],
                        ),
                      ).animate(delay: 100.ms).fadeIn(duration: 400.ms),
                      const SizedBox(height: AppSpacing.md),

                      // Stats grid
                      Row(
                        children: [
                          Expanded(
                            child: _StatBox(
                              icon: PhosphorIconsRegular.fire,
                              color: AppColors.streak,
                              value: '${game.streak}',
                              label: 'Série',
                            ),
                          ),
                          const SizedBox(width: AppSpacing.sm),
                          Expanded(
                            child: _StatBox(
                              icon: PhosphorIconsRegular.trophy,
                              color: AppColors.accent,
                              value: '${game.earnedBadgeCount}',
                              label: 'Badges',
                            ),
                          ),
                          const SizedBox(width: AppSpacing.sm),
                          Expanded(
                            child: _StatBox(
                              icon: PhosphorIconsRegular.checkCircle,
                              color: AppColors.success,
                              value: '${game.completedDailyMissions}',
                              label: 'Missions',
                            ),
                          ),
                        ],
                      ).animate(delay: 200.ms).fadeIn(duration: 400.ms),
                      const SizedBox(height: AppSpacing.lg),

                      // Badges section
                      Row(
                        children: [
                          Text('Badges', style: AppTypography.h3),
                          const Spacer(),
                          TextButton(
                            onPressed: () {},
                            child: const Text('Voir tout'),
                          ),
                        ],
                      ).animate(delay: 300.ms).fadeIn(duration: 400.ms),
                      const SizedBox(height: AppSpacing.sm),
                    ],
                  ),
                ),
              ),

              // Badges grid
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                sliver: SliverGrid.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 4,
                    mainAxisSpacing: AppSpacing.sm,
                    crossAxisSpacing: AppSpacing.sm,
                    childAspectRatio: 0.85,
                  ),
                  itemCount: game.badges.take(8).length,
                  itemBuilder: (context, index) {
                    final badge = game.badges[index];
                    return _BadgeItem(badge: badge)
                        .animate(delay: (100 * index).ms)
                        .fadeIn(duration: 300.ms);
                  },
                ),
              ),

              // Menu items
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.md,
                    AppSpacing.lg,
                    AppSpacing.md,
                    AppSpacing.xxl,
                  ),
                  child: Column(
                    children: [
                      _MenuItem(
                        icon: PhosphorIconsRegular.userCircle,
                        label: 'Modifier le profil',
                        onTap: () {},
                      ).animate(delay: 200.ms).fadeIn(duration: 300.ms),
                      _MenuItem(
                        icon: PhosphorIconsRegular.certificate,
                        label: 'Mes certificats',
                        onTap: () => context.push('/certificates'),
                      ).animate(delay: 250.ms).fadeIn(duration: 300.ms),
                      _MenuItem(
                        icon: PhosphorIconsRegular.folder,
                        label: 'Mon portfolio',
                        onTap: () => context.push('/portfolio'),
                      ).animate(delay: 300.ms).fadeIn(duration: 300.ms),
                      _MenuItem(
                        icon: PhosphorIconsRegular.clock,
                        label: 'Historique',
                        onTap: () {},
                      ).animate(delay: 350.ms).fadeIn(duration: 300.ms),
                      _MenuItem(
                        icon: PhosphorIconsRegular.bell,
                        label: 'Notifications',
                        onTap: () {},
                      ).animate(delay: 400.ms).fadeIn(duration: 300.ms),
                      const SizedBox(height: AppSpacing.lg),
                      YJButton(
                        label: 'Se déconnecter',
                        variant: YJButtonVariant.outline,
                        icon: PhosphorIconsRegular.signOut,
                        onPressed: () async {
                          await ref.read(authProvider.notifier).signOut();
                          if (context.mounted) {
                            context.go(AppRoutes.welcome);
                          }
                        },
                      ).animate(delay: 500.ms).fadeIn(duration: 400.ms),
                    ],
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

class _StatBox extends StatelessWidget {
  const _StatBox({
    required this.icon,
    required this.color,
    required this.value,
    required this.label,
  });

  final IconData icon;
  final Color color;
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.sm),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: AppRadius.lgAll,
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(height: AppSpacing.xxs),
          Text(value, style: AppTypography.h3.copyWith(fontSize: 18)),
          Text(label, style: AppTypography.caption),
        ],
      ),
    );
  }
}

class _BadgeItem extends StatelessWidget {
  const _BadgeItem({required this.badge});

  final dynamic badge;

  @override
  Widget build(BuildContext context) {
    final isEarned = badge.isEarned as bool;
    return Opacity(
      opacity: isEarned ? 1.0 : 0.35,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: isEarned
                  ? (badge.color as Color).withValues(alpha: 0.15)
                  : AppColors.cardElevated,
              borderRadius: AppRadius.mdAll,
            ),
            child: Icon(
              badge.icon as IconData,
              color: isEarned ? badge.color as Color : AppColors.textDisabled,
              size: 26,
            ),
          ),
          const SizedBox(height: AppSpacing.xxs),
          Text(
            badge.name as String,
            style: AppTypography.caption.copyWith(
              fontSize: 9,
            ),
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

class _MenuItem extends StatelessWidget {
  const _MenuItem({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.xs),
      child: InkWell(
        onTap: onTap,
        borderRadius: AppRadius.lgAll,
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: AppSpacing.md,
          ),
          decoration: BoxDecoration(
            color: AppColors.card,
            borderRadius: AppRadius.lgAll,
            border: Border.all(color: AppColors.border),
          ),
          child: Row(
            children: [
              Icon(icon, color: AppColors.textSecondary, size: 22),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Text(label, style: AppTypography.body),
              ),
              const Icon(
                Icons.chevron_right_rounded,
                color: AppColors.textTertiary,
                size: 20,
              ),
            ],
          ),
        ),
      ),
    );
  }
}