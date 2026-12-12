#!/bin/bash
set -eo pipefail
gra=$(cat steam/gra.json)
appid=$(echo "$gra" | jq -r '.appid')
dane=$(curl -sf --max-time 20 "https://api.steampowered.com/ISteamNews/GetNewsForApp/v2/?appid=$appid&count=1&maxlength=300&feeds=steam_community_announcements")
echo "$dane" | jq -r '.appnews.newsitems[0]
  | "Tytul: \(.title)",
    "Data: \(.date | todate)",
    "Link: \(.url)",
    "Tresc: \(.contents)"'
