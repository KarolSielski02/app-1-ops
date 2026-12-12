#!/bin/bash
set -eo pipefail
gra=$(cat steam/gra.json)
appid=$(echo "$gra" | jq -r '.appid')
dane=$(curl -sf --max-time 20 "https://api.steampowered.com/ISteamUserStats/GetNumberOfCurrentPlayers/v1/?appid=$appid")
echo "Gra (appid): $appid, gracze online: $(echo "$dane" | jq -r '.response.player_count')"
