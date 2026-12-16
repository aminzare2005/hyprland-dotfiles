#!/usr/bin/env bash

chosen=$(printf "󰌾  Lock\n󰤄  Sleep\n󰍃  Logout\n󰜉  Reboot\n󰐥  Shutdown" | rofi -dmenu -i -p "Power" -theme-str 'window {width: 260px;} listview {lines: 5;}')

case "$chosen" in
  *"Lock")     hyprlock ;;
  *"Sleep")    systemctl suspend ;;
  *"Logout")   hyprctl dispatch 'hl.dsp.exit()' ;;
  *"Reboot")   systemctl reboot ;;
  *"Shutdown") systemctl poweroff ;;
esac
