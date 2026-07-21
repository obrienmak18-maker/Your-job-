import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:your_job/core/constants/app_routes.dart';
import 'package:your_job/core/theme/app_colors.dart';
import 'package:your_job/core/theme/app_radius.dart';
import 'package:your_job/core/theme/app_spacing.dart';
import 'package:your_job/core/theme/app_typography.dart';
import 'package:your_job/features/onboarding/domain/models/onboarding_question.dart';
import 'package:your_job/features/onboarding/presentation/providers/onboarding_provider.dart';
import 'package:your_job/shared/widgets/widgets.dart';

/// Onboarding screen — conversational AI flow to build user profile.
class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(onboardingProvider);
    ref.listen(onboardingProvider, (_, __) => _scrollToBottom());

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppColors.backgroundGradient,
        ),
        child: SafeArea(
          child: Column(
            children: [
              _OnboardingHeader(progress: state.progress),
              Expanded(
                child: _MessageList(
                  controller: _scrollController,
                  messages: state.messages,
                  isAiTyping: state.isAiTyping,
                ),
              ),
              if (!state.isComplete && state.currentQuestion != null)
                _OptionsPanel(
                  question: state.currentQuestion!,
                  selectedOptions: state.selectedOptions,
                  isAiTyping: state.isAiTyping,
                  onSelect: (option) =>
                      ref.read(onboardingProvider.notifier).selectOption(option),
                  onConfirmMulti: () =>
                      ref.read(onboardingProvider.notifier).confirmMultiSelect(),
                ),
              if (state.isComplete)
                Padding(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  child: YJButton(
                    label: 'Découvrir mes métiers',
                    icon: Icons.arrow_forward_rounded,
                    onPressed: () => context.go(AppRoutes.careerResults),
                  )
                      .animate()
                      .fadeIn(duration: 400.ms)
                      .slideY(begin: 0.3, end: 0),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _OnboardingHeader extends StatelessWidget {
  const _OnboardingHeader({required this.progress});

  final double progress;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        children: [
          Row(
            children: [
              IconButton(
                icon: const Icon(Icons.arrow_back_rounded),
                onPressed: () => context.pop(),
              ),
              const Spacer(),
              const YJAvatar(name: 'AI', size: YJAvatarSize.small),
              const SizedBox(width: AppSpacing.xs),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Coach YOUR JOB', style: AppTypography.label),
                  Text(
                    'En ligne',
                    style: AppTypography.caption.copyWith(
                      color: AppColors.success,
                    ),
                  ),
                ],
              ),
              const Spacer(),
              const SizedBox(width: 48),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          YJProgressBar(
            progress: progress,
            height: 4,
            color: AppColors.primary,
            animated: true,
          ),
        ],
      ),
    );
  }
}

class _MessageList extends StatelessWidget {
  const _MessageList({
    required this.controller,
    required this.messages,
    required this.isAiTyping,
  });

  final ScrollController controller;
  final List<OnboardingMessage> messages;
  final bool isAiTyping;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      controller: controller,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm,
      ),
      itemCount: messages.length + (isAiTyping ? 1 : 0),
      itemBuilder: (context, index) {
        if (index == messages.length && isAiTyping) {
          return const YJTypingBubble()
              .animate()
              .fadeIn(duration: 200.ms);
        }

        final message = messages[index];
        return message.isFromAi
            ? YJAIMessage(message: message.content)
                .animate()
                .fadeIn(duration: 300.ms)
                .slideX(begin: -0.1, end: 0, duration: 300.ms)
            : YJUserMessage(message: message.content)
                .animate()
                .fadeIn(duration: 300.ms)
                .slideX(begin: 0.1, end: 0, duration: 300.ms);
      },
    );
  }
}

class _OptionsPanel extends StatelessWidget {
  const _OptionsPanel({
    required this.question,
    required this.selectedOptions,
    required this.isAiTyping,
    required this.onSelect,
    required this.onConfirmMulti,
  });

  final OnboardingQuestion question;
  final List<String> selectedOptions;
  final bool isAiTyping;
  final ValueChanged<String> onSelect;
  final VoidCallback onConfirmMulti;

  bool get isMultiSelect => question.id == 'interests';

  @override
  Widget build(BuildContext context) {
    if (isAiTyping) return const SizedBox.shrink();

    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border(top: BorderSide(color: AppColors.border)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Wrap(
            spacing: AppSpacing.xs,
            runSpacing: AppSpacing.xs,
            children: question.options.map((option) {
              final isSelected = selectedOptions.contains(option);
              return _OptionChip(
                label: option,
                isSelected: isSelected,
                onTap: () => onSelect(option),
              );
            }).toList(),
          ),
          if (isMultiSelect && selectedOptions.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.sm),
            YJButton(
              label: 'Continuer (${selectedOptions.length} sélectionné${selectedOptions.length > 1 ? 's' : ''})',
              size: YJButtonSize.small,
              onPressed: onConfirmMulti,
            ),
          ],
        ],
      ),
    )
        .animate()
        .fadeIn(duration: 300.ms)
        .slideY(begin: 0.2, end: 0, duration: 300.ms);
  }
}

class _OptionChip extends StatelessWidget {
  const _OptionChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.sm,
        ),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.primary.withValues(alpha: 0.2)
              : AppColors.card,
          borderRadius: AppRadius.fullAll,
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.border,
            width: isSelected ? 1.5 : 1,
          ),
        ),
        child: Text(
          label,
          style: AppTypography.body.copyWith(
            color: isSelected ? AppColors.primary : AppColors.textPrimary,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
          ),
        ),
      ),
    );
  }
}
