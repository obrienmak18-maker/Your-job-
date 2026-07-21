import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:your_job/core/theme/app_colors.dart';
import 'package:your_job/core/theme/app_spacing.dart';

void main() {
  group('Design System', () {
    test('AppColors primary is correct', () {
      expect(AppColors.primary, const Color(0xFF5B5FEF));
    });

    test('AppSpacing follows 8px grid', () {
      expect(AppSpacing.xs, 8);
      expect(AppSpacing.md, 16);
      expect(AppSpacing.lg, 24);
    });
  });
}
