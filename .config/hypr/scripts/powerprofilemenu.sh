#!/usr/bin/env bash

cur=$(powerprofilesctl get)

opts="󰌪  power-saver  (Power Saver)
󰗑  balanced     (Balanced)
󰓅  performance  (Performance)"

chosen=$(printf "%s\n" "$opts" | rofi -dmenu -i -p "Power Profile ($cur)" -theme-str 'window {width: 340px;} listview {lines: 3;}')

[ -z "$chosen" ] && exit 0

case "$chosen" in
    *"power-saver"*)
        powerprofilesctl set power-saver
        ~/.config/hypr/scripts/ecomode.sh on
        ;;
    *"balanced"*)
        powerprofilesctl set balanced
        ~/.config/hypr/scripts/ecomode.sh off
        ;;
    *"performance"*)
        powerprofilesctl set performance
        ~/.config/hypr/scripts/ecomode.sh off
        ;;
esac
