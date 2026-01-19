# TaskLinker

<p align="center">
  <img src="public/img/logo.png" alt="TaskLinker Logo" width="200"/>
</p>

<p align="center">
  <strong>Application de gestion de projets et de tâches avec système d'authentification sécurisé</strong>
</p>

<p align="center">
  <a href="#-à-propos">À propos</a> •
  <a href="#-fonctionnalités">Fonctionnalités</a> •
  <a href="#-système-dauthentification">Authentification</a> •
  <a href="#️-technologies">Technologies</a> •
  <a href="#-installation">Installation</a> •
  <a href="#-utilisation">Utilisation</a> •
  <a href="#-structure-du-projet">Structure</a>
</p>

---

## 📚 À propos

**TaskLinker** est le **Projet 10** de la formation **OpenClassrooms** - **Concepteur Développeur d'Application PHP/Symfony**.

Ce projet est une évolution du **Projet 8** avec l'ajout d'un **système d'authentification complet et sécurisé**. L'application permet de gérer des projets et des tâches avec différents niveaux d'accès selon les rôles des utilisateurs (Chef de projet / Collaborateur).

### 🎯 Objectifs pédagogiques

- Implémenter un **système d'authentification sécurisé** avec Symfony Security
- Mettre en place un système de **rôles et permissions** (ROLE_ADMIN, ROLE_USER)
- Créer des **Voters** pour gérer les autorisations de manière granulaire
- Implémenter l'**authentification à deux facteurs (2FA)** avec Google Authenticator
- Sécuriser les formulaires avec **validation côté serveur**
- Gérer les **accès aux ressources** selon les permissions utilisateur
- Créer des **pages d'erreur personnalisées** (403, 404)

---

## ✨ Fonctionnalités

### 🔐 Authentification & Sécurité (Nouveau P10)
- ✅ **Inscription** avec validation des données
  - Validation du format email (unique)
  - Mot de passe sécurisé (8 caractères min., majuscule, minuscule, chiffre, caractère spécial)
  - Confirmation du mot de passe
- ✅ **Connexion / Déconnexion** sécurisée
- ✅ **Page de bienvenue** pour les utilisateurs non connectés
- ✅ **Authentification à deux facteurs (2FA)** avec Google Authenticator
- ✅ **Gestion des rôles** :
  - `ROLE_ADMIN` : Chef de projet (accès complet)
  - `ROLE_USER` : Collaborateur (accès limité)
- ✅ **Voter pour les projets** : contrôle d'accès granulaire
- ✅ **Pages d'erreur personnalisées** (403, 404)
- ✅ **Menu utilisateur** avec avatar et initiales

### 👤 Gestion des accès par rôle

| Fonctionnalité | Chef de projet (ADMIN) | Collaborateur (USER) |
|----------------|:----------------------:|:--------------------:|
| Voir tous les projets | ✅ | ❌ |
| Voir ses projets assignés | ✅ | ✅ |
| Créer un projet | ✅ | ❌ |
| Modifier un projet | ✅ | ❌ |
| Archiver un projet | ✅ | ❌ |
| Gérer les employés | ✅ | ❌ |
| Créer/Modifier des tâches | ✅ | ✅ (sur ses projets) |
| Activer le 2FA | ✅ | ✅ |

### 📁 Gestion des Projets
- ✅ Création, modification et suppression de projets
- ✅ Archivage des projets terminés
- ✅ Assignation de membres à un projet
- ✅ Vue détaillée avec les tâches associées
- ✅ **Filtrage des projets selon le rôle** de l'utilisateur

### 📋 Gestion des Tâches
- ✅ Création de tâches liées à un projet
- ✅ Attribution d'une tâche à un employé (membre du projet)
- ✅ Système de statut : **To Do** → **Doing** → **Done**
- ✅ Définition de deadlines
- ✅ Description détaillée des tâches

### 👥 Gestion des Employés
- ✅ Création et modification des profils employés
- ✅ Gestion des statuts employés (CDI, CDD, Freelance, etc.)
- ✅ Attribution des rôles (Chef de projet / Collaborateur)
- ✅ **Accès réservé aux chefs de projet**

---

## 🔐 Système d'authentification

### Architecture de sécurité

```
┌─────────────────────────────────────────────────────────────────┐
│                        SECURITY LAYER                           │
├─────────────────────────────────────────────────────────────────┤
│                                                                 │
│  ┌──────────────┐    ┌──────────────┐    ┌──────────────┐      │
│  │  Firewall    │───>│ Authenticator│───>│   Provider   │      │
│  │    main      │    │  form_login  │    │ app_user_    │      │
│  └──────────────┘    └──────────────┘    │   provider   │      │
│         │                                └──────────────┘      │
│         │                                       │              │
│         v                                       v              │
│  ┌──────────────┐                      ┌──────────────┐        │
│  │  2FA Check   │                      │   Employe    │        │
│  │ (si activé)  │                      │   Entity     │        │
│  └──────────────┘                      └──────────────┘        │
│         │                                                       │
│         v                                                       │
│  ┌──────────────────────────────────────────────────────┐      │
│  │                  ACCESS CONTROL                       │      │
│  ├──────────────────────────────────────────────────────┤      │
│  │  /login, /inscription, /bienvenue → PUBLIC_ACCESS    │      │
│  │  /2fa, /2fa_check → IS_AUTHENTICATED_2FA_IN_PROGRESS │      │
│  │  /employe/* → ROLE_ADMIN                             │      │
│  │  /projet/new, /projet/*/edit → ROLE_ADMIN            │      │
│  │  /* → ROLE_USER                                      │      │
│  └──────────────────────────────────────────────────────┘      │
│         │                                                       │
│         v                                                       │
│  ┌──────────────────────────────────────────────────────┐      │
│  │                   PROJET VOTER                        │      │
│  ├──────────────────────────────────────────────────────┤      │
│  │  PROJET_VIEW   → Admin: ✅ | User: si membre         │      │
│  │  PROJET_EDIT   → Admin: ✅ | User: ❌                │      │
│  │  PROJET_ACCESS → Admin: ✅ | User: si membre         │      │
│  └──────────────────────────────────────────────────────┘      │
│                                                                 │
└─────────────────────────────────────────────────────────────────┘
```

### Processus d'inscription

```
┌─────────────┐     ┌─────────────┐     ┌─────────────┐     ┌─────────────┐
│  Formulaire │────>│  Validation │────>│   Hashage   │────>│  Création   │
│ inscription │     │   données   │     │ mot de passe│     │   compte    │
└─────────────┘     └─────────────┘     └─────────────┘     └─────────────┘
                           │
                    ┌──────┴──────┐
                    │  Règles :   │
                    │ - Email unique
                    │ - MDP 8+ chars
                    │ - Majuscule
                    │ - Minuscule
                    │ - Chiffre
                    │ - Car. spécial
                    └─────────────┘
```

### Processus de connexion avec 2FA

```
┌─────────────┐     ┌─────────────┐     ┌─────────────┐     ┌─────────────┐
│    Login    │────>│  Vérif MDP  │────>│  2FA actif? │────>│   Accueil   │
│   (email +  │     │             │     │             │     │             │
│  password)  │     └─────────────┘     └──────┬──────┘     └─────────────┘
└─────────────┘                                │ OUI
                                               v
                                        ┌─────────────┐
                                        │  Saisie du  │
                                        │  code TOTP  │
                                        │  (6 chiffres)│
                                        └──────┬──────┘
                                               │
                                               v
                                        ┌─────────────┐
                                        │ Vérification│────> Accueil
                                        │  du code    │
                                        └─────────────┘
```

### Configuration 2FA (Google Authenticator)

1. L'utilisateur accède à `/profil/2fa`
2. Un QR Code est généré avec le secret TOTP
3. L'utilisateur scanne le QR Code avec Google Authenticator
4. L'utilisateur entre le code à 6 chiffres pour valider
5. Le 2FA est activé pour les prochaines connexions

---

## 🛠️ Technologies

### Backend
| Technologie | Version | Description |
|-------------|---------|-------------|
| ![PHP](https://img.shields.io/badge/PHP-8.2+-777BB4?logo=php&logoColor=white) | 8.2+ | Langage de programmation |
| ![Symfony](https://img.shields.io/badge/Symfony-7.x-000000?logo=symfony&logoColor=white) | 7.x | Framework PHP |
| ![Doctrine](https://img.shields.io/badge/Doctrine-ORM-FC6A31?logo=doctrine&logoColor=white) | 3.x | ORM pour la base de données |
| ![Twig](https://img.shields.io/badge/Twig-3.x-bacf29?logo=twig&logoColor=white) | 3.x | Moteur de templates |

### Sécurité (Nouveau P10)
| Technologie | Description |
|-------------|-------------|
| ![Symfony Security](https://img.shields.io/badge/Symfony%20Security-000000?logo=symfony&logoColor=white) | Composant de sécurité |
| ![SchebTwoFactorBundle](https://img.shields.io/badge/Scheb%202FA-7.x-green) | Authentification à deux facteurs |
| ![Password Hasher](https://img.shields.io/badge/Password%20Hasher-bcrypt-blue) | Hashage sécurisé des mots de passe |
| ![CSRF Protection](https://img.shields.io/badge/CSRF-Protection-orange) | Protection contre les attaques CSRF |
| ![Voters](https://img.shields.io/badge/Voters-Authorization-purple) | Système d'autorisation granulaire |

### Frontend
| Technologie | Description |
|-------------|-------------|
| ![HTML5](https://img.shields.io/badge/HTML5-E34F26?logo=html5&logoColor=white) | Structure des pages |
| ![CSS3](https://img.shields.io/badge/CSS3-1572B6?logo=css3&logoColor=white) | Styles personnalisés |
| ![JavaScript](https://img.shields.io/badge/JavaScript-F7DF1E?logo=javascript&logoColor=black) | Interactions dynamiques |
| ![Font Awesome](https://img.shields.io/badge/Font%20Awesome-6.x-528DD7?logo=fontawesome&logoColor=white) | Icônes |
| ![Select2](https://img.shields.io/badge/Select2-4.1-5897fb) | Sélecteurs améliorés |

### Base de données
| Technologie | Description |
|-------------|-------------|
| ![MySQL](https://img.shields.io/badge/MySQL-8.0-4479A1?logo=mysql&logoColor=white) | Système de gestion de base de données |

---

## 📦 Installation

### Prérequis

- **PHP** >= 8.2
- **Composer** >= 2.x
- **MySQL** >= 8.0 ou **MariaDB** >= 10.x
- **Symfony CLI** (recommandé)
- **Google Authenticator** (pour le 2FA, sur smartphone)

### Étapes d'installation

#### 1. Cloner le repository

```bash
git clone https://github.com/gregmelo/P10_TaskLinder_auth.git
cd P10_TaskLinder_auth
```

#### 2. Installer les dépendances PHP

```bash
composer install
```

#### 3. Configurer l'environnement

Copier le fichier `.env` et configurer la base de données :

```bash
cp .env .env.local
```

Modifier le fichier `.env.local` avec vos paramètres :

```env
# Mode de l'application (dev ou prod)
APP_ENV=prod

# Base de données
DATABASE_URL="mysql://username:password@127.0.0.1:3306/p10_tasklinder?serverVersion=8.0"
```

#### 4. Créer la base de données

```bash
# Créer la base de données
php bin/console doctrine:database:create

# Mettre à jour le schéma
php bin/console doctrine:schema:update --force
```

#### 5. Charger les données de démonstration

```bash
php bin/console doctrine:fixtures:load
```

**Comptes de test créés par les fixtures :**

| Email | Mot de passe | Rôle | Nom |
|-------|--------------|------|-----|
| `schmeler.freeda@morissette.info` | `Test123!@` | Chef de projet (ADMIN) | Rollin Gottlieb |
| `akeem61@nitzsche.com` | `Test123!@` | Chef de projet (ADMIN) | Juston Rogahn |
| `laurie02@lang.com` | `Test123!@` | Chef de projet (ADMIN) | Lorenza Altenwerth |
| `lillie59@gorczany.com` | `Test123!@` | Collaborateur (USER) | Flavio Rogahn |
| `lamar18@wiza.info` | `Test123!@` | Collaborateur (USER) | Shaylee Wisoky |
| `ohara.brad@glover.net` | `Test123!@` | Collaborateur (USER) | Arvel McCullough |
| `brown.vincent@halvorson.org` | `Test123!@` | Collaborateur (USER) | Solon Runolfsdottir |
| `brando06@ryan.com` | `Test123!@` | Collaborateur (USER) | D'angelo Padberg |
| `zetta.conroy@lockman.org` | `Test123!@` | Collaborateur (USER) | Rudolph Steuber |
| `nmorissette@gmail.com` | `Test123!@` | Collaborateur (USER) | Kattie Fay |
| `uanderson@yahoo.com` | `Test123!@` | Collaborateur (USER) | Einar Huels |
| `lawson.upton@pfeffer.com` | `Test123!@` | Collaborateur (USER) | Einar Schuppe |
| `considine.jerrold@gmail.com` | `Test123!@` | Collaborateur (USER) | Davon Lynch |
| `koby07@gmail.com` | `Test123!@` | Collaborateur (USER) | Emanuel Dibbert |
| `chackett@hotmail.com` | `Test123!@` | Collaborateur (USER) | Cheyenne Hand |

> **Note :** Tous les mots de passe sont `Test123!@` (respecte les règles de sécurité : 8 caractères, majuscule, minuscule, chiffre, caractère spécial)

#### 6. Vider le cache

```bash
php bin/console cache:clear
```

#### 7. Lancer le serveur de développement

```bash
symfony server:start
```

L'application est maintenant accessible à l'adresse : **http://127.0.0.1:8000**

---

## 🚀 Utilisation

### Accès à l'application

1. Accédez à `http://127.0.0.1:8000`
2. Vous serez redirigé vers la **page de bienvenue**
3. **Connectez-vous** avec un compte existant ou **inscrivez-vous**

### Navigation principale

| Section | URL | Accès | Description |
|---------|-----|-------|-------------|
| 🏠 Bienvenue | `/bienvenue` | Public | Page d'accueil (non connecté) |
| 🔑 Connexion | `/login` | Public | Formulaire de connexion |
| 📝 Inscription | `/inscription` | Public | Formulaire d'inscription |
| 🏠 Accueil | `/` | Connecté | Tableau de bord des projets |
| 👥 Équipe | `/employe` | ADMIN | Gestion des employés |
| ➕ Nouveau Projet | `/projet/new` | ADMIN | Créer un projet |
| 📁 Projet | `/projet/{id}` | Membre | Voir un projet |
| ✏️ Éditer Projet | `/projet/{id}/edit` | ADMIN | Modifier un projet |
| 🔐 Configuration 2FA | `/profil/2fa` | Connecté | Activer/désactiver le 2FA |

### Activer l'authentification à deux facteurs

1. Connectez-vous à votre compte
2. Cliquez sur votre **avatar** (en haut à droite)
3. Sélectionnez **"Double authentification"**
4. **Scannez le QR Code** avec Google Authenticator
5. **Entrez le code à 6 chiffres** pour activer
6. Lors de vos prochaines connexions, un code vous sera demandé

---

## 📂 Structure du projet

```
P10_TaskLinder_auth/
│
├── 📁 config/
│   ├── packages/
│   │   ├── security.yaml          # Configuration sécurité et firewall
│   │   ├── scheb_2fa.yaml         # Configuration 2FA
│   │   └── ...
│   └── routes/
│       ├── scheb_2fa.yaml         # Routes 2FA
│       └── ...
│
├── 📁 public/
│   ├── css/style.css              # Styles (incluant auth & erreurs)
│   └── img/
│
├── 📁 src/
│   ├── Controller/
│   │   ├── HomeController.php     # Accueil (filtrage par rôle)
│   │   ├── ProjetController.php   # Projets (avec Voter)
│   │   ├── TacheController.php    # Tâches (avec Voter)
│   │   ├── EmployeController.php  # Employés (ADMIN only)
│   │   ├── SecurityController.php # Login, Logout, Bienvenue
│   │   ├── RegistrationController.php # Inscription
│   │   └── TwoFactorController.php    # Configuration 2FA
│   │
│   ├── Entity/
│   │   ├── Employe.php            # Utilisateur (UserInterface + 2FA)
│   │   ├── Projet.php
│   │   ├── Tache.php
│   │   ├── StatutEmploye.php
│   │   └── StatusEnum.php
│   │
│   ├── Form/
│   │   ├── RegistrationFormType.php   # Formulaire inscription
│   │   ├── EmployeType.php            # Formulaire employé (avec rôles)
│   │   └── ...
│   │
│   ├── Repository/
│   │   ├── ProjetRepository.php   # Méthode findAccessibleByUser()
│   │   └── ...
│   │
│   ├── Security/
│   │   └── Voter/
│   │       └── ProjetVoter.php    # Autorisations projets
│   │
│   ├── DataFixtures/
│   │   └── AppFixtures.php        # Fixtures avec hash password
│   │
│   └── Factory/
│       └── EmployeFactory.php     # Factory avec password hasher
│
├── 📁 templates/
│   ├── base.html.twig             # Template de base (menu utilisateur)
│   │
│   ├── auth/
│   │   ├── base-logout.html.twig  # Base pour pages auth
│   │   ├── login.html.twig        # Page de connexion
│   │   ├── index.html.twig        # Page d'inscription
│   │   └── bienvenue.html.twig    # Page de bienvenue
│   │
│   ├── two_factor/
│   │   ├── setup.html.twig        # Configuration 2FA (QR Code)
│   │   └── enabled.html.twig      # 2FA activé
│   │
│   ├── bundles/
│   │   ├── TwigBundle/Exception/
│   │   │   ├── error403.html.twig # Page erreur 403
│   │   │   └── error404.html.twig # Page erreur 404
│   │   └── SchebTwoFactorBundle/
│   │       └── Authentication/
│   │           └── form.html.twig # Formulaire saisie code 2FA
│   │
│   ├── components/
│   │   ├── _header.html.twig
│   │   └── _nav.html.twig         # Navigation (avec condition rôle)
│   │
│   └── ... (autres templates)
│
└── 📄 README.md
```

---

## 🗄️ Modèle de données

### Entité Employe (Utilisateur)

```php
class Employe implements UserInterface, PasswordAuthenticatedUserInterface, TwoFactorInterface
{
    private ?int $id;
    private ?string $prenom;
    private ?string $nom;
    private ?string $email;           // Identifiant unique
    private ?string $password;        // Hashé avec bcrypt
    private array $roles;             // ['ROLE_USER'] ou ['ROLE_ADMIN']
    private ?string $totpSecret;      // Secret pour 2FA
    private bool $isTotpEnabled;      // 2FA activé ou non
    private ?StatutEmploye $statut;
    private ?\DateTime $dateEntree;
    // ... relations
}
```

### Diagramme des entités

```
┌─────────────────────┐       ┌─────────────────┐       ┌─────────────────────┐
│      Employe        │       │      Tache      │       │       Projet        │
│  (UserInterface)    │       ├─────────────────┤       ├─────────────────────┤
├─────────────────────┤       │ id              │       │ id                  │
│ id                  │       │ titre           │       │ titre               │
│ prenom              │       │ description     │       │ estArchive          │
│ nom                 │>──────│ deadline        │──────<│                     │
│ email (unique)      │ N   1 │ statut (Enum)   │ N   1 │                     │
│ password (hash)     │       └─────────────────┘       │                     │
│ roles[]             │                                 │                     │
│ totpSecret          │                                 │                     │
│ isTotpEnabled       │                                 │                     │
└─────────┬───────────┘                                 └──────────┬──────────┘
          │                                                        │
          │ N                                                      │ N
          │                      M:N (membres)                     │
          └────────────────────────────────────────────────────────┘
```

---

## 🔧 Configuration de la sécurité

### Fichier `config/packages/security.yaml`

```yaml
security:
    password_hashers:
        Symfony\Component\Security\Core\User\PasswordAuthenticatedUserInterface: 'auto'

    providers:
        app_user_provider:
            entity:
                class: App\Entity\Employe
                property: email

    firewalls:
        main:
            lazy: true
            provider: app_user_provider
            form_login:
                login_path: app_welcome
                check_path: app_login
                enable_csrf: true
                default_target_path: app_home
            logout:
                path: app_logout
                target: app_welcome
            two_factor:
                auth_form_path: 2fa_login
                check_path: 2fa_login_check

    access_control:
        - { path: ^/login, roles: PUBLIC_ACCESS }
        - { path: ^/logout, roles: PUBLIC_ACCESS }
        - { path: ^/inscription, roles: PUBLIC_ACCESS }
        - { path: ^/bienvenue, roles: PUBLIC_ACCESS }
        - { path: ^/2fa, roles: IS_AUTHENTICATED_2FA_IN_PROGRESS }
        - { path: ^/employe, roles: ROLE_ADMIN }
        - { path: ^/projet/new, roles: ROLE_ADMIN }
        - { path: ^/projet/\d+/edit, roles: ROLE_ADMIN }
        - { path: ^/, roles: ROLE_USER }
```

---

## 📝 Commandes utiles

```bash
# Vider le cache
php bin/console cache:clear

# Mettre à jour la base de données
php bin/console doctrine:schema:update --force

# Charger les fixtures
php bin/console doctrine:fixtures:load

# Lister les routes
php bin/console debug:router

# Vérifier la configuration de sécurité
php bin/console debug:config security

# Hasher un mot de passe
php bin/console security:hash-password

# Créer un Voter
php bin/console make:voter
```

---

## 🧪 Tests

### Scénarios de test recommandés

1. **Inscription**
   - ✅ Inscription avec données valides
   - ❌ Inscription avec email existant
   - ❌ Inscription avec mot de passe faible

2. **Connexion**
   - ✅ Connexion avec identifiants valides
   - ❌ Connexion avec mot de passe incorrect
   - ✅ Connexion avec 2FA activé

3. **Accès aux ressources**
   - ✅ Admin accède à tous les projets
   - ✅ Collaborateur accède uniquement à ses projets
   - ❌ Collaborateur tente d'accéder à un projet non assigné (403)
   - ❌ Collaborateur tente de créer un projet (403)

4. **2FA**
   - ✅ Activation du 2FA
   - ✅ Connexion avec code valide
   - ❌ Connexion avec code invalide
   - ✅ Désactivation du 2FA

---

## 👨‍💻 Auteur

**Véricel Grégory**

- Formation : OpenClassrooms - Concepteur Développeur d'Application PHP/Symfony
- Projet : P10 - TaskLinker (Authentification)

---

## 📄 Licence

Ce projet est développé dans le cadre de la formation OpenClassrooms. Tous droits réservés.

---

<p align="center">
  <img src="public/img/logo.png" alt="TaskLinker" width="100"/>
  <br>
  <em>TaskLinker - Gérez vos projets en toute sécurité</em>
</p>
