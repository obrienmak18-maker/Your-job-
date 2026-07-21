# YOUR JOB - Implementation Guide

> Guide d'implémentation pas à pas. Version 1.0.0

---

## Roadmap de développement

### Phase 1 - Fondations
- [x] Projet Flutter + dépendances
- [x] Design System (YDL tokens, composants YJ*)
- [x] Navigation GoRouter
- [x] GitHub Actions (Android, Web, Windows, iOS/macOS)
- [x] Splash, Welcome, Auth (UI)

### Phase 2 - Parcours initial (terminé)
- [x] Onboarding conversationnel (IA simulée)
- [x] Orientation AI - 3 métiers recommandés
- [x] Sélection de métier
- [x] Authentification Firebase (email, Google)
- [x] Persistance profil (Firestore)
- [x] Mot de passe oublié
- [x] Redirection automatique selon auth

### Phase 3 - Parcours d'apprentissage (terminé)
- [x] Écran Parcours (carte de progression)
- [x] Course Engine (leçons interactives)
- [x] 6 métiers avec 6-9 cours chacun
- [x] Lesson Screen (8 types de contenu)

### Phase 4 - Gamification (terminé)
- [x] Système XP / Niveaux
- [x] 23 Badges (4 raretés)
- [x] Missions quotidiennes et hebdomadaires
- [x] Leaderboard par métier

### Phase 5 - Communauté & Social (terminé)
- [x] Communautés par métier
- [x] Publications, commentaires, likes
- [x] Filtres par carrière et recherche
- [x] Community AI (modération - placeholder)

### Phase 6 - Insertion professionnelle (terminé)
- [x] Portfolio automatique (projets, grille, détails)
- [x] Certificats vérifiables (avec URLs)
- [ ] Career AI (CV, entretiens)

### Phase 7 - Production (en cours)
- [x] Internationalisation (app_fr.arb - 300+ clés)
- [ ] Mode offline
- [ ] Notifications push
- [ ] Premium / Monétisation

---

## Structure feature (Clean Architecture)

```
features/<feature>/
    presentation/
        screens/
        widgets/
        providers/
    application/
    domain/
        models/
        services/
    data/
        repositories/
```

---

## Règles d'implémentation

1. Un écran = une responsabilité
2. Logique métier dans domain/services, jamais dans les widgets
3. Composants réutilisables préfixés `YJ`
4. Couleurs/espacements via tokens (`AppColors`, `AppSpacing`)
5. Toute chaîne utilisateur via l10n (arb files)
6. Tests unitaires pour la logique domain

---

## Flux utilisateur actuel

```
Splash -> Welcome -> Onboarding -> Orientation (3 métiers) -> Sélection -> Home
            -> Sign In / Sign Up (Firebase)
            -> Forgot Password
```

---

## CI/CD

Les workflows GitHub Actions génèrent automatiquement les dossiers plateforme via `flutter create` et compilent :

| Workflow | Artefacts |
|----------|-----------|
| `android.yml` | APK debug, APK release, AAB |
| `web.yml` | Build web |
| `windows.yml` | Exécutable Windows |
| `ios.yml` | iOS (no codesign) + macOS |

Voir `.github/SECRETS.md` pour la configuration des clés Android.

---

## Prochaine étape

**Phase 7 (suite) :** 
- Support i18n multi-langues (EN, ES, DE...)
- Mode offline avec Hive/Sembast
- Notifications push (Firebase Cloud Messaging)
- Premium / Monétisation (Stripe/IAP)
