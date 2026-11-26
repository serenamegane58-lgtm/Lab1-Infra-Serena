# ==========================================
# Linux Security Lab - Dockerfile
# Exercice 1.2
# ==========================================

# Image de base
FROM kalilinux/kali-rolling

# Mise à jour de Kali Linux
RUN apt-get update && apt-get upgrade -y

# Création d'un utilisateur non privilégié
RUN useradd -m -s /bin/bash labuser

# Création des dossiers du laboratoire
RUN mkdir -p /home/labuser/lab/scripts \
    /home/labuser/lab/rapports

# Copie des scripts d'audit dans l'image
COPY scripts/audit_linux.sh /home/labuser/lab/scripts/
COPY scripts/audit_comptes.sh /home/labuser/lab/scripts/
COPY scripts/audit_reseau.sh /home/labuser/lab/scripts/

# Attribution des permissions
RUN chown -R labuser:labuser /home/labuser/lab \
    && chmod 750 /home/labuser/lab/scripts/*.sh

# Définition du répertoire de travail
WORKDIR /home/labuser/lab

# Utilisation de l'utilisateur non privilégié
USER labuser

# Démarrage du terminal
CMD ["/bin/bash"]
