# Exercice 1.1 — Audit de sécurité Linux

## 1. Présentation

Ce projet consiste à automatiser un audit de sécurité élémentaire sur un système Linux à l'aide d'un script Bash.

L'objectif est de contrôler certains éléments importants du système afin d'obtenir une première vue de sa configuration de sécurité.

## 2. Objectifs

Le script permet de :

- Identifier les utilisateurs disposant des privilèges sudo.
- Recenser les ports réseau en écoute.
- Rechercher les tentatives de connexion SSH échouées.
- Générer automatiquement un rapport d'audit horodaté.

## 3. Environnement technique

- Système d'exploitation : Ubuntu 22.04
- Langage : Bash
- Outils : getent, ss, grep, date, tee
- Éditeur : Nano

## 4. Structure du projet

```text
exercice-1.1/
├── audit_securite.sh
├── README.md
└── rapports/
    └── audit_YYYY-MM-DD_HH-MM-SS.txt
```

## 5. Exécution

Pour lancer l'audit :

```bash
./audit_securite.sh
```

Le script affiche les résultats dans le terminal et crée automatiquement un rapport dans le dossier `rapports/`.

## 6. Résultats attendus

Le rapport contient trois catégories de vérifications :

1. Les utilisateurs ayant les privilèges sudo.
2. Les ports réseau en écoute.
3. Les tentatives de connexion SSH échouées.

## 7. Conclusion

Cet exercice a permis de mettre en pratique l'administration Linux, l'utilisation des commandes système et l'automatisation de contrôles de sécurité avec Bash.
