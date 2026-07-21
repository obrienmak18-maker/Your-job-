import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

/// Represents an earned certificate.
class Certificate extends Equatable {
  const Certificate({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.earnedAt,
    this.qrCodeUrl,
    this.verifyUrl,
  });

  final String id;
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final DateTime earnedAt;
  final String? qrCodeUrl;
  final String? verifyUrl;

  String get formattedDate =>
      '${earnedAt.day}/${earnedAt.month}/${earnedAt.year}';

  @override
  List<Object?> get props => [id];
}

/// Sample certificates.
class CertificateSampleData {
  static final List<Certificate> certificates = [
    Certificate(
      id: 'cert-1',
      title: 'Développement Web',
      subtitle: 'HTML, CSS, JavaScript',
      icon: Icons.verified_rounded,
      color: const Color(0xFFFFB800),
      earnedAt: DateTime.now().subtract(const Duration(days: 30)),
      verifyUrl: 'https://yourjob.app/cert/abc123',
    ),
    Certificate(
      id: 'cert-2',
      title: 'Flutter Débutant',
      subtitle: 'Les fondamentaux',
      icon: Icons.verified_rounded,
      color: const Color(0xFF5B5FEF),
      earnedAt: DateTime.now().subtract(const Duration(days: 7)),
      verifyUrl: 'https://yourjob.app/cert/def456',
    ),
  ];
}