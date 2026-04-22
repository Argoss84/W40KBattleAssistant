# W40KBattleAssistant

Assistant Flutter de combat pour Warhammer 40,000.

## Prérequis

1. Installer Flutter **stable** (canal stable) : https://docs.flutter.dev/get-started/install
2. Vérifier la version installée :

```bash
flutter --version
```

## Lancer le projet

```bash
flutter pub get
flutter run
```

## Fonctionnalités implémentées

- **Accueil thématique W40K** avec 3 options:
  1. Ajouter une liste d'armée.
  2. Voir les listes d'armées.
  3. Créer une partie.
- **Import JSON NewRecruit** avec nommage de la liste.
- **Persistance locale** des listes d'armées via `shared_preferences`.
- **Visualisation détaillée** des listes sauvegardées.
- **Création de partie** : nom, joueurs, équipe 1/2 (2v2), assignation des listes.
- **Écran de partie** : navigation dans les phases de jeu (joueurs alliés / adverses) avec actions/règles/stratagèmes détectés depuis les JSON importés.

## Structure

- `lib/screens`: écrans de navigation et de partie.
- `lib/models`: modèles de données (liste d'armée, setup de partie, phase).
- `lib/services`: stockage local et moteur de phase.
- `lib/state`: repository des listes d'armées.
