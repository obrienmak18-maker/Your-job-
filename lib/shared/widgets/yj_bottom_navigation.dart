import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:your_job/core/theme/app_colors.dart';
import 'package:your_job/core/theme/app_spacing.dart';
import 'package:your_job/core/theme/app_typography.dart';

/// Main bottom navigation bar for YOUR JOB.
class YJBottomNavigation extends StatelessWidget {
  const YJBottomNavigation({
    required this.currentIndex,
    required this.onTap,
    super.key,
    this.labels = const ['Accueil', 'Parcours', 'Communauté', 'Classement', 'Profil'],
  });

  final int currentIndex;
  final ValueChanged<int> onTap;
  final List<String> labels;

  static const _icons = [
    PhosphorIconsRegular.house,
    PhosphorIconsRegular.mapTrifold,
    PhosphorIconsRegular.usersThree,
    PhosphorIconsRegular.trophy,
    PhosphorIconsRegular.user,
  ];

  static const _iconsFilled = [
    PhosphorIconsFill.house,
    PhosphorIconsFill.mapTrifold,
    PhosphorIconsFill.usersThree,
    PhosphorIconsFill.trophy,
    PhosphorIconsFill.user,
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border(top: BorderSide(color: AppColors.border)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(labels.length, (index) {
              final isSelected = index == currentIndex;
              return _NavItem(
                icon: isSelected ? _iconsFilled[index] : _icons[index],
                label: labels[index],
                isSelected: isSelected,
                onTap: () => onTap(index),
              );
            }),
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 24,
              color: isSelected ? AppColors.primary : AppColors.textTertiary,
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: AppTypography.caption.copyWith(
                color: isSelected ? AppColors.primary : AppColors.textTertiary,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
