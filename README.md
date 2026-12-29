# synex-control

System administration control panel for Synex, with a modular, bilingual (English/Spanish) text interface.

## Modules

- Users and groups
- Network configuration (static and DHCP)
- Services: SSH hardening, Samba with audit logging, NFS, unattended upgrades and service monitoring
- Firewall (nftables)

Each module installs its required packages the first time it is opened, so unused services are never installed.

## Build

    ./build.sh

## License

GPL-3.0-or-later. See `LICENSE`.