#!/usr/bin/env bash

cur=$(brightnessctl -m | cut -d, -f4)

options="󰃠  +10%
󰃞  -10%
󰃠  100%
󰃟  80%
󰃟  60%
󰃞  40%
󰃞  20%
󰃞  10%"

chosen=$(printf "%s\n" "$options" | rofi -dmenu -i -p "Brightness ($cur)" -theme-str 'window {width: 280px;} listview {lines: 8;}')

[ -z "$chosen" ] && exit 0

case "$chosen" in
    *"+10%") brightnessctl set 10%+ ;;
    *"-10%") brightnessctl set 10%- ;;
    *"100%") brightnessctl set 100% ;;
    *"80%")  brightnessctl set 80% ;;
    *"60%")  brightnessctl set 60% ;;
    *"40%")  brightnessctl set 40% ;;
    *"20%")  brightnessctl set 20% ;;
    *"10%")  brightnessctl set 10% ;;
esac
