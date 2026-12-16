#!/usr/bin/env bash

vol=$(pamixer --get-volume)
muted=$(pamixer --get-mute)
if [[ "$muted" == "true" ]]; then
    status="Muted ($vol%)"
    mute_opt="󰕾  Unmute"
else
    status="$vol%"
    mute_opt="󰝟  Mute"
fi

sinks=$(pactl list short sinks | awk '{print "󰓃  Output: " $2}')

options="$mute_opt
󰕾  Volume +10%
󰖀  Volume -10%
󰕾  100%
󰕾  75%
󰖀  50%
󰕿  25%
$sinks"

chosen=$(printf "%s\n" "$options" | rofi -dmenu -i -p "Volume ($status)" -theme-str 'window {width: 340px;} listview {lines: 8;}')

[ -z "$chosen" ] && exit 0

case "$chosen" in
    *"Unmute"|*"Mute") pamixer -t ;;
    *"+10%")           pamixer -i 10 ;;
    *"-10%")           pamixer -d 10 ;;
    *"100%")           pamixer --set-volume 100 ;;
    *"75%")            pamixer --set-volume 75 ;;
    *"50%")            pamixer --set-volume 50 ;;
    *"25%")            pamixer --set-volume 25 ;;
    *"Output: "*)
        sink=$(echo "$chosen" | sed 's/.*Output: //')
        pactl set-default-sink "$sink"
        ;;
esac
