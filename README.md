# robert_SVL – Skriptimisvahendid

## Eeldused

- Python 3 (lisapaketid ei ole vajalikud)
- Bash (Linux/macOS)
- PowerShell 7+ (Linux/Windows)
- [Gen-Files](https://github.com/OkramL/Gen-Files) kloonitud ja käivitatud

---

## Paigaldamine

```bash
git clone <sinu-repo-url> robert_SVL
cd robert_SVL
```

Gen-Files kloonimine (eraldi kausta):

```bash
git clone https://github.com/OkramL/Gen-Files
cd Gen-Files
# Käivita Gen-Files vastavalt selle README juhistele
```

---

## script_01 – Juhusliku faili lugemine

Skript loeb etteantud kaustast juhusliku faili ja lisab info `results.txt` faili.

### Bash

```bash
bash script_01.sh <gen-files-kausta-nimi>
```

### Python

```bash
python3 script_01.py <gen-files-kausta-nimi>
```

### PowerShell

```powershell
Import-Module ./My-Files/My-Files.psd1
Script_01 -DirName "<gen-files-kausta-nimi>"
```

### 500 korda käivitamine (Bash loop)

```bash
for i in $(seq 1 500); do bash script_01.sh <gen-files-kausta-nimi>; done
```

### 500 korda käivitamine (Python loop)

```bash
for i in $(seq 1 500); do python3 script_01.py <gen-files-kausta-nimi>; done
```

### 500 korda käivitamine (PowerShell loop)

```powershell
Import-Module ./My-Files/My-Files.psd1
1..500 | ForEach-Object { Script_01 -DirName "<gen-files-kausta-nimi>" }
```

---

## script_02 – Statistika kuude kaupa

Skript loeb `results.txt` ja kuvab mitu faili on loodud igal kuul ning kui palju ruumi need võtavad.

> **NB!** `results.txt` peab olema samas kaustas, kust skripti käivitatakse.

### Bash

```bash
bash script_02.sh
```

### Python

```bash
python3 script_02.py
```

### PowerShell

```powershell
Import-Module ./My-Files/My-Files.psd1
Script_02
```

---

## Näidisväljund (script_02)

```
Kuu                  | Failide arv | Kogumaht (baidid)
---------------------+-------------+------------------
Jaanuar 2026         | 87          | 11234
Märts 2026           | 143         | 18902
Aprill 2026          | 270         | 34100
```

---

## PowerShell moodul My-Files

Moodul asub kaustas `My-Files/` ja sisaldab kahte avalikku funktsiooni:
- `Script_01` – vastab script_01 loogikale
- `Script_02` – vastab script_02 loogikale

```powershell
Import-Module ./My-Files/My-Files.psd1
Get-Command -Module My-Files
```
