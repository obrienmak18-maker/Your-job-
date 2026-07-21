import 'package:flutter/material.dart';
import 'package:your_job/core/theme/app_colors.dart';
import 'package:your_job/core/theme/app_radius.dart';

enum YJAvatarSize { small, medium, large, xlarge }

/// Reusable avatar component for YOUR JOB.
class YJAvatar extends StatelessWidget {
  const YJAvatar({
    super.key,
    this.imageUrl,
    this.name,
    this.size = YJAvatarSize.medium,
    this.showBorder = false,
    this.borderColor,
  });

  final String? imageUrl;
  final String? name;
  final YJAvatarSize size;
  final bool showBorder;
  final Color? borderColor;

  double get _dimension => switch (size) {
        YJAvatarSize.small => 32,
        YJAvatarSize.medium => 48,
        YJAvatarSize.large => 64,
        YJAvatarSize.xlarge => 96,
      };

  double get _fontSize => switch (size) {
        YJAvatarSize.small => 12,
        YJAvatarSize.medium => 18,
        YJAvatarSize.large => 24,
        YJAvatarSize.xlarge => 36,
      };

  String get _initials {
    if (name == null || name!.isEmpty) return '?';
    final parts = name!.trim().split(' ');
    if (parts.length >= 2) {
      return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
    }
    return name![0].toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: _dimension,
      height: _dimension,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: imageUrl == null ? AppColors.primaryGradient : null,
        border: showBorder
            ? Border.all(
                color: borderColor ?? AppColors.primary,
                width: 2,
              )
            : null,
      ),
      child: ClipOval(
        child: imageUrl != null
            ? Image.network(
                imageUrl!,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => _buildInitials(),
              )
            : _buildInitials(),
      ),
    );
  }

  Widget _buildInitials() {
    return Center(
      child: Text(
        _initials,
        style: TextStyle(
          color: AppColors.textPrimary,
          fontSize: _fontSize,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
