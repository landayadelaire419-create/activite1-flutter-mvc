# Application d'émissions de streaming (Flutter, architecture MVC)
**Auteur :** Adelaire Landay
**Cours :**Developement Mobile, Niveau Approfondi,Activite 1.

Application mobile Flutter qui affiche une grille réactive d'émissions de streaming. Un clic ouvre la page de détail avec une animation Hero et une liste de diffusions aléatoires.

Cette version est organisée selon le modèle **MVC (Modèle – Vue – Contrôleur)**. La version classique se trouve dans le projet `streaming_classique`.

## Structure du projet

```
lib/
├── main.dart                      # Point d'entrée : crée le contrôleur
├── models/
│   ├── emission.dart              # Données d'une émission + génération des diffusions
│   └── diffusion.dart             # Données d'une diffusion (numéro, date)
├── controllers/
│   └── emission_controller.dart   # Coordination entre modèle et vue
└── views/
    ├── home_page.dart             # Page d'accueil + navigation
    ├── grille_emissions.dart      # Grille réactive d'émissions
    ├── carte_emission.dart        # Carte d'une émission
    └── detail_page.dart           # Page de détail
```

## Répartition des responsabilités

### Modèle (`models/`)
- Contient les classes de données `Emission` et `Diffusion`.
- Contient la logique métier : génération des diffusions avec des dates aléatoires.
- N'importe aucun widget Flutter (pas de `material.dart`, pas de `BuildContext`, pas de `setState`).

### Vue (`views/`)
- Contient tous les widgets d'affichage : `HomePage`, `GrilleEmissions`, `CarteEmission`, `DetailPage`.
- Reçoit ses données par le constructeur et se contente de les afficher.
- Remonte les actions de l'utilisateur (clic sur une émission) au contrôleur via un callback `onTap`.
- Prend en charge la navigation (`Navigator.push`).

### Contrôleur (`controllers/`)
- `EmissionController` garde une liste privée d'émissions.
- `loadEmissions()` charge les données simulées.
- `getEmissions()` retourne la liste aux vues.
- `onEmissionSelected(Emission)` reçoit l'émission choisie et la retourne (sans `Navigator`).
- `getDiffusions(Emission)` demande les diffusions au modèle.
- Ne contient aucun widget.

## Échanges entre les couches

1. `main.dart` crée le contrôleur et appelle `loadEmissions()`.
2. `HomePage` demande les émissions au contrôleur avec `getEmissions()` et les passe à `GrilleEmissions`.
3. L'utilisateur touche une carte : `CarteEmission` appelle `onTap`.
4. `HomePage` appelle `onEmissionSelected()` puis `getDiffusions()` sur le contrôleur.
5. Le contrôleur demande les diffusions au modèle (`Emission.genererDiffusions()`).
6. `HomePage` navigue vers `DetailPage`, qui affiche l'émission et ses diffusions.

## Prérequis

- Flutter SDK installé (version 3.x)
- Un navigateur Chrome, ou un émulateur Android, ou Windows desktop
- Une connexion Internet pour la première installation des dépendances

## Exécuter l'application

```bash
flutter pub get
flutter run -d chrome
```

Autres appareils : `flutter run -d windows`, ou `flutter run` avec un émulateur ou un téléphone branché.

## Tester l'application

1. La barre amber et la grille de 6 émissions s'affichent.
2. Un clic sur une carte ouvre la page de détail avec l'animation Hero.
3. Cinq diffusions apparaissent avec une date aléatoire et une icône de volume.
4. La flèche retour ramène à la grille.
5. Réduire la largeur de la fenêtre fait passer la grille à 2 colonnes (grille réactive).

## Dépendances

- `responsive_grid` : grille réactive

## Images

Les images sont dans `assets/images/` et déclarées dans `pubspec.yaml`.

## Schéma des échanges entre les couches

```mermaid
flowchart LR
    V["VUE<br/>HomePage, GrilleEmissions,<br/>CarteEmission, DetailPage"]
    C["CONTRÔLEUR<br/>EmissionController"]
    M["MODÈLE<br/>Emission, Diffusion"]

    V -- "1. action utilisateur (onTap)" --> C
    C -- "2. demande les données" --> M
    M -- "3. retourne émissions et diffusions" --> C
    C -- "4. fournit les données" --> V
```

`main.dart` crée le contrôleur, charge les émissions et le passe à la vue.
La navigation reste dans la vue (`Navigator.push`).