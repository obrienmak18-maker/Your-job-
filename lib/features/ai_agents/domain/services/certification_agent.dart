import 'dart:async';
import 'package:your_job/features/ai_agents/domain/models/agent_request.dart';
import 'package:your_job/features/ai_agents/domain/models/certification_models.dart';

import 'package:your_job/features/ai_agents/domain/models/regulated_profession.dart';

/// Certification Agent — builds Career Pack.
class CertificationAgent {
  const CertificationAgent();

  /// Generate a Career Pack for user.
  Future<AgentResponse<CareerPack>> generateCareerPack({
    required String userId,
    required Map<String, dynamic> userProfile,
    required Map<String, dynamic> completedSkills,
  }) async {
    await Future.delayed(const Duration(milliseconds: 1000));

    final now = DateTime.now();
    final certificateId = 'CERT-$userId-${now.millisecondsSinceEpoch}';
    final packId = 'PACK-$userId-${now.millisecondsSinceEpoch}';
    final isRegulated = RegulatedProfessionHelper.isRegulated(userProfile['careerId'] ?? '');

    final certificate = CertificateAI(
      certificateId: certificateId,
      userId: userId,
      careerTitle: userProfile['careerTitle'] ?? 'Développeur Web',
      level: userProfile['level'] ?? 'Intermédiaire',
      issuedAt: now,
      qrCodeUrl: 'https://your-job.app/qr/$certificateId',
      verificationUrl: 'https://your-job.app/verify/$certificateId',
      skills: List.from(completedSkills.keys),
      isRegulatedProfession: isRegulated,
    );

    final portfolio = PortfolioAI(
      portfolioId: 'PORT-$userId',
      userId: userId,
      projects: [],
      skills: List.from(completedSkills.keys),
      links: [
        LinkItem(platform: 'GitHub', url: 'https://github.com/$userId'),
      ],
      photoUrl: null,
    );

    final publicPage = PublicPageAI(
      pageId: 'PAGE-$userId',
      userId: userId,
      url: 'https://your-job.app/profile/$userId',
      status: 'verified',
      updatedAt: now,
    );

    final pack = CareerPack(
      packId: packId,
      userId: userId,
      certificate: certificate,
      portfolio: portfolio,
      publicPage: publicPage,
      qrCodeUrl: certificate.qrCodeUrl,
      certificateId: certificateId,
      shareableLinks: [
        certificate.verificationUrl,
        publicPage.url,
      ],
    );

    return AgentResponse(success: true, data: pack);
  }

  /// Generate certificate PDF.
  Future<AgentResponse<String>> generateCertificatePdf({
    required String packId,
    required CareerPack pack,
  }) async {
    await Future.delayed(const Duration(milliseconds: 800));

    // Mock PDF generation
    final pdfUrl = 'https://your-job.app/certificates/$packId.pdf';

    return AgentResponse(success: true, data: pdfUrl);
  }

  /// Update portfolio with new data.
  Future<AgentResponse<PortfolioAI>> updatePortfolio({
    required String userId,
    required PortfolioAI portfolio,
    required Map<String, dynamic> updates,
  }) async {
    await Future.delayed(const Duration(milliseconds: 500));

    // Mock update
    return AgentResponse(success: true, data: portfolio);
  }
}