# Linux Embarqué

Travaux pratiques du module Linux Embarqué (5e année MeSE, ESIX Normandie,
2026-2027). L'objectif est de construire pas à pas un système GNU/Linux pour
une carte embarquée : d'abord « à la main » (chaîne de compilation croisée,
noyau, rootfs BusyBox, bootloader U-Boot), puis de façon automatisée avec
Buildroot.

La cible est une **BeagleBone Black** (SoC Texas Instruments AM335x, ARM
Cortex-A8). Tout le code tournant sur la carte est produit par **compilation
croisée** depuis un PC x86-64.

## Matériel et outils

- Carte **BeagleBone Black** (AM335x, ARM Cortex-A8)
- Toolchain de compilation croisée **Linaro `arm-linux-gnueabihf`** (GCC 12.2.1)
- `gcc`, `make`, **GDB**, **Valgrind**, `strings`, `objdump`, **Ghidra**
- **BusyBox**, noyau **Linux 5.4**, **U-Boot** v2023.01, **Buildroot** 2025.02.20
- Liaison série USB et carte SD pour le démarrage de la carte

## Organisation du dépôt

```
.
├── README.md                 # ce fichier
├── .gitignore
├── TP1_prise_en_main/        # chaîne de dev : compilation, débogage, cross-compilation, reverse
├── TP2_rootfs_busybox/       # système « à la main » : noyau Linux + rootfs BusyBox
├── TP3_boot_uboot/           # chaîne de boot : U-Boot et MLO
└── TP4_buildroot/            # système complet automatisé avec Buildroot
```

## Les TP

| TP | Sujet | Contenu principal |
|----|-------|-------------------|
| [TP1](TP1_prise_en_main/) | Prise en main de l'environnement | projet C, Makefile, GDB, Valgrind, compilation croisée ARM, reverse |
| [TP2](TP2_rootfs_busybox/) | Distribution « à la main » | configs noyau et BusyBox, fichiers de `/etc` du rootfs |
| [TP3](TP3_boot_uboot/) | Chaîne de boot | defconfig U-Boot, MLO et `u-boot.img` |
| [TP4](TP4_buildroot/) | Système complet avec Buildroot | defconfig, paquet `jeux_du_plus_moins` |

## Remarque

Les artefacts lourds ne sont pas versionnés : dossiers de build (`output/`,
`build/`, `host/`, `staging/`, `dl/`), toolchains, images disque et sources
complètes (noyau, U-Boot, BusyBox, Buildroot). On ne garde que ce qui permet
de reproduire le travail : les `defconfig`, les fichiers de configuration et
les sources utiles. Voir `.gitignore`.
