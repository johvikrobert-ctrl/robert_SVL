import sys
import os
from collections import defaultdict

# script_02.py
# Kasutus: python3 script_02.py
# Loeb results.txt ja kuvab failide statistika kuude kaupa

RESULTS_FILE = "results.txt"

MONTH_NAMES = {
    "01": "Jaanuar",
    "02": "Veebruar",
    "03": "Märts",
    "04": "Aprill",
    "05": "Mai",
    "06": "Juuni",
    "07": "Juuli",
    "08": "August",
    "09": "September",
    "10": "Oktoober",
    "11": "November",
    "12": "Detsember",
}

if not os.path.isfile(RESULTS_FILE):
    print(f"Viga: Faili '{RESULTS_FILE}' ei leitud!")
    sys.exit(1)

month_count = defaultdict(int)
month_size = defaultdict(int)

with open(RESULTS_FILE, "r") as f:
    for line in f:
        line = line.strip()
        if not line:
            continue

        parts = [p.strip() for p in line.split("|")]
        if len(parts) < 6:
            continue

        # Veerg 2 (indeks 1): faili loomise aeg "2026-01-04 12:00:21"
        created = parts[1]
        size_str = parts[5]

        try:
            size = int(size_str)
        except ValueError:
            continue

        # Võta aasta ja kuu
        date_part = created.split(" ")[0]  # "2026-01-04"
        date_bits = date_part.split("-")
        if len(date_bits) < 2:
            continue

        year = date_bits[0]
        month = date_bits[1]
        month_name = MONTH_NAMES.get(month, month)
        label = f"{month_name} {year}"
        sort_key = f"{year}-{month}"

        month_count[sort_key] += 1
        month_size[sort_key] += size

# Sorteeri kuude kaupa
sorted_keys = sorted(month_count.keys())

# Prindi tabel
col1 = 20
col2 = 11
col3 = 17

print()
print(f"{'Kuu':<{col1}} | {'Failide arv':<{col2}} | {'Kogumaht (baidid)':<{col3}}")
print(f"{'-' * col1}-+-{'-' * col2}-+-{'-' * col3}")

for key in sorted_keys:
    year, month = key.split("-")
    month_name = MONTH_NAMES.get(month, month)
    label = f"{month_name} {year}"
    count = month_count[key]
    total = month_size[key]
    print(f"{label:<{col1}} | {count:<{col2}} | {total:<{col3}}")

print()
