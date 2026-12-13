# TP4 — Système complet avec Buildroot

On reconstruit un système complet (U-Boot + noyau + rootfs) pour la
BeagleBone Black, cette fois de façon automatisée avec Buildroot 2025.02.20.
On personnalise la distribution et on ajoute un paquet pour le jeu du TP1.

## Contenu

- `configs/beaglebone_esix_defconfig` — defconfig basé sur la carte BeagleBone,
  avec hostname (`ESIXbuildroot`), bannière d'accueil personnalisée et le
  paquet `htop`
- `package/jeux_du_plus_moins/` — paquet Buildroot pour le jeu du TP1 :
  - `Config.in` — entrée de menu du paquet
  - `jeux_du_plus_moins.mk` — règles de compilation et d'installation
  - `jeux_du_plus_moins.hash` — empreinte de l'archive source
- `sources/jeux_du_plus_moins-1.0.tar.gz` — archive source utilisée par le paquet
- `captures/` — htop sur la carte, images générées et leurs tailles

Les dossiers de build (`output/`, `dl/`…) et les sources de Buildroot ne sont
pas versionnés : on place le defconfig ci-dessus dans `configs/`.

## Commandes clés

Configurer et construire l'image (dans les sources `buildroot-2025.02.20`) :

```bash
make beaglebone_esix_defconfig
make
```

L'image finale se trouve dans `output/images/sdcard.img`.

## Ajouter le paquet jeux_du_plus_moins

Le paquet n'est pas activé dans le defconfig. Pour l'intégrer :

1. copier `package/jeux_du_plus_moins/` dans le dossier `package/` de Buildroot ;
2. ajouter dans `package/Config.in` la ligne
   `source "package/jeux_du_plus_moins/Config.in"` ;
3. renseigner `JEUX_DU_PLUS_MOINS_SITE` dans le `.mk` (chemin du dossier
   contenant l'archive) ;
4. cocher `jeux_du_plus_moins` dans `make menuconfig`, puis relancer `make`.
