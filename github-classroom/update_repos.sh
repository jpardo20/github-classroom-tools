#!/bin/bash

cd projecte-botiga-submissions || { echo "No existeix el directori"; exit 1; }

for dir in projecte-botiga-*; do
    echo "----------------------------------"
    echo "Actualitzant repo $dir..."
    echo "$(pwd)"

    # Comprovar que és un directori
    [ -d "$dir" ] || continue

    cd "$dir" || { echo "No es pot entrar a $dir"; continue; }

    # Comprovar que és un repo git
    if [ ! -d ".git" ]; then
        echo "No és un repositori git"
        cd ..
        continue
    fi

    # Comprovar canvis locals
    if [ -n "$(git status --porcelain)" ]; then
        echo "Hi ha canvis locals, s'omet el pull"
    else
        git pull || echo "Error fent pull"
    fi

    cd ..
done

echo "----------------------------------"
echo "Procés finalitzat"