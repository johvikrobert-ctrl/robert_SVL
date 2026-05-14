import sys
import os
import random
import datetime

# script_01.py
# Kasutus: python3 script_01.py <kausta_nimi>

if len(sys.argv) < 2:
    print("Viga: Kausta nimi on puudu!")
    print("Kasutus: python3 script_01.py <kausta_nimi>")
    sys.exit(1)

directory = sys.argv[1]

if not os.path.isdir(directory):
    print(f"Viga: Kausta '{directory}' ei ole olemas!")
    sys.exit(1)

# Kogu failid kaustast (ainult failid)
files = [
    os.path.join(directory, f)
    for f in os.listdir(directory)
    if os.path.isfile(os.path.join(directory, f))
]

if not files:
    print(f"Viga: Kaustas '{directory}' ei ole ühtegi faili!")
    sys.exit(1)

# Vali juhuslik fail
random_file = random.choice(files)
filename = os.path.basename(random_file)

# Hetke aeg
now = datetime.datetime.now().strftime("%Y-%m-%d %H:%M:%S")

# Faili loomise/muutmise aeg (Linux ei salvesta loomise aega, kasutame mtime)
file_mtime = os.path.getmtime(random_file)
file_created = datetime.datetime.fromtimestamp(file_mtime).strftime("%Y-%m-%d %H:%M:%S")

# Failinimi ja laiend
if "." in filename:
    name_no_ext, extension = filename.rsplit(".", 1)
else:
    name_no_ext = filename
    extension = ""

# Failinime osad eraldatud komaga (eraldaja: _)
name_parts = name_no_ext.replace("_", ",")

# Faili suurus baitides
size = os.path.getsize(random_file)

# Kirjuta results.txt (lisa rida)
line = f"{now} | {file_created} | {filename} | {name_parts} | {extension} | {size}\n"

with open("results.txt", "a") as f:
    f.write(line)
