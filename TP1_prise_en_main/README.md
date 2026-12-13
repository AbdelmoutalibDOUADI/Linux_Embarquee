# TP1 : prise en main

Compilation d'un petit projet C (jeu du plus ou moins), Makefile, GDB, Valgrind,
cross-compilation pour la BeagleBone Black et un peu de reverse.

- `jeux/` : code source et Makefile
- `reverse/` : binaires à analyser (fournis pour le TP)
- `captures/` : captures d'écran

## Compiler

```bash
cd jeux
make dynamic static debug                  # PC
make arm_dynamic arm_static arm_debug      # carte
make clean
```

Les cibles ARM utilisent la toolchain Linaro (`arm-linux-gnueabihf-gcc`), qui doit être dans le PATH.
