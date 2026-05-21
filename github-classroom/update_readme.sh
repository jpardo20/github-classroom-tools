#!/bin/bash

for dir in projecte-botiga-*; do
    echo "Processant $dir..."

    cd "$dir"

    cat ../README_def.md > README.md

    git add README.md
    git commit -m "Afegit bloc export procedures al README"
    git push

    cd ..
done

echo "Tots els repos actualitzats"