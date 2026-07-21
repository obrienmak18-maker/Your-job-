import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:your_job/core/theme/app_colors.dart';
import 'package:your_job/core/theme/app_radius.dart';
import 'package:your_job/core/theme/app_spacing.dart';
import 'package:your_job/core/theme/app_typography.dart';
import 'package:your_job/shared/widgets/widgets.dart';

/// Public verification screen for a Career Pack.
class VerificationScreen extends StatelessWidget {
  const VerificationScreen({
    super.key,
    required this.packId,
  });

  final String packId;

  @override
  Widget build(BuildContext context) {
    // Note: In a real app, this would fetch data based on packId.
    // For now, we mock the success state.
    final bool isVerified = true;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(PhosphorIconsRegular.arrowLeft, color: AppColors.textPrimary),
          onPressed: () => context.pop(),
        ),
        title: Text('Vérification', style: AppTypography.h3),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (isVerified)
              Container(
                padding: const EdgeInsets.all(AppSpacing.lg),
                decoration: BoxDecoration(
                  color: AppColors.success.withValues(alpha: 0.1),
                  borderRadius: AppRadius.lgAll,
                  border: Border.all(color: AppColors.success.withValues(alpha: 0.3)),
                ),
                child: Column(
                  children: [
                    Icon(PhosphorIconsFill.checkCircle, size: 64, color: AppColors.success),
                    const SizedBox(height: AppSpacing.md),
                    Text(
                      'Career Pack Valide',
                      style: AppTypography.h2.copyWith(color: AppColors.success),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      'Ce certificat a bien été délivré par YOUR JOB.',
                      style: AppTypography.body,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              )
            else
              Container(
                padding: const EdgeInsets.all(AppSpacing.lg),
                decoration: BoxDecoration(
                  color: AppColors.error.withValues(alpha: 0.1),
                  borderRadius: AppRadius.lgAll,
                  border: Border.all(color: AppColors.error.withValues(alpha: 0.3)),
                ),
                child: Column(
                  children: [
                    Icon(PhosphorIconsFill.warningCircle, size: 64, color: AppColors.error),
                    const SizedBox(height: AppSpacing.md),
                    Text(
                      'Non valide',
                      style: AppTypography.h2.copyWith(color: AppColors.error),
                    ),
                  ],
                ),
              ),

            const SizedBox(height: AppSpacing.xl),
            Text('Détails du candidat', style: AppTypography.h2),
            const SizedBox(height: AppSpacing.md),
            
            _buildDetailRow('Identifiant', packId),
            _buildDetailRow('Statut', 'Vérifié'),
            _buildDetailRow('Date d\'obtention', 'Aujourd\'hui'),
            
            const SizedBox(height: AppSpacing.xl),
            YJButton(
              text: 'Voir le portfolio',
              icon: PhosphorIconsRegular.briefcase,
              onPressed: () {
                // Navigate to public portfolio
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: AppTypography.body.copyWith(color: AppColors.textSecondary)),
          Text(value, style: AppTypography.body.copyWith(fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}
