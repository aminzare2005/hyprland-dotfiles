#!/usr/bin/env bash

cur=$(powerprofilesctl get)

opts="󰌪  power-saver  (Power Saver)
󰗑  balanced     (Balanced)
󰓅  performance  (Performance)"

chosen=$(printf "%s\n" "$opts" | rofi -dmenu -i -p "Power Profile ($cur)" -theme-str 'window {width: 340px;} listview {lines: 3;}')

[ -z "$chosen" ] && exit 0

case "$chosen" in
    *"power-saver"*) powerprofilesctl set power-saver ;;
    *"balanced"*)    powerprofilesctl set balanced ;;
    *"performance"*) powerprofilesctl set performance ;;
esac
