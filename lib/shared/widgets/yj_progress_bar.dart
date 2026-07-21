import 'package:flutter/material.dart';
import 'package:your_job/core/theme/app_animations.dart';
import 'package:your_job/core/theme/app_colors.dart';
import 'package:your_job/core/theme/app_radius.dart';
import 'package:your_job/core/theme/app_typography.dart';

/// Animated XP / progress bar for gamification.
class YJProgressBar extends StatefulWidget {
  const YJProgressBar({
    required this.progress,
    super.key,
    this.height = 8,
    this.color,
    this.backgroundColor,
    this.showLabel = false,
    this.label,
    this.animated = true,
  });

  final double progress;
  final double height;
  final Color? color;
  final Color? backgroundColor;
  final bool showLabel;
  final String? label;
  final bool animated;

  @override
  State<YJProgressBar> createState() => _YJProgressBarState();
}

class _YJProgressBarState extends State<YJProgressBar>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: AppAnimations.slow,
      vsync: this,
    );
    _animation = Tween<double>(begin: 0, end: widget.progress.clamp(0, 1))
        .animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));
    if (widget.animated) _controller.forward();
  }

  @override
  void didUpdateWidget(YJProgressBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.progress != widget.progress) {
      _animation = Tween<double>(
        begin: _animation.value,
        end: widget.progress.clamp(0, 1),
      ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));
      _controller.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (widget.showLabel && widget.label != null) ...[
          Text(widget.label!, style: AppTypography.caption),
          const SizedBox(height: 4),
        ],
        ClipRRect(
          borderRadius: AppRadius.fullAll,
          child: Container(
            height: widget.height,
            color: widget.backgroundColor ?? AppColors.surface,
            child: widget.animated
                ? AnimatedBuilder(
                    animation: _animation,
                    builder: (_, __) => _buildFill(_animation.value),
                  )
                : _buildFill(widget.progress.clamp(0, 1)),
          ),
        ),
      ],
    );
  }

  Widget _buildFill(double value) {
    return FractionallySizedBox(
      alignment: Alignment.centerLeft,
      widthFactor: value,
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              widget.color ?? AppColors.xp,
              (widget.color ?? AppColors.xp).withValues(alpha: 0.7),
            ],
          ),
          borderRadius: AppRadius.fullAll,
        ),
      ),
    );
  }
}
