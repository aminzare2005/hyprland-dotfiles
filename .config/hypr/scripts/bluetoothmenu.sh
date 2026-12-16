#!/usr/bin/env bash

power=$(bluetoothctl show | awk '/Powered:/ {print $2}')

if [[ "$power" == "yes" ]]; then
    toggle="󰂲  Turn Bluetooth Off"
    scan_opt="󰂰  Scan for New Devices (5s)"
    devices=$(bluetoothctl devices | while read -r _ mac name; do
        conn=$(bluetoothctl info "$mac" | awk '/Connected:/ {print $2}')
        if [[ "$conn" == "yes" ]]; then
            printf "  󰂱  %s  (%s)\n" "$name" "$mac"
        else
            printf "   󰂯  %s  (%s)\n" "$name" "$mac"
        fi
    done)
else
    toggle="󰂯  Turn Bluetooth On"
    scan_opt=""
    devices=""
fi

chosen=$(printf "%s\n%s\n%s" "$toggle" "$scan_opt" "$devices" | sed '/^$/d' | rofi -dmenu -i -p "Bluetooth" -theme-str 'window {width: 400px;} listview {lines: 8;}')

[ -z "$chosen" ] && exit 0

if [[ "$chosen" == *"Turn Bluetooth Off"* ]]; then
    bluetoothctl power off
elif [[ "$chosen" == *"Turn Bluetooth On"* ]]; then
    bluetoothctl power on
elif [[ "$chosen" == *"Scan for New Devices"* ]]; then
    notify-send "Bluetooth" "Scanning for 5 seconds..."
    bluetoothctl --timeout 5 scan on >/dev/null 2>&1
    exec "$0"
else
    mac=$(echo "$chosen" | sed -E 's/.*\(([0-9A-Fa-f:]+)\)$/\1/')
    conn=$(bluetoothctl info "$mac" | awk '/Connected:/ {print $2}')
    if [[ "$conn" == "yes" ]]; then
        bluetoothctl disconnect "$mac"
    else
        bluetoothctl trust "$mac" >/dev/null 2>&1
        bluetoothctl pair "$mac" >/dev/null 2>&1
        bluetoothctl connect "$mac" || notify-send "Bluetooth" "Failed to connect to $mac"
    fi
fi
