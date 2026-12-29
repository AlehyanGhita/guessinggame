#!/usr/bin/env bash
# Jeu : deviner le nombre de fichiers du répertoire actuel

function count_files {
    find . -maxdepth 1 -type f ! -name '.*' | wc -l
}

total=$(count_files)
guess=-1

echo "Combien de fichiers y a-t-il dans le répertoire actuel ?"

while [[ $guess -ne $total ]]
do
    read -r -p "Votre réponse : " guess || exit 1

    if [[ ! $guess =~ ^[0-9]+$ ]]
    then
        echo "Veuillez entrer un nombre entier positif."
        guess=-1
        continue
    fi

    guess=$((10#$guess))

    if [[ $guess -lt $total ]]
    then
        echo "Trop bas, essayez encore."
    elif [[ $guess -gt $total ]]
    then
        echo "Trop haut, essayez encore."
    fi
done

echo "Félicitations ! Il y a bien $total fichier(s)."
