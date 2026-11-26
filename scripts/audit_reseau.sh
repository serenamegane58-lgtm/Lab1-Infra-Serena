#!/usr/bin/env bash

# ==========================================
# Linux Security Lab - Audit réseau
# Exercice 1.2 - Exercice 3
# ==========================================

set -u

# Récupération du dossier du laboratoire
LAB_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

# Création du dossier des rapports
mkdir -p "$LAB_DIR/rapports"

# Nom du rapport avec date et heure
DATE="$(date '+%Y-%m-%d_%H-%M-%S')"
RAPPORT="$LAB_DIR/rapports/audit_reseau_$DATE.txt"

# Enregistrement de la sortie dans le rapport
exec > >(tee "$RAPPORT") 2>&1

echo "=========================================="
echo "         AUDIT RESEAU LINUX"
echo "=========================================="
echo "Date : $(date)"
echo

echo "----- INTERFACES RESEAU -----"
ip -br addr
echo

echo "----- TABLE DE ROUTAGE -----"
ip route
echo

echo "----- SOCKETS TCP ET UDP -----"
ss -tuln
echo

echo "----- FIN DE L'AUDIT -----"
echo "Rapport sauvegarde dans : $RAPPORT"
