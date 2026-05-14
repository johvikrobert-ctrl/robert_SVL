# My-Files.psm1
# Laadib kõik funktsioonid eraldi .ps1 failidest

$scriptPath = $PSScriptRoot

. "$scriptPath\Script_01.ps1"
. "$scriptPath\Script_02.ps1"

Export-ModuleMember -Function Script_01, Script_02
