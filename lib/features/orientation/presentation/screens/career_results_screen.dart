import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:your_job/core/constants/app_routes.dart';
import 'package:your_job/core/theme/app_colors.dart';
import 'package:your_job/core/theme/app_spacing.dart';
import 'package:your_job/core/theme/app_typography.dart';
import 'package:your_job/features/orientation/domain/models/career.dart';
import 'package:your_job/features/orientation/presentation/providers/orientation_provider.dart';
import 'package:your_job/shared/widgets/widgets.dart';
import 'package:your_job/shared/widgets/yj_career_card.dart';

/// Screen showing 3 AI-recommended careers after onboarding.
class CareerResultsScreen extends ConsumerStatefulWidget {
  const CareerResultsScreen({super.key});

  @override
  ConsumerState<CareerResultsScreen> createState() =>
      _CareerResultsScreenState();
}

class _CareerResultsScreenState extends ConsumerState<CareerResultsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(orientationProvider.notifier).analyzeProfile();
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(orientationProvider);

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppColors.backgroundGradient,
        ),
        child: SafeArea(
          child: switch (state.status) {
            OrientationStatus.analyzing || OrientationStatus.idle =>
              const _AnalyzingView(),
            OrientationStatus.error => _ErrorView(
                message: state.errorMessage ?? 'Une erreur est survenue.',
                onRetry: () =>
                    ref.read(orientationProvider.notifier).analyzeProfile(),
              ),
            OrientationStatus.ready => _ResultsView(
                recommendations: state.recommendations,
              ),
          },
        ),
      ),
    );
  }
}

class _AnalyzingView extends StatelessWidget {
  const _AnalyzingView();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const YJAvatar(name: 'AI', size: YJAvatarSize.large)
              .animate(onPlay: (c) => c.repeat())
              .shimmer(duration: 1500.ms, color: AppColors.primary.withValues(alpha: 0.3)),
          const SizedBox(height: AppSpacing.lg),
          Text(
            'Analyse de ton profil...',
            style: AppTypography.h2,
            textAlign: TextAlign.center,
          )
              .animate()
              .fadeIn(duration: 400.ms),
          const SizedBox(height: AppSpacing.sm),
          Text(
            'L\'IA Orientation analyse tes réponses pour trouver les 3 métiers les plus compatibles avec toi.',
            style: AppTypography.body.copyWith(color: AppColors.textSecondary),
            textAlign: TextAlign.center,
          )
              .animate(delay: 200.ms)
              .fadeIn(duration: 400.ms),
          const SizedBox(height: AppSpacing.xl),
          SizedBox(
            width: 48,
            height: 48,
            child: CircularProgressIndicator(
              strokeWidth: 3,
              color: AppColors.primary.withValues(alpha: 0.8),
            ),
          )
              .animate(delay: 400.ms)
              .fadeIn(duration: 400.ms),
        ],
      ),
    );
  }
}

class _ErrorView extends StatelessWidget {
  const _ErrorView({
    required this.message,
    required this.onRetry,
  });

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            PhosphorIconsRegular.warningCircle,
            size: 64,
            color: AppColors.danger.withValues(alpha: 0.8),
          ),
          const SizedBox(height: AppSpacing.md),
          Text(message, style: AppTypography.body, textAlign: TextAlign.center),
          const SizedBox(height: AppSpacing.lg),
          YJButton(label: 'Réessayer', onPressed: onRetry),
        ],
      ),
    );
  }
}

class _ResultsView extends StatelessWidget {
  const _ResultsView({required this.recommendations});

  final List<CareerRecommendation> recommendations;

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back_rounded),
                      onPressed: () => context.pop(),
                    ),
                    const Spacer(),
                    const YJAvatar(name: 'AI', size: YJAvatarSize.small),
                  ],
                ),
                Text('Tes 3 métiers', style: AppTypography.h1)
                    .animate()
                    .fadeIn(duration: 400.ms)
                    .slideY(begin: 0.1, end: 0),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  'Voici les métiers qui correspondent le mieux à ton profil. Choisis celui qui te parle le plus.',
                  style: AppTypography.body.copyWith(
                    color: AppColors.textSecondary,
                  ),
                )
                    .animate(delay: 100.ms)
                    .fadeIn(duration: 400.ms),
                const SizedBox(height: AppSpacing.lg),
              ],
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
          sliver: SliverList.separated(
            itemCount: recommendations.length,
            separatorBuilder: (_, __) => const SizedBox(height: AppSpacing.sm),
            itemBuilder: (context, index) {
              final recommendation = recommendations[index];
              return YJCareerCard(
                recommendation: recommendation,
                onTap: () => context.push(
                  AppRoutes.careerSelection,
                  extra: recommendation,
                ),
              )
                  .animate(delay: (150 * (index + 1)).ms)
                  .fadeIn(duration: 400.ms)
                  .slideY(begin: 0.15, end: 0);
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
