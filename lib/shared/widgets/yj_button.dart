import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:your_job/core/theme/app_animations.dart';
import 'package:your_job/core/theme/app_colors.dart';
import 'package:your_job/core/theme/app_radius.dart';
import 'package:your_job/core/theme/app_shadows.dart';
import 'package:your_job/core/theme/app_spacing.dart';
import 'package:your_job/core/theme/app_typography.dart';

enum YJButtonVariant { primary, secondary, outline, ghost, accent }

enum YJButtonSize { small, medium, large }

/// Primary reusable button component for YOUR JOB.
class YJButton extends StatefulWidget {
  const YJButton({
    required this.label,
    super.key,
    this.onPressed,
    this.variant = YJButtonVariant.primary,
    this.size = YJButtonSize.medium,
    this.icon,
    this.isLoading = false,
    this.isExpanded = true,
    this.enableHaptic = true,
  });

  final String label;
  final VoidCallback? onPressed;
  final YJButtonVariant variant;
  final YJButtonSize size;
  final IconData? icon;
  final bool isLoading;
  final bool isExpanded;
  final bool enableHaptic;

  @override
  State<YJButton> createState() => _YJButtonState();
}

class _YJButtonState extends State<YJButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: AppAnimations.fast,
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1, end: 0.96).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  EdgeInsets get _padding => switch (widget.size) {
        YJButtonSize.small =>
          const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        YJButtonSize.medium =>
          const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        YJButtonSize.large =>
          const EdgeInsets.symmetric(horizontal: 32, vertical: 20),
      };

  double get _fontSize => switch (widget.size) {
        YJButtonSize.small => 14,
        YJButtonSize.medium => 16,
        YJButtonSize.large => 18,
      };

  BoxDecoration _decoration(bool isDisabled) {
    if (isDisabled) {
      return BoxDecoration(
        color: AppColors.card,
        borderRadius: AppRadius.lgAll,
      );
    }

    return switch (widget.variant) {
      YJButtonVariant.primary => BoxDecoration(
          gradient: AppColors.primaryGradient,
          borderRadius: AppRadius.lgAll,
          boxShadow: AppShadows.glow,
        ),
      YJButtonVariant.secondary => BoxDecoration(
          color: AppColors.secondary.withValues(alpha: 0.2),
          borderRadius: AppRadius.lgAll,
          border: Border.all(color: AppColors.secondary.withValues(alpha: 0.4)),
        ),
      YJButtonVariant.outline => BoxDecoration(
          color: Colors.transparent,
          borderRadius: AppRadius.lgAll,
          border: Border.all(color: AppColors.border),
        ),
      YJButtonVariant.ghost => BoxDecoration(
          color: Colors.transparent,
          borderRadius: AppRadius.lgAll,
        ),
      YJButtonVariant.accent => BoxDecoration(
          gradient: AppColors.accentGradient,
          borderRadius: AppRadius.lgAll,
          boxShadow: [
            BoxShadow(
              color: AppColors.accent.withValues(alpha: 0.3),
              blurRadius: 16,
              offset: const Offset(0, 4),
            ),
          ],
        ),
    };
  }

  Color get _textColor {
    if (widget.onPressed == null && !widget.isLoading) {
      return AppColors.textDisabled;
    }
    return switch (widget.variant) {
      YJButtonVariant.primary ||
      YJButtonVariant.accent =>
        AppColors.textPrimary,
      YJButtonVariant.secondary => AppColors.secondary,
      YJButtonVariant.outline || YJButtonVariant.ghost => AppColors.textPrimary,
    };
  }

  @override
  Widget build(BuildContext context) {
    final isDisabled = widget.onPressed == null || widget.isLoading;

    return GestureDetector(
      onTapDown: isDisabled ? null : (_) => _controller.forward(),
      onTapUp: isDisabled
          ? null
          : (_) {
              _controller.reverse();
              if (widget.enableHaptic) {
                HapticFeedback.lightImpact();
              }
              widget.onPressed?.call();
            },
      onTapCancel: isDisabled ? null : () => _controller.reverse(),
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: AnimatedContainer(
          duration: AppAnimations.fast,
          width: widget.isExpanded ? double.infinity : null,
          padding: _padding,
          decoration: _decoration(isDisabled),
          child: widget.isLoading
              ? Center(
                  child: SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: _textColor,
                    ),
                  ),
                )
              : Row(
                  mainAxisSize:
                      widget.isExpanded ? MainAxisSize.max : MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (widget.icon != null) ...[
                      Icon(widget.icon, size: 20, color: _textColor),
                      const SizedBox(width: AppSpacing.xs),
                    ],
                    Text(
                      widget.label,
                      style: AppTypography.button.copyWith(
                        fontSize: _fontSize,
                        color: _textColor,
                      ),
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}
