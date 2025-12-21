#!/bin/bash

# SAE 2.03 - Script d'installation automatique des services réseau
# Auteur : Idriss
# OS Cible : Debian 11 / Ubuntu Server

# Vérification des droits root
if [ "$EUID" -ne 0 ]
  then echo "Veuillez lancer ce script en tant que root (sudo)"
  exit
fi

echo "[INFO] Mise à jour du système..."
apt-get update && apt-get upgrade -y

echo "[INFO] Installation du serveur Web (Apache2)..."
apt-get install apache2 -y
systemctl enable apache2
systemctl start apache2

echo "[INFO] Installation du serveur DNS (Bind9)..."
apt-get install bind9 bind9utils bind9-doc -y

echo "[INFO] Installation du serveur DHCP..."
apt-get install isc-dhcp-server -y

echo "[INFO] Configuration de base terminée."
echo "[TODO] Veuillez configurer les fichiers /etc/dhcp/dhcpd.conf et /etc/bind/named.conf.local"
