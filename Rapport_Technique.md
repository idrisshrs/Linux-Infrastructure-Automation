# Rapport Technique : Installation et Configuration de Services Réseau

## 1. Contexte du Projet
Ce projet, réalisé dans le cadre du module SAE 2.03, vise à mettre en place une infrastructure réseau d'entreprise simulée sous environnement Linux. L'objectif principal est d'assurer la disponibilité des services essentiels (adressage, résolution de noms, hébergement web) tout en automatisant les tâches de déploiement.

## 2. Environnement Technique
* **Système d'exploitation :** Debian 11 / Ubuntu Server.
* **Architecture :** Machine virtuelle configurée en tant que serveur central.
* **Réseau :** Adressage statique sur l'interface serveur (LAN).
    * IP Serveur : 192.168.1.10
    * Masque : /24 (255.255.255.0)
    * Passerelle : 192.168.1.1

## 3. Configuration des Services

### 3.1 Service DHCP (ISC-DHCP-Server)
Le serveur assure l'attribution dynamique des configurations IP aux clients du réseau.
* **Fichier de configuration :** `/etc/dhcp/dhcpd.conf`
* **Plage d'adresses définie :** 192.168.1.50 à 192.168.1.100.
* **Paramètres distribués :** Adresse IP, Masque, Routeur par défaut, Serveur DNS primaire (192.168.1.10).

### 3.2 Service DNS (Bind9)
Mise en place d'une zone locale pour la résolution de noms interne, remplaçant l'utilisation des fichiers `/etc/hosts`.
* **Configuration des zones :** Fichier `/etc/bind/named.conf.local`.
* **Zone directe (`sae203.lan`) :** Permet la résolution nom vers IP.
* **Zone inverse (`1.168.192.in-addr.arpa`) :** Permet la résolution IP vers nom pour le diagnostic réseau.

### 3.3 Serveur Web (Apache2)
Hébergement d'un site intranet institutionnel.
* **Gestion des sites :** Utilisation des fichiers VirtualHosts dans `/etc/apache2/sites-available/`.
* **Droit d'accès :** Configuration des permissions sur le répertoire `/var/www/html` pour sécuriser l'accès aux fichiers sources.

## 4. Administration et Automatisation
Afin d'industrialiser le processus d'installation, un script Bash (`install_services.sh`) a été développé. Il permet de :
1.  Vérifier les privilèges d'exécution (root).
2.  Mettre à jour les dépôts APT et le système.
3.  Installer silencieusement les paquets nécessaires (apache2, bind9, isc-dhcp-server).
4.  Préparer l'environnement pour l'injection des fichiers de configuration.

## 5. Conclusion
Ce projet a permis de valider les compétences en administration système Linux, notamment la manipulation des services via `systemd`, la gestion des droits utilisateurs et la compréhension des protocoles réseaux fondamentaux (TCP/IP, DNS, DHCP).
