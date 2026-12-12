Mini-projet DevOps — Annuaire de contacts
1. Présentation du projet
Ce projet consiste à industrialiser le cycle de vie d'une application web de gestion de contacts développée avec Flask.
L'objectif est d'automatiser la construction de l'image Docker, l'exécution des tests et le déploiement de l'application à l'aide de GitHub Actions.
L'application permet de consulter, d'ajouter et de supprimer des contacts. Les données sont stockées dans un fichier CSV.
2. Technologies utilisées
Python 3.12
Flask
Pytest
Docker
Docker Compose
Git et GitHub
GitHub Actions
GitHub Container Registry (GHCR)
3. Architecture du projet
mini-projet-devops/
│
├── app.py
├── contacts.csv
├── requirements.txt
├── test_app.py
├── Dockerfile
├── compose.yaml
├── .dockerignore
├── .gitignore
└── .github/
    └── workflows/
        └── ci-cd.yml
4. Exécution de l'application
Prérequis
Python 3.12
Docker Desktop
Git
Lancement avec Docker
Créer le volume Docker :
docker volume create contacts_data
Construire et démarrer l'application :
docker compose up -d --build
Accéder à l'application dans le navigateur :
http://localhost:5000
Vérifier le conteneur :
docker compose ps
Consulter les logs :
docker compose logs
Arrêter l'application
docker compose down
Le volume contacts_data est conservé afin de préserver les données.
5. Exécution des tests
Installer les dépendances :
pip install -r requirements.txt
Lancer les tests :
pytest -v
Les tests vérifient notamment :
L'affichage de la liste des contacts.
L'ajout d'un contact.
La validation des données saisies.
La suppression d'un contact.
6. Pipeline CI/CD avec GitHub Actions
Le pipeline est défini dans :
.github/workflows/ci-cd.yml
Il se déclenche automatiquement lorsqu'un changement est envoyé sur la branche main.
Il comporte trois étapes successives :
Build — Construction
Récupération du code source.
Construction de l'image Docker.
Publication de l'image sur GitHub Container Registry.
Test — Tests automatisés
Installation de Python et des dépendances.
Exécution des tests avec Pytest.
Vérification du fonctionnement de l'application.
Deploy — Déploiement et vérification
Connexion au registre GHCR.
Téléchargement de l'image Docker.
Création d'un volume persistant.
Démarrage du conteneur.
Vérification de l'accès à l'application sur le port 5000.
Vérification de la conservation des données après redémarrage du conteneur.
Remarque : le déploiement de cette étape est réalisé sur le runner temporaire de GitHub Actions pour vérifier le fonctionnement du conteneur et la persistance des données. Il ne s'agit pas d'un hébergement permanent de l'application.
7. Image Docker publiée
L'image Docker est publiée sur GitHub Container Registry :
ghcr.io/nezha-mld/mini-projet-devops:latest
Pour télécharger l'image :
docker pull ghcr.io/nezha-mld/mini-projet-devops:latest
8. Difficultés rencontrées et solutions
Difficultés
Solutions
Configuration du Dockerfile
Utilisation d'une image Python officielle et installation des dépendances
Conservation des données CSV
Utilisation d'un volume Docker persistant
Configuration du port
Utilisation du port 5000
Exécution des tests
Utilisation de Pytest
Automatisation du pipeline
Création du workflow GitHub Actions
Publication de l'image
Configuration de GHCR avec GITHUB_TOKEN
Différences de fins de ligne sous Windows
Vérification de la configuration Git
9. Résultats obtenus
Le projet permet de :
Construire automatiquement une image Docker.
Exécuter les tests automatiquement.
Publier l'image sur GHCR.
Démarrer l'application dans un conteneur.
Vérifier la persistance des données après redémarrage.
Automatiser les étapes principales avec GitHub Actions.
Les trois étapes Build, Test et Deploy ont été exécutées avec succès.
10. Informations sur le projet

Dépôt GitHub : [mini-projet-devops.](https://github.com/Nezha-mld/mini-projet-devops.)

Image Docker : 
ghcr.io/nezha-mld/mini-projet-devops:latest

## 11. Captures d'écran du projet

### 1. Application Flask
![Application](captures/01-application.png)

### 2. Conteneur Docker
![Docker](captures/02-docker.png)

### 3. Tests Pytest
![Tests Pytest](captures/03-pytest.png)

### 4. Pipeline GitHub Actions
![Pipeline CI/CD](captures/04-pipeline.png)

### 5. Publication de l'image sur GHCR
![Image GHCR](captures/05-ghcr.png)

### 6. Persistance des données
![Persistance](captures/06-persistance.png)

Membres du groupe :
- Miloudi Nezha
- Dalla Nour EL houda Hadjer
- Ghalem Serine

Année universitaire : 2026–2027