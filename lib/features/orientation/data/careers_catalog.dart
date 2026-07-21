import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:your_job/core/theme/app_colors.dart';
import 'package:your_job/features/orientation/domain/models/career.dart';

/// Static catalog of careers available for orientation matching.
abstract final class CareersCatalog {
  static const List<Career> all = [
    Career(
      id: 'web_developer',
      title: 'Développeur Web',
      shortDescription:
          'Crée des sites et applications qui fonctionnent sur le web.',
      icon: PhosphorIconsRegular.code,
      color: AppColors.primary,
      skills: ['HTML', 'CSS', 'JavaScript', 'Git'],
      estimatedDuration: '4-6 mois',
      interestTags: ['Technologie & code'],
      motivationTags: ['Créer quelque chose de concret', 'Apprendre en continu'],
      workStyleTags: ['Seul(e), en autonomie', 'À distance, depuis chez moi'],
    ),
    Career(
      id: 'ui_designer',
      title: 'Designer UI/UX',
      shortDescription:
          'Conçois des interfaces belles, intuitives et agréables à utiliser.',
      icon: PhosphorIconsRegular.palette,
      color: AppColors.secondary,
      skills: ['Figma', 'Design System', 'Prototypage', 'Accessibilité'],
      estimatedDuration: '3-5 mois',
      interestTags: ['Design & créativité', 'Art & médias'],
      motivationTags: ['Créer quelque chose de concret', 'Avoir de la reconnaissance'],
      workStyleTags: ['Un mix des deux', 'À distance, depuis chez moi'],
    ),
    Career(
      id: 'entrepreneur',
      title: 'Entrepreneur',
      shortDescription:
          'Lance et développe ton propre projet ou entreprise.',
      icon: PhosphorIconsRegular.rocketLaunch,
      color: AppColors.accent,
      skills: ['Business Model', 'Marketing', 'Vente', 'Gestion'],
      estimatedDuration: '6-12 mois',
      interestTags: ['Business & entrepreneuriat'],
      motivationTags: ['Gagner de l\'argent', 'Liberté et flexibilité'],
      workStyleTags: ['Seul(e), en autonomie', 'Un mix des deux'],
    ),
    Career(
      id: 'health_coach',
      title: 'Coach Bien-être',
      shortDescription:
          'Accompagne les autres vers une vie plus saine et équilibrée.',
      icon: PhosphorIconsRegular.heart,
      color: AppColors.success,
      skills: ['Nutrition', 'Coaching', 'Communication', 'Écoute active'],
      estimatedDuration: '3-4 mois',
      interestTags: ['Santé & bien-être'],
      motivationTags: ['Aider les autres', 'Avoir de la reconnaissance'],
      workStyleTags: ['En équipe, en collaboration', 'En extérieur / sur le terrain'],
    ),
    Career(
      id: 'content_creator',
      title: 'Créateur de Contenu',
      shortDescription:
          'Produis des vidéos, articles et contenus qui inspirent.',
      icon: PhosphorIconsRegular.videoCamera,
      color: Color(0xFFE879F9),
      skills: ['Montage vidéo', 'Storytelling', 'Réseaux sociaux', 'Branding'],
      estimatedDuration: '2-4 mois',
      interestTags: ['Art & médias', 'Design & créativité'],
      motivationTags: ['Avoir de la reconnaissance', 'Liberté et flexibilité'],
      workStyleTags: ['Seul(e), en autonomie', 'À distance, depuis chez moi'],
    ),
    Career(
      id: 'data_analyst',
      title: 'Analyste de Données',
      shortDescription:
          'Transforme les données en insights pour prendre de meilleures décisions.',
      icon: PhosphorIconsRegular.chartLine,
      color: AppColors.info,
      skills: ['Excel', 'SQL', 'Python', 'Visualisation'],
      estimatedDuration: '4-5 mois',
      interestTags: ['Sciences & recherche', 'Technologie & code'],
      motivationTags: ['Apprendre en continu', 'Créer quelque chose de concret'],
      workStyleTags: ['En équipe, en collaboration', 'Un mix des deux'],
    ),
    Career(
      id: 'mobile_developer',
      title: 'Développeur Mobile',
      shortDescription:
          'Construis des applications pour smartphones iOS et Android.',
      icon: PhosphorIconsRegular.deviceMobile,
      color: Color(0xFF38BDF8),
      skills: ['Flutter', 'Dart', 'API', 'UI Mobile'],
      estimatedDuration: '5-7 mois',
      interestTags: ['Technologie & code'],
      motivationTags: ['Créer quelque chose de concret', 'Apprendre en continu'],
      workStyleTags: ['Seul(e), en autonomie', 'Un mix des deux'],
    ),
    Career(
      id: 'digital_marketer',
      title: 'Marketeur Digital',
      shortDescription:
          'Fais connaître des produits et services sur internet.',
      icon: PhosphorIconsRegular.megaphone,
      color: Color(0xFFFB923C),
      skills: ['SEO', 'Publicité en ligne', 'Analytics', 'Copywriting'],
      estimatedDuration: '3-4 mois',
      interestTags: ['Business & entrepreneuriat', 'Art & médias'],
      motivationTags: ['Gagner de l\'argent', 'Avoir de la reconnaissance'],
      workStyleTags: ['En équipe, en collaboration', 'À distance, depuis chez moi'],
    ),
  ];

  static Career? findById(String id) {
    for (final career in all) {
      if (career.id == id) return career;
    }
    return null;
  }
}
