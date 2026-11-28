import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:your_job/core/theme/app_colors.dart';
import 'package:your_job/core/theme/app_radius.dart';
import 'package:your_job/core/theme/app_spacing.dart';
import 'package:your_job/core/theme/app_typography.dart';

/// Public verification screen for a Career Pack.
class VerificationScreen extends StatelessWidget {
  const VerificationScreen({
    super.key,
    required this.packId,
  });

  final String packId;

  @override
  Widget build(BuildContext context) {
    // No trusted server-side verification endpoint is configured yet.
    // Never display a certificate as valid without checking the issuer's database.
    const bool isVerificationAvailable = false;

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
            if (isVerificationAvailable)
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
                      'Career Pack vérifiable bientôt',
                      style: AppTypography.h2.copyWith(color: AppColors.success),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      'La vérification officielle n’est pas encore disponible.',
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
                    Icon(PhosphorIconsFill.warningCircle, size: 64, color: AppColors.textSecondary),
                    const SizedBox(height: AppSpacing.md),
                    Text(
                      'Vérification indisponible',
                      style: AppTypography.h2.copyWith(color: AppColors.textPrimary),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      'Ce code ne peut pas encore être confirmé auprès de la base officielle YOUR JOB.',
                      style: AppTypography.body,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),

            const SizedBox(height: AppSpacing.xl),
            Text('Détails du candidat', style: AppTypography.h2),
            const SizedBox(height: AppSpacing.md),
            
            _buildDetailRow('Identifiant', packId),
            _buildDetailRow('Statut', 'Non vérifiable pour le moment'),
            _buildDetailRow('Date d\'obtention', 'Non disponible'),
            
            const SizedBox(height: AppSpacing.xl),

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

