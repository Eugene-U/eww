#!/bin/bash
artUrl=$(playerctl metadata mpris:artUrl 2>/dev/null)
if [[ -z "$artUrl" ]]; then echo ""; exit; fi

if [[ "$artUrl" == http* ]]; then
    curl -sf "$artUrl" -o /tmp/cover.jpg 2>/dev/null
else
    cp "${artUrl#file://}" /tmp/cover.jpg 2>/dev/null
fi

convert /tmp/cover.jpg \
  -resize '150x150^' -gravity center -extent 150x150 -alpha set \
  \( +clone -threshold -1 -negate -fill white -draw "roundrectangle 0,0 149,149 20,20" \) \
  -compose DstIn -composite \
  /tmp/cover_rounded.png

echo "/tmp/cover_rounded.png"
