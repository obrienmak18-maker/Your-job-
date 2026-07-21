# YOUR JOB - Application Mobile

<p align="center">
  <img src="https://via.placeholder.com/200/5B5FEF/FFFFFF?text=YJ" alt="YOUR JOB Logo" width="120"/>
</p>

<h2 align="center">YOUR JOB</h2>
<p align="center">Découvre ton futur. Apprends ton futur.</p>

## 📱 Présentation

YOUR JOB est une application mobile de guidance career et d'apprentissage personnalisé. Elle combine IA conversationnelle, gamification, communauté et insertion professionnelle pour créer le parcours d'apprentissage le plus adapté à chaque utilisateur.

## ✨ Fonctionnalités principales

- **Onboarding conversationnel IA** : Estimation progressive du niveau de l'utilisateur via une conversation naturelle
- **Orientation intelligente** : 3 métiers recommandés selon le profil
- **Parcours d'apprentissage** : 6 métiers avec 6-9 cours chacun
- **Gamification** : XP, niveaux, 23 badges, missions quotidiennes
- **Communauté** : Feed posts, likes, commentaires
- **Portfolio** : Projets intégré au profil
- **Certificats vérifiables** : Avec URLs de vérification
- **Mode offline** : Cache local avec Hive
- **Internationalisation** : 300+ clés i18n (FR, EN, ES, DE...)

## 🏗️ Architecture

```
lib/
├── core/
│   ├── constants/ (routes, config)
│   ├── l10n/ (internationalisation)
│   ├── providers/ (auth, session)
│   ├── services/ (auth, firestore, firebase)
│   ├── storage/ (offline Hive)
│   └── theme/ (design system)
├── features/
│   ├── auth/ (signin, signup, forgot)
│   ├── onboarding/ (IA conversation)
│   ├── orientation/ (career matching)
│   ├── courses/ (path, lessons)
│   ├── gamification/ (XP, badges, missions)
│   ├── community/ (posts, comments)
│   ├── leaderboard/ (ranking)
│   ├── portfolio/ (projects)
│   ├── certificates/ (credentials)
│   ├── profile/ + settings/
│   └── home/ (dashboard)
└── shared/ (widgets YJ*)
```

## 🎨 Design System

- **Material 3** : Design tokens adaptatifs
- **Dark Theme premium** : Gradients, animations fluides
- **Responsive** : Mobile-first, tablettes supportées
- **Animations** : Flutter Animate pour micro-interactions
- **Composants** : YJCard, YJButton, YJAvatar, YJProgressBar...

## 🔥 Firebase Integration

- **Authentication** : Email/password, Google Sign-In
- **Firestore** : Profils utilisateurs, progression, badges
- **Storage** : Images, vidéos, portfolio
- **Cloud Messaging** : Notifications push (en cours)
- **Analytics** : Events utilisateurs (à venir)

## 🚀 Getting Started

### Prérequis

- Flutter 3.27.4+
- Dart 3.6+
- Firebase account
- Android Studio / Xcode

### Installation

```bash
# Cloner le repo
git clone <repo-url>
cd your_job

# Installer les dépendances
flutter pub get

# Générer les fichiers i18n
flutter gen-l10n

# Lancer l'app
flutter run
```

### Configuration Firebase

1. Créer un projet Firebase
2. Ajouter les applications Android/iOS/Web
3. Télécharger `google-services.json` (Android) et `GoogleService-Info.plist` (iOS)
4. Placer les fichiers dans les dossiers respectifs
5. Activer Authentication (Email, Google)
6. Créer Firestore database

### Variables d'environnement

Copier `.env.example` vers `.env` et remplir :

```env
FIREBASE_API_KEY=your_api_key
FIREBASE_PROJECT_ID=your_project_id
FIREBASE_STORAGE_BUCKET=your_bucket
```

## 🧪 Tests

```bash
# Tests unitaires
flutter test

# Coverage
flutter test --coverage

# Analyze
flutter analyze
```

## 🔨 Build

### Android

```bash
# Debug
flutter build apk --debug

# Release
flutter build apk --release
flutter build appbundle --release
```

### iOS

```bash
flutter build ios --release
```

### Web

```bash
flutter build web --release
```

### Windows

```bash
flutter build windows --release
```

## 📦 Dépendances principales

- **State Management** : flutter_riverpod
- **Navigation** : go_router
- **Firebase** : firebase_core, firebase_auth, cloud_firestore
- **Animations** : flutter_animate
- **UI** : phosphor_flutter
- **Storage offline** : hive_ce_flutter
- **Tests** : mocktail, flutter_test

## 📊 État du projet

| Phase | Statut | Description |
|-------|--------|-------------|
| Phase 1 - Fondations | ✅ Terminé | Design System, Navigation, CI/CD |
| Phase 2 - Parcours initial | ✅ Terminé | Auth, Firestore, Onboarding, Orientation |
| Phase 3 - Course Engine | ✅ Terminé | Path, Lessons, 6 métiers |
| Phase 4 - Gamification | ✅ Terminé | XP, Badges, Missions, Leaderboard |
| Phase 5 - Communauté | ✅ Terminé | Posts, Comments, Likes |
| Phase 6 - Insertion pro | ✅ Terminé | Portfolio, Certificats |
| Phase 7 - Production | 🔄 En cours | i18n, Offline, Push, Premium |

## 🎯 Prochaines étapes

- [x] Internationalisation (app_fr.arb - 300+ clés)
- [x] Mode offline (Hive)
- [ ] Notifications push (FCM)
- [ ] Premium/Monétisation (Stripe/IAP)
- [ ] Support multi-langues complet (EN, ES, DE, PT)
- [ ] Tests unitaires complets
- [ ] CI/CD production

## 📄 Licence

Propriétaire - YOUR JOB © 2026

## 👥 Équipe

Développé avec passion par l'équipe YOUR JOB.

---

<p align="center">Fait avec Flutter ❤️</p>
