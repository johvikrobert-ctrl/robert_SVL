#!/bin/bash

# script_01.sh
# Kasutus: bash script_01.sh <kausta_nimi>

if [ $# -eq 0 ]; then
    echo "Viga: Kausta nimi on puudu!"
    echo "Kasutus: bash script_01.sh <kausta_nimi>"
    exit 1
fi

DIR="$1"

if [ ! -d "$DIR" ]; then
    echo "Viga: Kausta '$DIR' ei ole olemas!"
    exit 1
fi

# Kogu failid kaustast (ainult failid, mitte alamkaustad)
mapfile -t FILES < <(find "$DIR" -maxdepth 1 -type f)

if [ ${#FILES[@]} -eq 0 ]; then
    echo "Viga: Kaustas '$DIR' ei ole ühtegi faili!"
    exit 1
fi

# Vali juhuslik fail
RANDOM_FILE="${FILES[RANDOM % ${#FILES[@]}]}"
FILENAME=$(basename "$RANDOM_FILE")

# Hetke aeg
NOW=$(date "+%Y-%m-%d %H:%M:%S")

# Faili loomise aeg (Linux: stat --format)
FILE_CREATED=$(stat --format="%y" "$RANDOM_FILE" | cut -d'.' -f1)

# Failinimi ilma laiendita ja laiend
EXTENSION="${FILENAME##*.}"
if [ "$EXTENSION" = "$FILENAME" ]; then
    EXTENSION=""
    NAME_NO_EXT="$FILENAME"
else
    NAME_NO_EXT="${FILENAME%.*}"
fi

# Failinime osad eraldatud komaga (eraldaja: _)
NAME_PARTS=$(echo "$NAME_NO_EXT" | tr '_' ',')

# Faili suurus baitides
SIZE=$(stat --format="%s" "$RANDOM_FILE")

# Kirjuta results.txt (lisa rida)
echo "$NOW | $FILE_CREATED | $FILENAME | $NAME_PARTS | $EXTENSION | $SIZE" >> results.txt
