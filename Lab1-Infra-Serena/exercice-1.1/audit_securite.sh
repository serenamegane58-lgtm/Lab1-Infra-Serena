#!/bin/bash

# ==========================================
# SCRIPT : Audit de sécurité Linux
# PROJET : Lab1-Infra-Serena
# OBJECTIF : Automatiser un audit de sécurité
# ==========================================
# Création du rapport d'audit

DATE=$(date +"%Y-%m-%d_%H-%M-%S")
mkdir -p rapports
FICHIER_RAPPORT="rapports/audit_$DATE.txt"

exec > >(tee "$FICHIER_RAPPORT") 2>&1

echo "======================================"
echo "       AUDIT DE SECURITE LINUX"
echo "======================================"

# 1. Vérification des utilisateurs ayant les privilèges sudo

echo ""
echo "[1] UTILISATEURS AVEC LES PRIVILEGES SUDO"
echo "------------------------------------------"

getent group sudo

# 2. Vérification des ports réseau en écoute

echo ""
echo "[2] PORTS RESEAU EN ECOUTE"
echo "------------------------------------------"

sudo ss -tulpn

# 3. Vérification des tentatives SSH échouées

echo ""
echo "[3] TENTATIVES DE CONNEXION SSH ECHOUEES"
echo "------------------------------------------"

if [ -f /var/log/auth.log ]; then
sudo grep -F "sshd" /var/log/auth.log | grep -F "Failed password" || echo "Aucune tentative SSH echouee trouvee."
else
    echo "Le fichier /var/log/auth.log est introuvable."

fi
