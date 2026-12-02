param([int]$AppId)
$ErrorActionPreference = "Stop"

$url = "https://api.steampowered.com/ISteamUserStats/GetNumberOfCurrentPlayers/v1/?appid=$AppId"
$data = Invoke-RestMethod -Uri $url -UseBasicParsing -TimeoutSec 20

Write-Output "AppId: $AppId | Aktywni gracze: $($data.response.player_count)"
