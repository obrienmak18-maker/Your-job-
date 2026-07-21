/// Represents a single message in the onboarding conversation.
class OnboardingMessage {
  const OnboardingMessage({
    required this.content,
    required this.isFromAi,
    this.timestamp,
  });

  final String content;
  final bool isFromAi;
  final DateTime? timestamp;
}

/// Represents an onboarding question with predefined answer options.
class OnboardingQuestion {
  const OnboardingQuestion({
    required this.id,
    required this.aiMessage,
    required this.options,
    this.allowFreeText = false,
    this.freeTextHint,
  });

  final String id;
  final String aiMessage;
  final List<String> options;
  final bool allowFreeText;
  final String? freeTextHint;
}

/// Onboarding conversation flow data.
abstract final class OnboardingQuestions {
  static const List<OnboardingQuestion> questions = [
    OnboardingQuestion(
      id: 'age_range',
      aiMessage:
          'Pour commencer, dans quelle tranche d\'âge te situes-tu ? Ça m\'aide à adapter mon langage 😊',
      options: ['12-15 ans', '16-18 ans', '19-25 ans', '26-35 ans', '36+ ans'],
    ),
    OnboardingQuestion(
      id: 'current_situation',
      aiMessage:
          'Super ! Et actuellement, tu es plutôt...',
      options: [
        'Au collège',
        'Au lycée',
        'À l\'université',
        'En recherche d\'emploi',
        'En poste (reconversion)',
        'Autodidacte',
      ],
    ),
    OnboardingQuestion(
      id: 'interests',
      aiMessage:
          'Qu\'est-ce qui te passionne le plus ? Choisis tout ce qui te parle ✨',
      options: [
        'Technologie & code',
        'Design & créativité',
        'Business & entrepreneuriat',
        'Santé & bien-être',
        'Art & médias',
        'Sciences & recherche',
      ],
    ),
    OnboardingQuestion(
      id: 'work_style',
      aiMessage:
          'Comment préfères-tu travailler au quotidien ?',
      options: [
        'Seul(e), en autonomie',
        'En équipe, en collaboration',
        'Un mix des deux',
        'En extérieur / sur le terrain',
        'À distance, depuis chez moi',
      ],
    ),
    OnboardingQuestion(
      id: 'motivation',
      aiMessage:
          'Qu\'est-ce qui te motive le plus dans la vie ?',
      options: [
        'Créer quelque chose de concret',
        'Aider les autres',
        'Gagner de l\'argent',
        'Apprendre en continu',
        'Avoir de la reconnaissance',
        'Liberté et flexibilité',
      ],
    ),
    OnboardingQuestion(
      id: 'learning_pace',
      aiMessage:
          'Dernière question ! Combien de temps peux-tu consacrer à apprendre chaque jour ?',
      options: [
        '5-10 minutes',
        '15-30 minutes',
        '30-60 minutes',
        'Plus d\'1 heure',
      ],
    ),
  ];
}
