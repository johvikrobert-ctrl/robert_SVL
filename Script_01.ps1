function Script_01 {
    param(
        [Parameter(Mandatory=$true)]
        [string]$DirName
    )

    if (-not (Test-Path -Path $DirName -PathType Container)) {
        Write-Error "Viga: Kausta '$DirName' ei ole olemas!"
        return
    }

    $files = Get-ChildItem -Path $DirName -File

    if ($files.Count -eq 0) {
        Write-Error "Viga: Kaustas '$DirName' ei ole ühtegi faili!"
        return
    }

    # Vali juhuslik fail
    $randomFile = $files | Get-Random

    # Hetke aeg
    $now = Get-Date -Format "yyyy-MM-dd HH:mm:ss"

    # Faili loomise/muutmise aeg
    $fileCreated = $randomFile.LastWriteTime.ToString("yyyy-MM-dd HH:mm:ss")

    # Failinimi, laiend ja osad
    $filename = $randomFile.Name
    $extension = $randomFile.Extension.TrimStart(".")
    $nameNoExt = $randomFile.BaseName
    $nameParts = $nameNoExt -replace "_", ","

    # Faili suurus
    $size = $randomFile.Length

    # Kirjuta results.txt
    $line = "$now | $fileCreated | $filename | $nameParts | $extension | $size"
    Add-Content -Path "results.txt" -Value $line
}
