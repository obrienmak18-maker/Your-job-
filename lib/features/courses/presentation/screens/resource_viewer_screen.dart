import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:your_job/core/theme/app_colors.dart';
import 'package:your_job/core/theme/app_radius.dart';
import 'package:your_job/core/theme/app_spacing.dart';
import 'package:your_job/core/theme/app_typography.dart';
import 'package:your_job/features/ai_agents/domain/models/resource_models.dart';
import 'package:your_job/shared/widgets/widgets.dart';

/// Screen for viewing a learning resource with AI Tutor phases (Before/After).
class ResourceViewerScreen extends ConsumerStatefulWidget {
  const ResourceViewerScreen({
    super.key,
    required this.resource,
  });

  final ResourceAI resource;

  @override
  ConsumerState<ResourceViewerScreen> createState() => _ResourceViewerScreenState();
}

class _ResourceViewerScreenState extends ConsumerState<ResourceViewerScreen> {
  bool _isStarted = false;
  bool _isCompleted = false;

  Future<void> _openResource() async {
    final uri = Uri.parse(widget.resource.url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
      setState(() {
        _isStarted = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(PhosphorIconsRegular.x, color: AppColors.textPrimary),
          onPressed: () => context.pop(),
        ),
        title: Text('Ressource', style: AppTypography.h3),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Resource Header
            Container(
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                color: AppColors.card,
                borderRadius: AppRadius.lgAll,
                border: Border.all(color: AppColors.border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppColors.primary.withValues(alpha: 0.1),
                          borderRadius: AppRadius.smAll,
                        ),
                        child: Text(
                          widget.resource.type.toUpperCase(),
                          style: AppTypography.caption.copyWith(color: AppColors.primary, fontWeight: FontWeight.bold),
                        ),
                      ),
                      const Spacer(),
                      Icon(PhosphorIconsRegular.clock, size: 16, color: AppColors.textSecondary),
                      const SizedBox(width: 4),
                      Text('${widget.resource.duration ~/ 60} min', style: AppTypography.caption),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Text(widget.resource.title, style: AppTypography.h2),
                  if (widget.resource.description != null) ...[
                    const SizedBox(height: AppSpacing.sm),
                    Text(widget.resource.description!, style: AppTypography.body),
                  ],
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.lg),

            // AI Tutor Phase: Before
            if (!_isStarted) ...[
              YJAIMessage(
                message: "Avant de commencer, voici ce que tu dois retenir de cette ressource. L'objectif est de comprendre les concepts fondamentaux qui te serviront pour la suite.",
              ),
              const SizedBox(height: AppSpacing.md),
              YJButton(
                text: 'Ouvrir la ressource',
                icon: PhosphorIconsRegular.arrowSquareOut,
                onPressed: _openResource,
              ),
            ],

            // Active Phase & Chapters
            if (_isStarted && !_isCompleted) ...[
              if (widget.resource.isLong && widget.resource.chapters.isNotEmpty) ...[
                YJChapterList(
                  chapters: widget.resource.chapters,
                  completedChapters: widget.resource.completedChapters,
                  onChapterTap: (chapter) {
                    // Logic to mark chapter as complete would go here
                  },
                ),
                const SizedBox(height: AppSpacing.md),
              ],
              YJButton(
                text: 'J\'ai terminé',
                icon: PhosphorIconsRegular.check,
                onPressed: () {
                  setState(() => _isCompleted = true);
                },
              ),
              const SizedBox(height: AppSpacing.sm),
              YJBlockedButton(resourceId: widget.resource.resourceId),
            ],

            // AI Tutor Phase: After
            if (_isCompleted) ...[
              YJAIMessage(
                message: "Bravo pour avoir terminé cette ressource ! Faisons un point rapide sur ce que tu as appris.",
              ),
              const SizedBox(height: AppSpacing.md),
              YJButton(
                text: 'Passer au quiz rapide',
                onPressed: () {
                  // Navigate to quiz or back
                  context.pop(true); // pass true to indicate completion
                },
              ),
            ],
          ],
        ),
      ),
    );
  }
}
