import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:your_job/core/constants/app_routes.dart';
import 'package:your_job/core/theme/app_colors.dart';
import 'package:your_job/core/theme/app_spacing.dart';
import 'package:your_job/core/theme/app_typography.dart';
import 'package:your_job/shared/widgets/widgets.dart';

/// Welcome screen — entry point with CTA to start or sign in.
class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: AppColors.backgroundGradient,
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
            child: Column(
              children: [
                const Spacer(flex: 2),
                // Hero illustration area
                _HeroSection()
                    .animate()
                    .fadeIn(duration: 600.ms)
                    .slideY(begin: -0.1, end: 0, duration: 600.ms),
                const Spacer(),
                // Text content
                Text(
                  'Bienvenue sur\nYOUR JOB',
                  style: AppTypography.h1,
                  textAlign: TextAlign.center,
                )
                    .animate(delay: 200.ms)
                    .fadeIn(duration: 500.ms)
                    .slideY(begin: 0.2, end: 0, duration: 500.ms),
                const SizedBox(height: AppSpacing.md),
                Text(
                  'Découvre le métier qui te correspond et apprends-le gratuitement avec ton coach IA personnel.',
                  style: AppTypography.bodyLarge.copyWith(
                    color: AppColors.textSecondary,
                  ),
                  textAlign: TextAlign.center,
                )
                    .animate(delay: 350.ms)
                    .fadeIn(duration: 500.ms),
                const Spacer(flex: 2),
                // Actions
                YJButton(
                  label: 'Commencer',
                  icon: Icons.arrow_forward_rounded,
                  onPressed: () => context.go(AppRoutes.onboarding),
                )
                    .animate(delay: 500.ms)
                    .fadeIn(duration: 400.ms)
                    .slideY(begin: 0.3, end: 0, duration: 400.ms),
                const SizedBox(height: AppSpacing.sm),
                YJButton(
                  label: 'J\'ai déjà un compte',
                  variant: YJButtonVariant.ghost,
                  isExpanded: true,
                  onPressed: () => context.push(AppRoutes.signIn),
                )
                    .animate(delay: 600.ms)
                    .fadeIn(duration: 400.ms),
                const SizedBox(height: AppSpacing.xl),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _HeroSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 220,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Background glow
          Container(
            width: 200,
            height: 200,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  AppColors.primary.withValues(alpha: 0.3),
                  AppColors.primary.withValues(alpha: 0),
                ],
              ),
            ),
          ),
          // Floating cards
          Positioned(
            top: 20,
            left: 20,
            child: _FloatingCard(
              icon: Icons.psychology_outlined,
              label: 'IA Coach',
              color: AppColors.primary,
            )
                .animate(onPlay: (c) => c.repeat(reverse: true))
                .moveY(begin: 0, end: -8, duration: 2000.ms),
          ),
          Positioned(
            top: 40,
            right: 16,
            child: _FloatingCard(
              icon: Icons.emoji_events_outlined,
              label: 'Badges',
              color: AppColors.accent,
            )
                .animate(onPlay: (c) => c.repeat(reverse: true))
                .moveY(begin: 0, end: -6, duration: 2500.ms, delay: 300.ms),
          ),
          // Center logo
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              gradient: AppColors.primaryGradient,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withValues(alpha: 0.5),
                  blurRadius: 24,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: const Icon(
              Icons.work_outline_rounded,
              size: 40,
              color: AppColors.textPrimary,
            ),
          ),
          Positioned(
            bottom: 16,
            left: 40,
            child: _FloatingCard(
              icon: Icons.trending_up_rounded,
              label: 'Progression',
              color: AppColors.success,
            )
                .animate(onPlay: (c) => c.repeat(reverse: true))
                .moveY(begin: 0, end: -5, duration: 2200.ms, delay: 500.ms),
          ),
        ],
      ),
    );
  }
}

class _FloatingCard extends StatelessWidget {
  const _FloatingCard({
    required this.icon,
    required this.label,
    required this.color,
  });

  final IconData icon;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return YJGlassContainer(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.xs,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: color),
          const SizedBox(width: 6),
          Text(label, style: AppTypography.caption),
        ],
      ),
    );
  }
}
