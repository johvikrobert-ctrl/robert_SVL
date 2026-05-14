function Script_02 {
    $resultsFile = "results.txt"

    if (-not (Test-Path -Path $resultsFile)) {
        Write-Error "Viga: Faili '$resultsFile' ei leitud!"
        return
    }

    $monthNames = @{
        "01" = "Jaanuar"; "02" = "Veebruar"; "03" = "Märts"
        "04" = "Aprill";  "05" = "Mai";      "06" = "Juuni"
        "07" = "Juuli";   "08" = "August";   "09" = "September"
        "10" = "Oktoober";"11" = "November"; "12" = "Detsember"
    }

    $monthCount = @{}
    $monthSize  = @{}

    Get-Content $resultsFile | ForEach-Object {
        $parts = $_ -split "\|"
        if ($parts.Count -lt 6) { return }

        $created  = $parts[1].Trim()
        $sizeStr  = $parts[5].Trim()

        try { $size = [int]$sizeStr } catch { return }

        $datePart = $created.Split(" ")[0]
        $bits = $datePart.Split("-")
        if ($bits.Count -lt 2) { return }

        $year  = $bits[0]
        $month = $bits[1]
        $monthName = if ($monthNames.ContainsKey($month)) { $monthNames[$month] } else { $month }
        $label = "$monthName $year"
        $sortKey = "$year-$month"

        if (-not $monthCount.ContainsKey($sortKey)) {
            $monthCount[$sortKey] = 0
            $monthSize[$sortKey]  = 0
        }
        $monthCount[$sortKey] += 1
        $monthSize[$sortKey]  += $size
    }

    if ($monthCount.Count -eq 0) {
        Write-Host "Failis ei leitud ühtegi kirjet."
        return
    }

    $sortedKeys = $monthCount.Keys | Sort-Object

    Write-Host ""
    Write-Host ("{0,-20} | {1,-11} | {2}" -f "Kuu", "Failide arv", "Kogumaht (baidid)")
    Write-Host ("{0,-20}-+-{1,-11}-+-{2}" -f ("-" * 20), ("-" * 11), ("-" * 17))

    foreach ($key in $sortedKeys) {
        $parts2 = $key.Split("-")
        $yr  = $parts2[0]
        $mo  = $parts2[1]
        $mn  = if ($monthNames.ContainsKey($mo)) { $monthNames[$mo] } else { $mo }
        $lbl = "$mn $yr"
        Write-Host ("{0,-20} | {1,-11} | {2}" -f $lbl, $monthCount[$key], $monthSize[$key])
    }

    Write-Host ""
}
