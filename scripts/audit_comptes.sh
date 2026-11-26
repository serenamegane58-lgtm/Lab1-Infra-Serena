#!/usr/bin/env bash

# ==========================================
# Linux Security Lab - Audit comptes
# Exercice 1.2 - Exercice 2
# ==========================================

set -u

LAB_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

mkdir -p "$LAB_DIR/rapports"

DATE="$(date '+%Y-%m-%d_%H-%M-%S')"
RAPPORT="$LAB_DIR/rapports/audit_comptes_$DATE.txt"

exec > >(tee "$RAPPORT") 2>&1

echo "=========================================="
echo "       AUDIT DES COMPTES LINUX"
echo "=========================================="
echo "Date : $(date)"
echo

echo "----- UTILISATEUR ACTUEL -----"
whoami
id
echo

echo "----- UTILISATEURS LOCAUX -----"
cut -d: -f1,3,4,7 /etc/passwd
echo

echo "----- GROUPES LOCAUX -----"
cut -d: -f1,3 /etc/group
echo

echo "----- PERMISSIONS DES FICHIERS DE COMPTES -----"
ls -l /etc/passwd /etc/group /etc/shadow /etc/gshadow
echo

echo "----- FIN DE L'AUDIT -----"
echo "Rapport sauvegarde dans : $RAPPORT"
