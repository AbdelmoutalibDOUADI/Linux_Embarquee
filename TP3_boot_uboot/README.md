# TP3 — Chaîne de boot (U-Boot)

On s'intéresse au démarrage de la carte : compilation du bootloader U-Boot
v2023.01 pour la BeagleBone Black et étude des fichiers produits. La séquence
de boot de l'AM335x est : ROM code → **MLO** (SPL) → **U-Boot** → noyau Linux.

## Contenu

- `configs/am335x_evm_esix_defconfig` — defconfig `am335x_evm` avec un prompt
  U-Boot personnalisé (`CONFIG_SYS_PROMPT`)
- `sauvegarde_uboot/` — fichiers produits par la compilation :
  - `MLO` — chargeur de premier niveau (SPL)
  - `u-boot.img` — chargeur de second niveau
- `captures/compilationUboot.png` — compilation d'U-Boot

Les sources d'U-Boot ne sont pas versionnées : on place le defconfig ci-dessus
dans `configs/` de l'arbre des sources.

## Commandes clés

Dans les sources `u-boot-v2023.01` :

```bash
export CROSS_COMPILE=arm-linux-gnueabihf-
make am335x_evm_esix_defconfig
make
```

On obtient `MLO` et `u-boot.img`, à copier sur la partition de boot de la carte SD.
