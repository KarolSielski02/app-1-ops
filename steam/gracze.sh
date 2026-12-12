#!/bin/bash
set -eo pipefail
appid=570
dane=$(curl -sf --max-time 20 "https://api.steampowered.com/ISteamUserStats/GetNumberOfCurrentPlayers/v1/?appid=$appid")
echo "Gra (appid): $appid, gracze online: $(echo "$dane" | jq -r '.response.player_count')"
