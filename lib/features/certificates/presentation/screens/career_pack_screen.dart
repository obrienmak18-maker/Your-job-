import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:your_job/core/theme/app_colors.dart';
import 'package:your_job/core/theme/app_radius.dart';
import 'package:your_job/core/theme/app_spacing.dart';
import 'package:your_job/core/theme/app_typography.dart';
import 'package:your_job/features/ai_agents/domain/models/certification_models.dart';
import 'package:your_job/shared/widgets/widgets.dart';

/// Screen displaying the generated Career Pack.
class CareerPackScreen extends ConsumerWidget {
  const CareerPackScreen({
    super.key,
    required this.careerPack,
  });

  final CareerPack careerPack;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(PhosphorIconsRegular.arrowLeft, color: AppColors.textPrimary),
          onPressed: () => context.pop(),
        ),
        title: Text('Ton Career Pack', style: AppTypography.h3),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (careerPack.certificate.isRegulatedProfession) ...[
              const YJRegulatedDisclaimer(),
              const SizedBox(height: AppSpacing.md),
            ],

            // Certificate Card
            Container(
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                gradient: AppColors.primaryGradient,
                borderRadius: AppRadius.lgAll,
              ),
              child: Column(
                children: [
                  Icon(PhosphorIconsFill.certificate, size: 64, color: AppColors.textInverse),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    careerPack.certificate.careerTitle,
                    style: AppTypography.h2.copyWith(color: AppColors.textInverse),
                    textAlign: TextAlign.center,
                  ),
                  Text(
                    'Niveau : ${careerPack.certificate.level}',
                    style: AppTypography.body.copyWith(color: AppColors.textInverse.withValues(alpha: 0.8)),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  Container(
                    padding: const EdgeInsets.all(8),
                    color: Colors.white,
                    child: QrImageView(
                      data: careerPack.qrCodeUrl,
                      version: QrVersions.auto,
                      size: 120.0,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    'Scannez pour vérifier',
                    style: AppTypography.caption.copyWith(color: AppColors.textInverse.withValues(alpha: 0.8)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.lg),

            // Actions
            YJButton(
              text: 'Télécharger le PDF',
              icon: PhosphorIconsRegular.downloadSimple,
              onPressed: () {
                // TODO: Download PDF
              },
            ),
            const SizedBox(height: AppSpacing.sm),
            YJButton(
              text: 'Partager sur LinkedIn',
              icon: PhosphorIconsRegular.linkedinLogo,
              variant: YJButtonVariant.secondary,
              onPressed: () {
                // TODO: Share to LinkedIn
              },
            ),
            const SizedBox(height: AppSpacing.sm),
            YJButton(
              text: 'Voir ma page publique',
              icon: PhosphorIconsRegular.globe,
              variant: YJButtonVariant.outline,
              onPressed: () {
                final uri = Uri(path: '/verify', queryParameters: {'packId': careerPack.packId});
                context.push(uri.toString());
              },
            ),
          ],
        ),
      ),
    );
  }
}
