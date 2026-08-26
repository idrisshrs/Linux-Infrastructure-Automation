# SAE 2.03 - Administration système et services réseau

## Présentation

Projet académique de BUT Informatique consacré à l'installation et à l'administration d'un environnement serveur Linux dans une machine virtuelle.

L'objectif était de pratiquer les bases de l'administration système, des services réseau et de l'automatisation Bash dans un environnement de laboratoire.

## Environnement étudié

- Debian / Ubuntu Server
- machine virtuelle utilisée comme serveur central
- adressage IP statique côté serveur
- DHCP avec ISC DHCP Server
- DNS local avec Bind9
- serveur web Apache2
- gestion des utilisateurs, groupes et permissions
- SSH et administration en ligne de commande

## Automatisation

Le dépôt contient `install_services.sh`, un script Bash qui :

1. vérifie les privilèges root ;
2. met à jour les paquets du système ;
3. installe Apache2 ;
4. installe Bind9 ;
5. installe ISC DHCP Server.

Le script prépare l'environnement mais **ne configure pas automatiquement les fichiers DNS et DHCP**. Ces étapes restent manuelles, comme indiqué directement dans le script.

## Contenu

```text
README.md
Rapport_Technique.md
install_services.sh
```

## Compétences pratiquées

```text
Linux / Debian
Bash
systemd
Apache2
Bind9 / DNS
ISC DHCP Server
Adressage IP
SSH
Virtualisation
```

## Positionnement

Ce projet est un laboratoire académique destiné à démontrer des bases en administration Linux et réseau. Il n'est pas présenté comme une infrastructure de production ni comme une preuve d'expertise réseau avancée.
