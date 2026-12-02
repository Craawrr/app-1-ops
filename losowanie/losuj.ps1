$ErrorActionPreference = "Stop"

$wybranaGra = Get-Content -LiteralPath "./losowanie/gry.txt" | Get-Random
Write-Output "Wylosowana gra dla ekipy: $wybranaGra"
