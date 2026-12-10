# TP1 – ALU 4 bits en VHDL sur Basys 3

TP1 CN VHDL : conception d'une ALU 4 bits (+, −, ET, OU) et de son affichage
sur les afficheurs 7 segments de la carte Digilent **Basys 3**.

- **Auteurs** : David Prospérin, Riana Chauvet Raherimalala
- **Date du compte rendu** : 25/11/2025
- **Cible** : Artix-7 `xc7a35tcpg236-1` (Basys 3, horloge 100 MHz)
- **Outil** : Vivado 2025.1

## Arborescence

```
tp1_ALU/
├── src/            Sources VHDL de conception
├── sim/            Testbenches
├── constr/         Contraintes (Basys3_Master.xdc)
├── doc/            Sujet du TP et compte rendu (PDF)
├── recreate.tcl    Script de recréation du projet Vivado
└── vivado/         Projet Vivado généré (non versionné)
```

Le dossier `vivado/` est ignoré par git : il se régénère entièrement avec
`recreate.tcl`.

## Recréer le projet

**Depuis l'interface Vivado** : *Tools → Run Tcl Script…* → `recreate.tcl`

**En ligne de commande** :

```bash
cd tp1_ALU
vivado -mode batch -source recreate.tcl
```

Le projet est créé dans `vivado/tp1_ALU.xpr`. Pour les ouvertures suivantes,
passer par *Open Project* sur ce fichier.

> ⚠️ `recreate.tcl` utilise `-force` : il **écrase** le dossier `vivado/`
> (résultats de synthèse et bitstream compris). Les sources ne sont pas touchées.

> ⚠️ Sous Windows, ne pas placer le dépôt dans `Documents` : la synthèse y
> échoue avec l'erreur `[Common 17-1293] ... .cache/wt ... is not writable`.
> Utiliser par exemple `C:\FPGA\`.

Le script configure :

| Élément | Valeur |
|---|---|
| Top de conception | `aluRiana` |
| Top de simulation | `afficheur4bits_tb` |
| Langage | VHDL |
| Sources | tous les `src/*.vhd` et `sim/*.vhd` (via `glob`) |

Un nouveau fichier `.vhd` placé dans `src/` ou `sim/` est donc pris en compte
automatiquement. Un changement de top ou un nouveau `.xdc` demande de modifier
`recreate.tcl`.

## Programmer la carte

1. *Run Synthesis* → *Run Implementation* → *Generate Bitstream*
2. *Open Hardware Manager* → *Open Target* → *Auto Connect*
3. *Program Device* avec `vivado/tp1_ALU.runs/impl_1/aluRiana.bit`

## Utilisation sur la carte (top `aluRiana`)

### Entrées

| Signal | Switchs | Rôle |
|---|---|---|
| `x[3:0]` | SW3…SW0 | Opérande 1 (non signé) |
| `y[3:0]` | SW7…SW4 | Opérande 2 (non signé) |
| `OpCode[0]` | SW8 | Choix de l'opération |
| `OpCode[1]` | SW9 | Choix de l'opération |

| SW9 | SW8 | Opération |
|:---:|:---:|---|
| 0 | 0 | x + y |
| 0 | 1 | x − y |
| 1 | 0 | x ET y |
| 1 | 1 | x OU y |

> Le codage des switchs diffère du sujet, qui prévoit « − » pour SW8 = 0 / SW9 = 1.

### Affichage 7 segments

L'afficheur montre `opérande1 opérateur opérande2 résultat` :

| Digit 3 | Digit 2 | Digit 1 | Digit 0 |
|---|---|---|---|
| x (unités) | opérateur | y (unités) | résultat (unités) |

- Symboles d'opérateur : `+`, `−`, `∩` (ET), `∪` (OU)
- Débordement sur une addition (résultat > 15) : `o` sur le digit 0
- Seules les unités sont affichées (choix du binôme)
- Balayage des digits : un digit toutes les 2¹⁹ périodes d'horloge (≈ 5,2 ms)

## Fichiers sources et questions du sujet

| Fichier | Entité | Question |
|---|---|---|
| `src/source_file.vhd` | `source_file` | Exercice : afficher 0 ou 1 selon BP0 |
| `src/alu.vhd` | `ALU` | Q1 : ALU 4 bits (+, −, ET, OU), sans débordement |
| `src/affiche0.vhd` | `affiche0` | Q2.A : afficher 0 sur le digit 0 |
| `src/afficher2025.vhd` | `afficher2025` | Q2.B : afficher 5 sur le digit 3 |
| `src/afficheur.vhd` | `afficheur` | Q2.B : décodeurs 2→4 et BCD→7 segments (entrées `DI`, `Aff`) |
| `src/afficheur4bits.vhd` | `afficheur4bits` | Q3 : balayage des 4 digits, affiche « 2025 » |
| `src/aluRiana.vhd` | `aluRiana` | Q4 (variante) : ALU + affichage `x op y = z` — **top** |

| Testbench | Module testé |
|---|---|
| `sim/test_bench.vhd` | `ALU` |
| `sim/test_afficheur.vhd` | `afficheur` |
| `sim/afficheur4bits_tb.vhd` | `afficheur4bits` (top de simulation) |

## Résultats d'implémentation (top `aluRiana`)

| Ressource | Utilisé | Disponible |
|---|---:|---:|
| Slice LUTs | 40 | 20 800 |
| Slice Registers | 21 | 41 600 |
| Bonded IOB | 27 | 106 |

Timing à 100 MHz : WNS = +7,359 ns, aucune violation.

## Points d'attention

- **Sorties `nbz[3:0]` et `signe`** : dans `Basys3_Master.xdc`, elles sont
  affectées aux broches des switchs SW10–SW14 (T2, R3, W2, U1, T1) et non aux
  LEDs. Le résultat n'est donc visible que sur l'afficheur, suite au conflit
  LEDs/afficheur décrit dans le compte rendu.
- **Ordre des segments** : `affiche0`, `afficher2025` et `afficheur` codent
  les segments dans l'ordre inverse (`abcdefg`) de celui du `.xdc`
  (`seg[0]` = segment a). Seuls `afficheur4bits` et `aluRiana` utilisent le bon
  ordre (`gfedcba`). C'est le problème « 2 = 5 » noté dans le compte rendu.
- `src/source_file.vhd` utilise le port `BP0`, qui n'est pas contraint dans
  le `.xdc` actuel.

## Documentation

- `doc/TP1-ALU_sujet.pdf` : sujet du TP
- `doc/TP1 CN VHDL David PROSPERIN Riana Chauvet Raherimalala.pdf` : compte
  rendu (tests sur carte, code, problèmes rencontrés et solutions)
