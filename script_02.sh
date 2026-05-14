#!/bin/bash

# script_02.sh
# Kasutus: bash script_02.sh
# Loeb results.txt ja kuvab failide statistika kuude kaupa

RESULTS_FILE="results.txt"

if [ ! -f "$RESULTS_FILE" ]; then
    echo "Viga: Faili '$RESULTS_FILE' ei leitud!"
    exit 1
fi

if [ ! -s "$RESULTS_FILE" ]; then
    echo "Viga: Fail '$RESULTS_FILE' on tühi!"
    exit 1
fi

# Kuude nimed eesti keeles
declare -A MONTH_NAMES=(
    [01]="Jaanuar"
    [02]="Veebruar"
    [03]="Märts"
    [04]="Aprill"
    [05]="Mai"
    [06]="Juuni"
    [07]="Juuli"
    [08]="August"
    [09]="September"
    [10]="Oktoober"
    [11]="November"
    [12]="Detsember"
)

declare -A MONTH_COUNT
declare -A MONTH_SIZE

while IFS='|' read -r now created filename parts ext size; do
    # Eemalda tühikud
    created=$(echo "$created" | xargs)
    size=$(echo "$size" | xargs)

    # Võta kuu: "2026-01-04 12:00:21" -> "2026-01"
    year_month=$(echo "$created" | cut -d' ' -f1 | cut -d'-' -f1,2)
    month_key=$(echo "$created" | cut -d' ' -f1 | cut -d'-' -f2)
    year=$(echo "$created" | cut -d' ' -f1 | cut -d'-' -f1)
    label="${MONTH_NAMES[$month_key]:-$month_key} $year"

    MONTH_COUNT["$label"]=$(( ${MONTH_COUNT["$label"]:-0} + 1 ))
    MONTH_SIZE["$label"]=$(( ${MONTH_SIZE["$label"]:-0} + size ))
done < "$RESULTS_FILE"

# Prindi tabel
printf "\n"
printf "%-20s | %-10s | %s\n" "Kuu" "Failide arv" "Kogumaht (baidid)"
printf "%-20s-+-%-10s-+-%s\n" "--------------------" "----------" "-----------------"

for label in $(echo "${!MONTH_COUNT[@]}" | tr ' ' '\n' | sort); do
    printf "%-20s | %-11s | %s\n" "$label" "${MONTH_COUNT[$label]}" "${MONTH_SIZE[$label]}"
done

printf "\n"
