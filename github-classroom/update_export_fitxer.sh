#!/bin/bash

set -euo pipefail

BASE_DIR="projecte-botiga-submissions"
NOM_FIT_ORIGEN="../../export_def.sh"
NOM_PATRO_CARP="projecte-botiga-"
NOM_FIT_DESTI="export.sh"

REPOS_ACTUALITZATS=0

for dir in $BASE_DIR/$NOM_PATRO_CARP*; do

    echo "========================================"
    echo "Processant $dir..."
    echo "========================================"

    cd "$dir" || exit

    NOU_NOM_FIT_DEST="./$NOM_FIT_DESTI"

    echo "Actualitzant repositori local..."
    git pull --ff-only

    # Copiem export.sh
    cp "$NOM_FIT_ORIGEN" "$NOU_NOM_FIT_DEST"

    echo "Copiant $NOM_FIT_ORIGEN a $NOU_NOM_FIT_DEST ..."

    chmod +x "$NOU_NOM_FIT_DEST"


    echo "Estat del repo $dir ..."

    git status

    git add "$NOM_FIT_DESTI"

    # Evitem commits buits
    if ! git diff --cached --quiet; then
        git commit -m "Pujat pel profe el fitxer $NOM_FIT_DESTI"
        git push
        REPOS_ACTUALITZATS=$((REPOS_ACTUALITZATS + 1))
        echo "Canvis enviats."
    else
        echo "Sense canvis a $dir"
    fi

    cd - > /dev/null
done

echo "========================================"
echo "Tots els repos actualitzats"
echo "Repos modificats: $REPOS_ACTUALITZATS"
echo "========================================"