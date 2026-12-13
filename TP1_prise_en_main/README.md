# TP1 — Prise en main de l'environnement

On met en place la chaîne de développement autour d'un petit projet C (le
« jeu du plus ou moins ») : compilation et automatisation avec `make`,
débogage avec GDB, analyse mémoire avec Valgrind, puis compilation croisée
pour la BeagleBone Black. Le TP se termine par un peu de rétro-ingénierie
sur des binaires fournis.

## Contenu

- `jeux/` — code source du jeu (`main.c`, `menu.c`, `game.c` et leurs `.h`)
  et le `Makefile`
- `reverse/` — binaires à analyser (fournis pour le TP) :
  - `reverse1/` — `secret1_v0.1`, `secret1_v0.2` (mot de passe en clair)
  - `reverse2/` — `reverse2` (x86-64, construction du mot de passe octet par octet)
  - `reverse2-2/` — `reverse2-2` (variante ARM)
  - `reverse3/` — `reverse3`
- `captures/` — captures d'écran (compilation croisée, exécution sur la carte,
  `strings`, décompilation Ghidra)

## Commandes clés

Compilation locale (x86-64) et croisée (ARM) via le Makefile :

```bash
cd jeux
make dynamic static debug                 # exécutables pour le PC
make arm_dynamic arm_static arm_debug     # exécutables pour la carte
make clean
```

Les cibles ARM utilisent `arm-linux-gnueabihf-gcc` (toolchain Linaro dans le `PATH`).

Vérifier l'architecture d'un binaire et copier le résultat sur la carte :

```bash
file jeux_plus_moins_arm_static           # ELF 32-bit ARM
scp jeux_plus_moins_arm_static debian@<ip_carte>:~/
```

Rétro-ingénierie (exemples) :

```bash
strings secret1_v0.1                       # chaînes lisibles
objdump -d -M intel reverse2               # désassemblage
```
