# GitHub Classroom Tools

Scripts per automatitzar tasques relacionades amb GitHub Classroom.

## Scripts

| Script | Descripció | Estat |
|---|---|---|
| [**`update_export_fitxer.sh`**](#script-update_export_fitxersh) | Actualitza massivament un fitxer a tots els repos dels alumnes | Ok |
| `update_readme.sh` | Actualitza fitxers README | Pendent |
| `update_repos.sh` | Automatitza actualitzacions massives de repositoris | Pendent |

## Requisits

- git
- gh
- bash

## Exemple d'ús

```bash
./update_export_fitxer.sh
```

---

# Script **`update_export_fitxer.sh`**

Script per actualitzar massivament un fitxer (en aquest cas el fitxer `export.sh`) als repositoris dels alumnes.

## Objectiu

Aquest script permet:

- copiar una versió centralitzada de `export.sh`
- actualitzar tots els repositoris dels alumnes
- fer `git pull`
- afegir el fitxer al repositori
- crear un commit automàtic
- fer `git push`

Tot de forma automatitzada.

---

## Flux de treball

Per cada repositori:

1. entra al repositori local
2. actualitza el repo amb `git pull --ff-only`
3. copia `export_def.sh` com a `export.sh`
4. assigna permisos d'execució
5. fa `git add`
6. crea un commit
7. envia els canvis amb `git push`

---

## Estructura esperada

```text
projecte-XXXX/
├── export_def.sh
├── update_export_fitxer.sh
└── projecte-XXXX-submissions/
    ├── projecte-XXXX-alumne1/
    ├── projecte-XXXX-alumne2/
    └── ...
```

---

## Exemple d'ús

```bash
chmod +x update_export_fitxer.sh

./update_export_fitxer.sh 2>&1 | tee -a sortida.out
```

---

## Requisits

- git
- GitHub CLI (`gh`)
- Bash
- repositoris clonats localment

---

## Notes

- el script evita commits buits
- els canvis es fan directament sobre la branca activa
- es recomana treballar amb repositoris sincronitzats

---

# Bones pràctiques Bash utilitzades

Els scripts d'aquest repositori utilitzen:

```bash
set -euo pipefail
```

Aquesta configuració ajuda a fer scripts Bash més segurs i robustos.

## `set -e`

Atura l'script immediatament si una comanda retorna error.

Això evita continuar executant operacions quan alguna part ha fallat.

## `set -u`

Provoca error si s'utilitza una variable no definida.

Ajuda a detectar errors tipogràfics i variables oblidades.

## `set -o pipefail`

Fa que una pipeline falli si qualsevol comanda de la pipeline falla.

Exemple:

```bash
comanda1 | comanda2 | comanda3
```

Sense `pipefail`, Bash només comprova l'última comanda.

Amb `pipefail`, qualsevol error es detecta correctament.

---

Aquestes opcions són recomanables en scripts Bash reutilitzables i automatitzacions.