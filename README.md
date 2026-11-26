# Lab Linux Security – Exercice 1.2

## Objectif

Mettre en place un environnement Linux isolé permettant de pratiquer
l'administration système et les bases de la sécurité Linux.

## Architecture

- Système hôte : Ubuntu 22.04 LTS
- Environnement de laboratoire : Kali Linux
- Conteneurisation : Docker
- Utilisateur dédié : labuser
- Shell : Bash

## Organisation

- scripts/ : scripts utilisés dans le laboratoire
- rapports/ : rapports et comptes rendus des exercices

## Sécurité

- Utilisation d'un utilisateur non privilégié
- Environnement isolé dans un conteneur
- Séparation entre l'environnement hôte et le laboratoire
- Exercices orientés administration système et sécurité défensive

## État du projet

- [x] Structure des dossiers créée
- [x] Dockerfile créé
- [x] Documentation initiale
- [ ] Construction de l'image Docker
- [ ] Démarrage du laboratoire
- [ ] Réalisation des exercices
- [ ] Rédaction des rapports

La construction de l'image est temporairement reportée en raison
d'un problème de configuration du proxy Docker.
Les services DevSecOps déjà présents sur la machine sont préservés.

## Environnement

Ce laboratoire est destiné à l'apprentissage de Linux, à l'administration
système, à la gestion des permissions et aux pratiques de sécurité défensive.
## Exercice 1 - Audit système Linux

### Script réalisé

- Script : `scripts/audit_linux.sh`
- Permissions : `750`
- Fonction : collecte d'informations système et génération automatique d'un rapport.

### Informations collectées

- Version de Linux et noyau
- Distribution
- Utilisateur et groupes
- Utilisation du disque
- Utilisation de la mémoire
- Permissions de certains dossiers système

### Détection automatique

Le script détecte les partitions dont l'utilisation atteint ou dépasse 80 %.

### Résultats du test

- `/dev/sdb1` : 91 %
- `/dev/sda4` : 84 %
- `/dev/sda5` : 97 %

Trois partitions ont déclenché une alerte.

### Rapports générés

Les rapports sont enregistrés automatiquement dans `rapports/`
avec une date et une heure dans leur nom.

### Validation

- [x] Script créé
- [x] Permissions sécurisées
- [x] Première exécution réussie
- [x] Rapport généré
- [x] Détection automatique des partitions à surveiller
- [x] Résultats documentés
## Exercice 2 — Audit des comptes et permissions

### Objectif
Vérifier les utilisateurs et groupes locaux ainsi que les permissions des fichiers de configuration des comptes Linux.

### Script utilisé
- `scripts/audit_comptes.sh`

### Contrôles effectués
- Identification de l'utilisateur courant.
- Vérification de l'UID, du GID et des groupes.
- Inventaire des utilisateurs locaux.
- Inventaire des groupes locaux.
- Vérification des permissions des fichiers :
  - `/etc/passwd`
  - `/etc/group`
  - `/etc/shadow`
  - `/etc/gshadow`

### Résultats
Les permissions observées sont :

| Fichier | Permissions | Propriétaire | Groupe |
|---|---|---|---|
| `/etc/passwd` | 644 | root | root |
| `/etc/group` | 644 | root | root |
| `/etc/shadow` | 640 | root | shadow |
| `/etc/gshadow` | 640 | root | shadow |

Les permissions des fichiers sensibles `/etc/shadow` et `/etc/gshadow` limitent leur accès au propriétaire et au groupe autorisé.

### Sécurité
L'audit est réalisé en lecture seule. Le script ne modifie aucun utilisateur, groupe ou fichier système. Les rapports générés localement sont exclus du dépôt Git par `.gitignore`.

### État
- [x] Script créé
- [x] Permissions du script configurées
- [x] Syntaxe Bash vérifiée
- [x] Audit exécuté
- [x] Rapport généré
- [x] Rapport ignoré par Git
## Exercice 3 — Audit réseau Linux

### Objectif

Automatiser la collecte des informations réseau de la machine Linux afin d'observer les interfaces réseau, la table de routage et les sockets TCP/UDP.

### Script utilisé

`scripts/audit_reseau.sh`

### Informations collectées

- Interfaces réseau et adresses IP avec `ip -br addr`
- Table de routage avec `ip route`
- Sockets TCP et UDP avec `ss -tuln`
- Date et heure de l'audit
- Génération automatique d'un rapport horodaté

### Résultats

L'audit a permis d'identifier :

- L'interface Wi-Fi active.
- L'interface Ethernet inactive.
- Les interfaces virtuelles créées par Docker.
- Les réseaux Docker configurés sur la machine.
- La passerelle par défaut.
- Les ports TCP et UDP en écoute.

### Sécurité

Cet audit est réalisé en lecture seule. Il ne modifie aucune configuration réseau ni aucun service.

Les rapports contenant les informations locales de la machine sont conservés localement et exclus du dépôt Git grâce au fichier `.gitignore`.

### État

Exercice terminé et script testé avec succès.
## Conteneurisation du laboratoire

### Dockerfile

Le Dockerfile permet de préparer un environnement Kali Linux dédié aux exercices de sécurité.

Il prévoit :

- Kali Linux Rolling comme image de base.
- La mise à jour des paquets.
- La création d'un utilisateur non privilégié `labuser`.
- La création de l'espace de travail.
- L'intégration des trois scripts d'audit.
- L'attribution des permissions nécessaires.
- L'utilisation de Bash comme terminal.

### Docker Compose

Le fichier `compose.yaml` permet de décrire le lancement du laboratoire.

Mesures de sécurité configurées :

- Utilisation d'un utilisateur non privilégié.
- Suppression des capacités Linux supplémentaires (`cap_drop: ALL`).
- Protection `no-new-privileges`.
- Aucun redémarrage automatique.
- Montage du dossier local `rapports` pour conserver les résultats.

### Validation

La configuration Compose a été vérifiée avec :

`docker compose config`

La validation a réussi.

### État du déploiement

La configuration est prête, mais la construction de l'image Kali et le démarrage du conteneur sont en attente de résolution du proxy Docker.

Aucun conteneur DevSecOps existant n'a été modifié.
