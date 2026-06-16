# Application de Gestion des Notes Universitaires

Application web enterprise développée avec Jakarta EE 11
dans le cadre du Master M2I à l'Université Mohammed Premier d'Oujda.

## Technologies utilisées
- Jakarta EE 11 (EJB, JPA, Servlets, JSP)
- WildFly 38
- MySQL / WampServer
- Bootstrap 5
- iText7 (génération PDF)
- JAX-RS (services web REST)

## Fonctionnalités

### Espace Administrateur
- CRUD Professeurs, Étudiants, Matières
- Tableau de bord avec statistiques
- Export PDF et CSV
- Consultation groupes TP via REST API

### Espace Professeur
- Dashboard personnalisé
- Saisie des notes par matière assignée
- Ajout / Modification / Suppression notes

### Espace Étudiant
- Consultation bulletin de notes par semestre
- Moyenne calculée quand toutes les notes sont saisies
- Téléchargement bulletin PDF avec mention

## Sécurité
- Authentification avec hachage SHA-256
- Filtre AuthFilter pour protéger les URLs
- Gestion des rôles Admin / Professeur / Étudiant

## Prérequis
- JDK 21
- WildFly 38
- MySQL / WampServer
- NetBeans 23

## Installation
1. Cloner le repository
2. Démarrer WampServer
3. Importer la base de données MySQL
4. Déployer sur WildFly
5. Accéder à http://localhost:8080/gestion-notes-universitaires

## Auteurs
- Soukaina El Garni
- Imane Batrie

## Université Mohammed Premier — Oujda, Maroc
## Année universitaire 2025/2026
