# TP4 : Buildroot

Création d'une distribution pour la BeagleBone Black avec Buildroot 2025.02.20.

- `configs/beaglebone_esix_defconfig` : config de base de la carte + hostname, bannière et htop
- `package/jeux_du_plus_moins/` : paquet Buildroot pour le jeu du TP1
- `sources/` : archive du jeu utilisée par le paquet
- `captures/` : captures d'écran

## Construire l'image

```bash
# dans buildroot-2025.02.20, avec le defconfig copié dans configs/
make beaglebone_esix_defconfig
make
```

L'image est dans `output/images/sdcard.img`.

## Ajouter le paquet

Le paquet n'est pas activé dans le defconfig. Pour l'ajouter :

1. copier `package/jeux_du_plus_moins/` dans le dossier `package/` de Buildroot
2. ajouter `source "package/jeux_du_plus_moins/Config.in"` dans `package/Config.in`
3. adapter `JEUX_DU_PLUS_MOINS_SITE` dans le `.mk` (chemin du dossier qui contient l'archive)
4. cocher `jeux_du_plus_moins` dans `make menuconfig`
