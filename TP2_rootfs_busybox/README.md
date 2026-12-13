# TP2 — Distribution « à la main »

On construit un mini-système GNU/Linux pour la BeagleBone Black sans outil
d'automatisation : compilation du noyau Linux 5.4, puis d'un système de
fichiers racine minimal basé sur BusyBox 1.36.

## Contenu

- `configs/kernel.config` — configuration du noyau Linux 5.4
- `configs/busybox.config` — configuration de BusyBox 1.36
- `rootfs/etc/` — fichiers de configuration du rootfs :
  - `passwd`, `shadow` — comptes utilisateurs
  - `fstab` — montage de `proc`, `sysfs`, `/boot` et `/tmp`
  - `init.d/rcS` — script d'initialisation (monte les partitions, message d'accueil)

Les sources du noyau et de BusyBox ne sont pas versionnées : on copie les
`.config` ci-dessus dans l'arbre des sources correspondant.

## Commandes clés

Variables de compilation croisée :

```bash
export ARCH=arm
export CROSS_COMPILE=arm-linux-gnueabihf-
```

Noyau (dans les sources `linux-5.4`, avec `kernel.config` copié en `.config`) :

```bash
make zImage dtbs modules
make modules_install INSTALL_MOD_PATH=<rootfs>
```

BusyBox (dans les sources `busybox-1.36`, avec `busybox.config` copié en `.config`) :

```bash
make
make CONFIG_PREFIX=<rootfs> install
```

On copie ensuite les bibliothèques de la toolchain et le dossier `etc/` ci-dessus
dans le rootfs.
