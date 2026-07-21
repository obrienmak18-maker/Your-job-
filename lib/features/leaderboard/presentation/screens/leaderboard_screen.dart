import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:your_job/core/theme/app_colors.dart';
import 'package:your_job/core/theme/app_radius.dart';
import 'package:your_job/core/theme/app_spacing.dart';
import 'package:your_job/core/theme/app_typography.dart';
import 'package:your_job/shared/widgets/widgets.dart';

/// Leaderboard screen — ranking by career path.
class LeaderboardScreen extends ConsumerStatefulWidget {
  const LeaderboardScreen({super.key});

  @override
  ConsumerState<LeaderboardScreen> createState() => _LeaderboardScreenState();
}

class _LeaderboardScreenState extends ConsumerState<LeaderboardScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppColors.backgroundGradient,
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.md,
                  AppSpacing.md,
                  AppSpacing.md,
                  0,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Classement', style: AppTypography.h1)
                        .animate()
                        .fadeIn(duration: 400.ms),
                    const SizedBox(height: AppSpacing.xxs),
                    Text(
                      'Les meilleurs apprenants de ta communauté',
                      style: AppTypography.body.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ).animate(delay: 100.ms).fadeIn(duration: 400.ms),
                    const SizedBox(height: AppSpacing.md),
                    // Tab bar
                    Container(
                      decoration: BoxDecoration(
                        color: AppColors.card,
                        borderRadius: AppRadius.lgAll,
                      ),
                      child: TabBar(
                        controller: _tabController,
                        indicator: BoxDecoration(
                          color: AppColors.primary.withValues(alpha: 0.2),
                          borderRadius: AppRadius.lgAll,
                        ),
                        indicatorSize: TabBarIndicatorSize.tab,
                        labelColor: AppColors.primary,
                        unselectedLabelColor: AppColors.textTertiary,
                        labelStyle: AppTypography.label.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                        unselectedLabelStyle: AppTypography.label,
                        dividerColor: Colors.transparent,
                        tabs: const [
                          Tab(text: 'Cette semaine'),
                          Tab(text: 'Ce mois'),
                          Tab(text: 'Tout temps'),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              // Top 3 podium
              _PodiumWidget()
                  .animate()
                  .fadeIn(duration: 400.ms)
                  .slideY(begin: 0.1, end: 0),
              const SizedBox(height: AppSpacing.md),
              // Leaderboard list
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  children: [
                    _LeaderboardList(),
                    _LeaderboardList(),
                    _LeaderboardList(),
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

class _PodiumWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          // 2nd place
          Expanded(
            child: _PodiumItem(
              rank: 2,
              name: 'Sophie',
              xp: '2 450 XP',
              avatarColor: AppColors.textSecondary,
              height: 80,
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          // 1st place
          Expanded(
            child: _PodiumItem(
              rank: 1,
              name: 'Thomas',
              xp: '3 200 XP',
              avatarColor: AppColors.accent,
              height: 100,
              isFirst: true,
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          // 3rd place
          Expanded(
            child: _PodiumItem(
              rank: 3,
              name: 'Emma',
              xp: '1 890 XP',
              avatarColor: const Color(0xFFCD7F32),
              height: 60,
            ),
          ),
        ],
      ),
    );
  }
}

class _PodiumItem extends StatelessWidget {
  const _PodiumItem({
    required this.rank,
    required this.name,
    required this.xp,
    required this.avatarColor,
    required this.height,
    this.isFirst = false,
  });

  final int rank;
  final String name;
  final String xp;
  final Color avatarColor;
  final double height;
  final bool isFirst;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Crown for first place
        if (isFirst)
          const Icon(
            Icons.emoji_events_rounded,
            color: AppColors.accent,
            size: 28,
          ),
        const SizedBox(height: AppSpacing.xxs),
        // Avatar
        Container(
          width: isFirst ? 56 : 44,
          height: isFirst ? 56 : 44,
          decoration: BoxDecoration(
            color: avatarColor.withValues(alpha: 0.2),
            shape: BoxShape.circle,
            border: isFirst
                ? Border.all(color: AppColors.accent, width: 2)
                : null,
          ),
          child: Center(
            child: Text(
              name[0].toUpperCase(),
              style: AppTypography.h3.copyWith(
                color: avatarColor,
                fontSize: isFirst ? 24 : 18,
              ),
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.xxs),
        Text(name, style: AppTypography.bodySmall.copyWith(
          fontWeight: isFirst ? FontWeight.w600 : FontWeight.w400,
        )),
        Text(xp, style: AppTypography.caption.copyWith(
          color: AppColors.xp,
        )),
        const SizedBox(height: AppSpacing.xxs),
        // Podium bar
        Container(
          width: double.infinity,
          height: height,
          decoration: BoxDecoration(
            color: isFirst
                ? AppColors.accent.withValues(alpha: 0.15)
                : AppColors.card,
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(AppRadius.md),
            ),
            border: isFirst
                ? Border.all(color: AppColors.accent.withValues(alpha: 0.3))
                : null,
          ),
          child: Center(
            child: Text(
              '#$rank',
              style: AppTypography.h2.copyWith(
                color: isFirst ? AppColors.accent : AppColors.textTertiary,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _LeaderboardList extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // Sample leaderboard data
    final entries = [
      _LeaderboardEntry(rank: 4, name: 'Lucas', xp: '1 450 XP', isCurrentUser: true),
      _LeaderboardEntry(rank: 5, name: 'Camille', xp: '1 320 XP'),
      _LeaderboardEntry(rank: 6, name: 'Hugo', xp: '1 180 XP'),
      _LeaderboardEntry(rank: 7, name: 'Léa', xp: '980 XP'),
      _LeaderboardEntry(rank: 8, name: 'Nathan', xp: '850 XP'),
      _LeaderboardEntry(rank: 9, name: 'Chloé', xp: '720 XP'),
      _LeaderboardEntry(rank: 10, name: 'Mathis', xp: '650 XP'),
    ];

    return ListView.separated(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
      itemCount: entries.length,
      separatorBuilder: (_, __) => const SizedBox(height: AppSpacing.xs),
      itemBuilder: (context, index) {
        final entry = entries[index];
        return _LeaderboardRow(entry: entry);
      },
    );
  }
}

class _LeaderboardEntry {
  final int rank;
  final String name;
  final String xp;
  final bool isCurrentUser;

  const _LeaderboardEntry({
    required this.rank,
    required this.name,
    required this.xp,
    this.isCurrentUser = false,
  });
}

class _LeaderboardRow extends StatelessWidget {
  const _LeaderboardRow({required this.entry});

  final _LeaderboardEntry entry;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: entry.isCurrentUser
            ? AppColors.primary.withValues(alpha: 0.08)
            : AppColors.card,
        borderRadius: AppRadius.lgAll,
        border: entry.isCurrentUser
            ? Border.all(color: AppColors.primary.withValues(alpha: 0.3))
            : null,
      ),
      child: Row(
        children: [
          SizedBox(
            width: 32,
            child: Text(
              '#${entry.rank}',
              style: AppTypography.body.copyWith(
                fontWeight: FontWeight.w600,
                color: entry.rank <= 3
                    ? AppColors.accent
                    : AppColors.textSecondary,
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: entry.isCurrentUser
                  ? AppColors.primary.withValues(alpha: 0.2)
                  : AppColors.cardElevated,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                entry.name[0].toUpperCase(),
                style: AppTypography.body.copyWith(
                  fontWeight: FontWeight.w600,
                  color: entry.isCurrentUser
                      ? AppColors.primary
                      : AppColors.textSecondary,
                ),
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Text(
              entry.name,
              style: AppTypography.body.copyWith(
                fontWeight:
                    entry.isCurrentUser ? FontWeight.w600 : FontWeight.w400,
                color: entry.isCurrentUser
                    ? AppColors.primary
                    : AppColors.textPrimary,
              ),
            ),
          ),
          Text(
            entry.xp,
            style: AppTypography.caption.copyWith(
              color: AppColors.xp,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}