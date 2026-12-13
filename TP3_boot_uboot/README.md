# TP3 : boot et U-Boot

Compilation d'U-Boot v2023.01 pour la BeagleBone Black.
Ordre de démarrage : ROM code, MLO (SPL), U-Boot, puis noyau Linux.

- `configs/am335x_evm_esix_defconfig` : `am335x_evm_defconfig` avec un prompt personnalisé
- `sauvegarde_uboot/` : MLO et u-boot.img de sauvegarde
- `captures/` : capture de la compilation

## Recompiler

```bash
# dans u-boot-v2023.01, avec le defconfig copié dans configs/
export CROSS_COMPILE=arm-linux-gnueabihf-
make am335x_evm_esix_defconfig
make
```
