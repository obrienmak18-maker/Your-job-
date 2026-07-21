import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:your_job/core/theme/app_spacing.dart';
import 'package:your_job/shared/widgets/yj_button.dart';

/// A button that opens the AI Tutor when the user is stuck.
class YJBlockedButton extends StatelessWidget {
  const YJBlockedButton({
    super.key,
    this.resourceId,
  });

  final String? resourceId;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.sm),
      child: YJButton(
        text: 'Je suis bloqué, aide-moi',
        icon: PhosphorIconsRegular.lifebuoy,
        variant: YJButtonVariant.secondary,
        onPressed: () {
          final uri = Uri(
            path: '/ai-coach',
            queryParameters: resourceId != null ? {'resourceId': resourceId} : null,
          );
          context.push(uri.toString());
        },
      ),
    );
  }
}
