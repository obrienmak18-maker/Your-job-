import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:your_job/core/theme/app_colors.dart';
import 'package:your_job/core/theme/app_radius.dart';
import 'package:your_job/core/theme/app_spacing.dart';
import 'package:your_job/core/theme/app_typography.dart';
import 'package:your_job/shared/widgets/widgets.dart';

/// Settings screen — app preferences and account management.
class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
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
                  AppSpacing.sm,
                ),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back_rounded),
                      onPressed: () => context.pop(),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Text('Paramètres', style: AppTypography.h2),
                  ],
                ),
              ),

              // Settings list
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                  children: [
                    const SizedBox(height: AppSpacing.sm),
                    _SettingsSection(title: 'Compte'),
                    _SettingsItem(
                      icon: PhosphorIconsRegular.user,
                      label: 'Modifier le profil',
                      onTap: () {},
                    ),
                      _SettingsItem(
                        icon: PhosphorIconsRegular.bell,
                        label: 'Notifications',
                        trailing: Switch(
                          value: true,
                          onChanged: (v) {},
                          activeColor: AppColors.primary,
                        ),
                        onTap: () {},
                      ),
                    _SettingsItem(
                      icon: PhosphorIconsRegular.moon,
                      label: 'Mode sombre',
                      trailing: Switch(
                        value: true,
                        onChanged: (v) {},
                        activeColor: AppColors.primary,
                      ),
                    ),

                    const SizedBox(height: AppSpacing.md),
                    _SettingsSection(title: 'Confidentialité'),
                    _SettingsItem(
                      icon: PhosphorIconsRegular.lock,
                      label: 'Confidentialité',
                      onTap: () {},
                    ),
                    _SettingsItem(
                      icon: PhosphorIconsRegular.eye,
                      label: 'Visibilité du profil',
                      onTap: () {},
                    ),

                    const SizedBox(height: AppSpacing.md),
                    _SettingsSection(title: 'Apprentissage'),
                    _SettingsItem(
                      icon: PhosphorIconsRegular.target,
                      label: 'Objectifs quotidiens',
                      onTap: () {},
                    ),
                    _SettingsItem(
                      icon: PhosphorIconsRegular.bellSimple,
                      label: 'Rappels',
                      onTap: () {},
                    ),

                    const SizedBox(height: AppSpacing.md),
                    _SettingsSection(title: 'À propos'),
                    _SettingsItem(
                      icon: PhosphorIconsRegular.info,
                      label: 'À propos de YOUR JOB',
                      onTap: () {},
                    ),
                    _SettingsItem(
                      icon: PhosphorIconsRegular.star,
                      label: 'Noter l\'application',
                      onTap: () {},
                    ),
                    _SettingsItem(
                      icon: PhosphorIconsRegular.chatTeardropText,
                      label: 'Contacter le support',
                      onTap: () {},
                    ),

                    const SizedBox(height: AppSpacing.xxl),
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

class _SettingsSection extends StatelessWidget {
  const _SettingsSection({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        left: AppSpacing.md,
        right: AppSpacing.md,
        bottom: AppSpacing.xs,
      ),
      child: Text(
        title,
        style: AppTypography.caption.copyWith(
          color: AppColors.textTertiary,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _SettingsItem extends StatelessWidget {
  const _SettingsItem({
    required this.icon,
    required this.label,
    this.onTap,
    this.trailing,
  });

  final IconData icon;
  final String label;
  final VoidCallback? onTap;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: AppRadius.lgAll,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.md,
        ),
        decoration: const BoxDecoration(
          border: Border(bottom: BorderSide(color: AppColors.border, width: 0.5)),
        ),
        child: Row(
          children: [
            Icon(icon, color: AppColors.textSecondary, size: 22),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Text(label, style: AppTypography.body),
            ),
            if (trailing != null) ...[
              trailing!,
            ] else
              const Icon(
                Icons.chevron_right_rounded,
                color: AppColors.textTertiary,
                size: 20,
              ),
          ],
        ),
      ),
    );
  }
}