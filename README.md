[README.md](https://github.com/user-attachments/files/35462043/README.md)
# Lab Linux Security – Exercice 1.2

## Objectif

Mettre en place un environnement Linux isolé permettant de pratiquer
l'administration système, la gestion des comptes, les permissions
et les bases de la sécurité réseau.

## Architecture

- Système hôte : Ubuntu 22.04 LTS
- Environnement de laboratoire : Kali Linux Rolling
- Conteneurisation : Docker
- Utilisateur dédié : labuser
- Shell : Bash
- Isolation : conteneur Docker

## Organisation

- `Dockerfile` : construction de l'image du laboratoire
- `compose.yaml` : configuration du conteneur
- `scripts/` : scripts utilisés dans les audits
- `rapports/` : rapports générés par les audits
- `README.md` : documentation du laboratoire

## Sécurité

- Utilisation d'un utilisateur non privilégié
- Environnement isolé dans un conteneur Docker
- Suppression des capacités Linux supplémentaires (`cap_drop: ALL`)
- Protection `no-new-privileges`
- Séparation entre l'environnement hôte et le laboratoire
- Exercices orientés administration système et sécurité défensive
- Audits réalisés en lecture seule

## Environnement

Ce laboratoire est destiné à l'apprentissage de Linux, à l'administration
système, à la gestion des permissions et aux pratiques de sécurité défensive.

L'environnement Kali Linux est exécuté dans un conteneur Docker afin
de limiter son impact sur le système hôte Ubuntu.

## État du projet

- [x] Structure des dossiers créée
- [x] Dockerfile créé
- [x] Documentation initiale
- [x] Construction de l'image Docker
- [x] Démarrage du laboratoire
- [x] Création de l'utilisateur non privilégié
- [x] Réalisation des trois audits
- [x] Génération des rapports
- [x] Tests des scripts dans Kali Linux
- [ ] Finalisation et validation Git de la documentation

## Exercice 1 – Audit système Linux

### Script utilisé

- Script : `scripts/audit_linux.sh`
- Permissions : `750`
- Fonction : collecte d'informations système et génération automatique
  d'un rapport horodaté.

### Informations collectées

- Version de Linux et du noyau
- Distribution
- Utilisateur courant et groupes
- Utilisation du disque
- Utilisation de la mémoire
- Permissions de certains dossiers système

### Détection automatique

Le script détecte les partitions dont l'utilisation atteint ou dépasse
80 %.

### Sécurité

L'audit est réalisé en lecture seule. Le script ne modifie aucune
configuration du système.

### Résultats

L'audit a été exécuté avec succès dans le conteneur Kali Linux.

Les informations recueillies incluent notamment :

- Distribution : Kali Linux Rolling
- Utilisateur courant : `labuser`
- Espace disque et utilisation
- Mémoire et swap visibles depuis l'environnement Docker
- Permissions de dossiers système

Le conteneur partage le noyau de l'hôte Linux. Certaines informations
sur les ressources peuvent donc refléter les ressources de la machine hôte
en l'absence de limites spécifiques configurées pour le conteneur.

### État

- [x] Script créé
- [x] Permissions sécurisées
- [x] Exécution réussie dans Kali
- [x] Rapport généré
- [x] Résultats vérifiés

## Exercice 2 – Audit des comptes et permissions

### Objectif

Vérifier les utilisateurs et groupes locaux ainsi que les permissions
des fichiers de configuration des comptes Linux.

### Script utilisé

- `scripts/audit_comptes.sh`

### Contrôles effectués

- Identification de l'utilisateur courant
- Vérification de l'UID, du GID et des groupes
- Inventaire des utilisateurs locaux
- Inventaire des groupes locaux
- Vérification des permissions des fichiers :
  - `/etc/passwd`
  - `/etc/group`
  - `/etc/shadow`
  - `/etc/gshadow`

### Résultats

Les permissions observées dans le conteneur sont :

| Fichier | Permissions | Propriétaire | Groupe |
|---|---|---|---|
| `/etc/passwd` | 644 | root | root |
| `/etc/group` | 644 | root | root |
| `/etc/shadow` | 640 | root | shadow |
| `/etc/gshadow` | 640 | root | shadow |

Les permissions des fichiers sensibles `/etc/shadow` et `/etc/gshadow`
limitent leur accès au propriétaire et au groupe autorisé.

L'utilisateur `labuser` est un utilisateur non privilégié et ne possède
pas les droits sudo dans le conteneur.

### Sécurité

L'audit est réalisé en lecture seule. Le script ne modifie aucun utilisateur,
groupe ou fichier système.

Les rapports générés localement sont exclus du dépôt Git par `.gitignore`.

### État

- [x] Script créé
- [x] Permissions du script configurées
- [x] Syntaxe Bash vérifiée
- [x] Audit exécuté dans Kali
- [x] Rapport généré
- [x] Rapport ignoré par Git

## Exercice 3 – Audit réseau Linux

### Objectif

Automatiser la collecte des informations réseau de la machine Linux
afin d'observer les interfaces réseau, la table de routage
et les sockets TCP/UDP.

### Script utilisé

- `scripts/audit_reseau.sh`

### Informations collectées

- Interfaces réseau et adresses IP avec `ip -br addr`
- Table de routage avec `ip route`
- Sockets TCP et UDP avec `ss -tuln`
- Date et heure de l'audit
- Génération automatique d'un rapport horodaté

### Résultats

L'audit réseau a été exécuté avec succès dans le conteneur Kali.

Les résultats observés :

- Interface locale `lo`
- Interface `eth0` active
- Adresse IP du conteneur : `172.20.0.2/16`
- Passerelle Docker : `172.20.0.1`
- Réseau Docker : `172.20.0.0/16`
- Sockets TCP et UDP visibles dans le conteneur
- DNS interne Docker accessible sur `127.0.0.11`

Ces résultats correspondent à l'environnement réseau isolé du conteneur.
Ils ne représentent pas directement l'ensemble des interfaces réseau
de l'hôte Ubuntu.

### Sécurité

Cet audit est réalisé en lecture seule. Il ne modifie aucune configuration
réseau ni aucun service.

Les rapports contenant des informations locales sont conservés localement
et exclus du dépôt Git grâce au fichier `.gitignore`.

### État

- [x] Script créé
- [x] Syntaxe Bash vérifiée
- [x] Audit exécuté dans Kali
- [x] Interfaces réseau observées
- [x] Table de routage vérifiée
- [x] Sockets TCP/UDP affichés
- [x] Rapport généré

## Conteneurisation du laboratoire

### Dockerfile

Le Dockerfile permet de préparer un environnement Kali Linux dédié
aux exercices de sécurité.

Il prévoit :

- Kali Linux Rolling comme image de base
- Mise à jour des paquets
- Installation des certificats CA
- Installation de `iproute2` pour les outils réseau
- Installation de `procps` pour les outils système
- Création d'un utilisateur non privilégié `labuser`
- Création de l'espace de travail
- Intégration des trois scripts d'audit
- Attribution des permissions nécessaires
- Utilisation de Bash comme terminal

### Docker Compose

Le fichier `compose.yaml` permet de décrire le lancement du laboratoire.

Mesures de sécurité configurées :

- Utilisateur non privilégié
- Suppression des capacités Linux supplémentaires (`cap_drop: ALL`)
- Protection `no-new-privileges`
- Aucun redémarrage automatique
- Montage du dossier local `rapports` pour conserver les résultats
- Terminal interactif

Les paramètres du proxy sont transmis à la phase de construction
de l'image afin de permettre le téléchargement des paquets.

### Validation

- [x] Configuration Docker Compose vérifiée
- [x] Image Docker construite avec succès
- [x] Conteneur démarré
- [x] Conteneur vérifié comme actif
- [x] Accès au terminal Kali confirmé
- [x] Outils d'audit disponibles
- [x] Trois scripts exécutés avec succès

### État du déploiement

Le laboratoire Kali Linux est opérationnel.

Le conteneur `linux-security-lab` est utilisé pour les exercices
d'administration système et de sécurité Linux.

Les services DevSecOps déjà présents sur la machine hôte
sont préservés et n'ont pas été modifiés dans le cadre de cet exercice.

## Conclusion

L'exercice 1.2 a permis de mettre en place un laboratoire Linux isolé
avec Docker et Kali Linux.

Trois scripts Bash ont été développés et testés :

1. Audit système Linux
2. Audit des comptes et permissions
3. Audit réseau Linux

Les audits permettent de collecter des informations utiles à l'analyse
de la configuration système et à la compréhension des bases de la sécurité
Linux.

Le laboratoire est désormais prêt pour la poursuite des exercices
du premier pilier.
