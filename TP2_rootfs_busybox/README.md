# TP2 : rootfs avec BusyBox

Construction d'un système Linux minimal pour la BeagleBone Black : noyau 5.4 et rootfs BusyBox 1.36.

- `configs/kernel.config` : configuration du noyau
- `configs/busybox.config` : configuration de BusyBox
- `rootfs/etc/` : fichiers de config du rootfs (`passwd`, `shadow`, `fstab`, `init.d/rcS`)

## Recompiler

```bash
export ARCH=arm
export CROSS_COMPILE=arm-linux-gnueabihf-

# dans linux-5.4, avec kernel.config copié en .config
make zImage dtbs modules
make modules_install INSTALL_MOD_PATH=<rootfs>

# dans busybox-1.36, avec busybox.config copié en .config
make
make CONFIG_PREFIX=<rootfs> install
```

Il faut ensuite copier les bibliothèques de la toolchain et le dossier `etc/` dans le rootfs.
