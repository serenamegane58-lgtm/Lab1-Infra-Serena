#!/usr/bin/env bash

# ==========================================
# Linux Security Lab - Audit système
# Exercice 1.2
# ==========================================

set -u

# Récupération du dossier du projet
LAB_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

# Création du dossier des rapports
mkdir -p "$LAB_DIR/rapports"

# Nom du rapport avec date et heure
DATE="$(date '+%Y-%m-%d_%H-%M-%S')"
RAPPORT="$LAB_DIR/rapports/audit_linux_$DATE.txt"

# Enregistrement de la sortie dans le rapport
exec > >(tee "$RAPPORT") 2>&1

echo "=========================================="
echo "       AUDIT DE SECURITE LINUX"
echo "=========================================="
echo "Date : $(date)"
echo

echo "----- SYSTEME -----"
uname -a
echo

echo "----- DISTRIBUTION -----"
if [ -f /etc/os-release ]; then
    cat /etc/os-release
fi
echo

echo "----- UTILISATEUR -----"
whoami
id
echo

echo "----- ESPACE DISQUE -----"
df -h
echo

echo "----- MEMOIRE -----"
free -h
echo

echo "----- PERMISSIONS DES DOSSIERS -----"
ls -ld /tmp /home /etc
echo
echo "----- ALERTES ESPACE DISQUE -----"

df -P -x tmpfs -x devtmpfs | awk '
NR > 1 {
    usage = $5
    gsub("%", "", usage)

    if (usage >= 80) {
        printf "ALERTE : %s utilise %s%% de son espace disque\n", $1, usage
    }
}
'

echo
echo "----- FIN DE L'AUDIT -----"
echo "Rapport sauvegarde dans : $RAPPORT"
