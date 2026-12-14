# studymate

A new Flutter project.
# StudyMate

## Présentation du projet

StudyMate est une application développée avec Flutter et Dart
pour aider les étudiants à organiser leurs études, leurs cours
et leurs travaux scolaires.

## Objectifs

- Organiser les tâches scolaires.
- Gérer les cours.
- Consulter les échéances dans un calendrier.
- Suivre la progression des tâches.
- Enregistrer les notes de cours.

## Fonctionnalités

### Accueil
- Tableau de bord.
- Nombre de tâches en attente.
- Navigation entre les différentes pages.

### Gestion des tâches
- Ajouter une tâche.
- Modifier une tâche.
- Supprimer une tâche.
- Choisir une date limite et une priorité.
- Filtrer les tâches par statut.

### Gestion des cours
- Afficher la liste des cours.
- Ajouter un nouveau cours.
- Rechercher un cours.
- Consulter les détails du cours.
- Écrire et enregistrer des notes.

### Calendrier
- Sélectionner une date.
- Consulter les tâches associées à cette date.

### Progression
- Afficher le nombre total de tâches.
- Afficher les tâches terminées, en cours et à faire.
- Calculer le pourcentage de progression.

### Sauvegarde locale
Les tâches, les cours et les notes sont enregistrés
localement avec SharedPreferences.

## Technologies utilisées

- Flutter
- Dart
- SharedPreferences
- Visual Studio Code
- Git
- GitHub

## Structure du projet

    lib/
      models/
        task.dart
      screens/
        home_screen.dart
        tasks_screen.dart
        add_task_screen.dart
        courses_screen.dart
        add_course_screen.dart
        course_details_screen.dart
        calendar_screen.dart
        progress_screen.dart
        notes_screen.dart
      services/
        task_service.dart
        course_service.dart
        note_service.dart
      main.dart

## Installation et exécution

Cloner le dépôt GitHub :

    git clone https://github.com/fairouz97/studymate.git

Accéder au projet :

    cd studymate

Installer les dépendances :

    flutter pub get

Lancer l'application :

    flutter run -d edge --web-port=8080

## Vérification du code

    flutter analyze

Résultat : No issues found!

## Limites actuelles

Les compteurs des cours et des examens sur l'accueil
sont statiques. Les données sont sauvegardées localement.

## Auteur

Fairouz Sadoun 

Collège Boréal - Toronto

Technique des systèmes informatiques

Projet final Flutter - 2026
