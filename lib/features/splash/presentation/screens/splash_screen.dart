import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:your_job/core/constants/app_routes.dart';
import 'package:your_job/core/providers/auth_provider.dart';
import 'package:your_job/core/services/firebase_service.dart';
import 'package:your_job/core/theme/app_colors.dart';
import 'package:your_job/core/theme/app_typography.dart';

/// Splash screen — first impression with brand identity.
/// Initializes Firebase and redirects based on auth state.
class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _initialize();
  }

  Future<void> _initialize() async {
    // Initialize Firebase
    await FirebaseService.initialize();

    // Wait for minimum splash duration
    await Future<void>.delayed(const Duration(milliseconds: 2000));

    if (!mounted) return;

    // Check auth state and redirect accordingly.
    // If Firebase is not configured yet, this will throw, so we catch it and go to welcome.
    try {
      final authState = ref.read(authProvider);
      if (authState.isAuthenticated) {
        context.go(AppRoutes.home);
      } else {
        context.go(AppRoutes.welcome);
      }
    } catch (e) {
      debugPrint('Firebase not initialized or auth error: $e');
      context.go(AppRoutes.welcome);
    }
  }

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
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(flex: 2),
              // Logo mark
              Container(
                width: 96,
                height: 96,
                decoration: BoxDecoration(
                  gradient: AppColors.primaryGradient,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primary.withValues(alpha: 0.4),
                      blurRadius: 32,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.work_outline_rounded,
                  size: 48,
                  color: AppColors.textPrimary,
                ),
              )
                  .animate()
                  .scale(
                    begin: const Offset(0.5, 0.5),
                    end: const Offset(1, 1),
                    duration: 600.ms,
                    curve: Curves.easeOutBack,
                  )
                  .fadeIn(duration: 400.ms),
              const SizedBox(height: 32),
              Text(
                'YOUR JOB',
                style: AppTypography.display.copyWith(
                  letterSpacing: 2,
                ),
              )
                  .animate(delay: 300.ms)
                  .fadeIn(duration: 500.ms)
                  .slideY(begin: 0.3, end: 0, duration: 500.ms),
              const SizedBox(height: 12),
              Text(
                'Discover your future. Learn your future.',
                style: AppTypography.body.copyWith(
                  color: AppColors.textSecondary,
                ),
                textAlign: TextAlign.center,
              )
                  .animate(delay: 500.ms)
                  .fadeIn(duration: 500.ms),
              const Spacer(flex: 3),
              SizedBox(
                width: 32,
                height: 32,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: AppColors.primary.withValues(alpha: 0.6),
                ),
              )
                  .animate(delay: 800.ms)
                  .fadeIn(duration: 400.ms),
              const SizedBox(height: 48),
            ],
          ),
        ),
      ),
    );
  }
}