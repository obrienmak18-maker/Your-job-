import 'package:flutter/material.dart';
import 'package:your_job/core/theme/app_colors.dart';
import 'package:your_job/core/theme/app_spacing.dart';
import 'package:your_job/core/theme/app_typography.dart';

/// Reusable top bar for YOUR JOB screens.
class YJTopBar extends StatelessWidget implements PreferredSizeWidget {
  const YJTopBar({
    super.key,
    this.title,
    this.subtitle,
    this.leading,
    this.actions,
    this.transparent = true,
    this.centerTitle = true,
  });

  final String? title;
  final String? subtitle;
  final Widget? leading;
  final List<Widget>? actions;
  final bool transparent;
  final bool centerTitle;

  @override
  Size get preferredSize => Size.fromHeight(subtitle != null ? 72 : kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: transparent ? Colors.transparent : AppColors.surface,
      elevation: 0,
      centerTitle: centerTitle,
      leading: leading,
      title: subtitle != null
          ? Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (title != null)
                  Text(title!, style: AppTypography.h3),
                Text(subtitle!, style: AppTypography.caption),
              ],
            )
          : title != null
              ? Text(title!, style: AppTypography.h3)
              : null,
      actions: actions,
      actionsPadding: const EdgeInsets.only(right: AppSpacing.sm),
    );
  }
}
