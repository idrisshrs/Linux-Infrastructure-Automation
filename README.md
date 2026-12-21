# Linux Infrastructure Automation

Projet académique de BUT Informatique (SAE 2.03, installation de services réseau) : un script Bash qui installe les paquets de trois services réseau classiques (Apache2, Bind9, ISC DHCP Server) sur un serveur Debian ou Ubuntu, et un rapport qui décrit le laboratoire.

Malgré son nom, le dépôt n'automatise pas la configuration.

## En un coup d'œil

```mermaid
flowchart LR
  A[sudo bash install_services.sh] --> B{root ?}
  B -- non --> S[arrêt]
  B -- oui --> C[apt update et upgrade]
  C --> D[Apache2 installé et démarré]
  D --> E[Bind9 installé]
  E --> F[ISC DHCP installé]
  F --> G[reste à configurer : DHCP et DNS]
```

**Utilisation :** sur une machine virtuelle de test, `sudo bash install_services.sh`. Détails plus bas.

## Contenu du dépôt

| Fichier | Rôle |
| --- | --- |
| `install_services.sh` | Script Bash qui installe Apache2, Bind9 et ISC DHCP Server |
| `Rapport_Technique.md` | Rapport du laboratoire : environnement, services visés, démarche |

Les fichiers de configuration (`dhcpd.conf`, zones DNS, VirtualHosts) ne sont pas versionnés dans ce dépôt. Le rapport décrit ce qui était visé, mais ces fichiers ne sont pas fournis ici.

## Ce que fait le script

Le script indique comme cible Debian 11 / Ubuntu Server. `install_services.sh` :

1. vérifie qu'il est lancé en root et s'arrête sinon ;
2. met à jour l'index des paquets et le système (`apt-get update && apt-get upgrade -y`) ;
3. installe Apache2, puis l'active et le démarre avec `systemctl` ;
4. installe Bind9 (`bind9`, `bind9utils`, `bind9-doc`) ;
5. installe `isc-dhcp-server` ;
6. affiche un rappel : `/etc/dhcp/dhcpd.conf` et `/etc/bind/named.conf.local` restent à configurer.

Le script ne configure ni le DNS, ni le DHCP, ni les sites Apache.

## Utilisation

À lancer sur un serveur Debian ou Ubuntu de test, de préférence une machine virtuelle :

```bash
sudo bash install_services.sh
```

Le script fait une mise à jour complète du système (`apt-get upgrade -y`), à ne pas lancer sur une machine qui n'est pas dédiée à ce test. Comme `isc-dhcp-server` est installé sans configuration, son service peut ne pas démarrer tant que `dhcpd.conf` et l'interface d'écoute ne sont pas renseignés.

## Services décrits dans le rapport

- **DHCP** : attribution dynamique d'adresses IP sur un réseau local (plage, masque, passerelle et serveur DNS distribués).
- **DNS** : zone locale directe et zone inverse avec Bind9, en remplacement d'un fichier `/etc/hosts`.
- **Web** : hébergement d'un site intranet avec Apache2 et des VirtualHosts.

Le détail de la démarche est dans [`Rapport_Technique.md`](Rapport_Technique.md).

## Périmètre

- Laboratoire pédagogique prévu pour une machine virtuelle.
- Le dépôt contient l'installation des paquets ; la configuration des services est décrite dans le rapport.
- Les adresses IP du rapport sont des adresses privées de laboratoire (plage 192.168.1.0/24).

## Notions abordées

Administration Linux (Debian), scripting Bash, `systemd`, DNS (Bind9), DHCP (ISC), Apache2, adressage IP, ligne de commande.

## Licence

MIT, voir [LICENSE](LICENSE).
