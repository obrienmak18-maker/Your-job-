import 'package:flutter/material.dart';
import 'package:your_job/core/theme/app_colors.dart';
import 'package:your_job/core/theme/app_radius.dart';
import 'package:your_job/core/theme/app_shadows.dart';
import 'package:your_job/core/theme/app_spacing.dart';

/// Reusable card component for YOUR JOB.
class YJCard extends StatelessWidget {
  const YJCard({
    required this.child,
    super.key,
    this.padding,
    this.margin,
    this.onTap,
    this.color,
    this.borderRadius,
    this.elevated = false,
  });

  final Widget child;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final VoidCallback? onTap;
  final Color? color;
  final BorderRadius? borderRadius;
  final bool elevated;

  @override
  Widget build(BuildContext context) {
    final radius = borderRadius ?? AppRadius.lgAll;

    return Container(
      margin: margin,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: radius,
          child: Ink(
            decoration: BoxDecoration(
              color: color ?? (elevated ? AppColors.cardElevated : AppColors.card),
              borderRadius: radius,
              border: Border.all(color: AppColors.border),
              boxShadow: elevated ? AppShadows.elevated : AppShadows.subtle,
            ),
            child: Padding(
              padding: padding ?? const EdgeInsets.all(AppSpacing.md),
              child: child,
            ),
          ),
        ),
      ),
    );
  }
}
