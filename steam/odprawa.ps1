$ErrorActionPreference = "Stop"

$gra = Get-Content -LiteralPath "./steam/gra.json" -Raw | ConvertFrom-Json
$appId = $gra.appid
$nazwa = $gra.nazwa

$urlGracze = "https://api.steampowered.com/ISteamUserStats/GetNumberOfCurrentPlayers/v1/?appid=$appId"
$daneGracze = Invoke-RestMethod -Uri $urlGracze -UseBasicParsing -TimeoutSec 20
$liczbaGraczy = $daneGracze.response.player_count

$urlNews = "https://api.steampowered.com/ISteamNews/GetNewsForApp/v2/?appid=$appId&count=1&maxlength=200"
$daneNews = Invoke-RestMethod -Uri $urlNews -UseBasicParsing -TimeoutSec 20
$tytulNews = $daneNews.appnews.newsitems[0].title

$data = Get-Date -Format "yyyy-MM-dd HH:mm:ss"

$raport = @(
    "Data raportu: $data"
    "Gra: $nazwa (AppId: $appId)"
    "Aktywni gracze: $liczbaGraczy"
    "Ostatnia nowosc: $tytulNews"
)

$raport | Set-Content -LiteralPath "./odprawa.txt" -Encoding UTF8
Get-Content -LiteralPath "./odprawa.txt"
