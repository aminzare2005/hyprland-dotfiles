#!/usr/bin/env bash

wifi_state=$(nmcli -fields WIFI g | tail -n 1 | xargs)
if [[ "$wifi_state" == "enabled" ]]; then
    toggle="󰖪  Disable Wi-Fi"
    networks=$(nmcli --fields "SECURITY,SIGNAL,IN-USE,SSID" device wifi list --rescan auto | tail -n +2 | awk '
    NF > 0 {
        in_use = ($0 ~ /\*/) ? " " : "  "
        sec = ($1 ~ /WPA|WEP/) ? "" : ""
        sig = $2 + 0
        icon = (sig >= 75) ? "󰤨" : (sig >= 50) ? "󰤥" : (sig >= 25) ? "󰤢" : "󰤟"
        sub(/^[^ ]+ +[0-9]+ +(\* )?/, "")
        gsub(/^ +| +$/, "")
        if (length($0) > 0 && !seen[$0]++) {
            printf "%s%s  %s  (%s%%)  %s\n", in_use, icon, $0, sig, sec
        }
    }')
else
    toggle="󰖩  Enable Wi-Fi"
    networks=""
fi

chosen=$(printf "%s\n%s" "$toggle" "$networks" | sed '/^$/d' | rofi -dmenu -i -p "Wi-Fi" -theme-str 'window {width: 400px;} listview {lines: 8;}')

[ -z "$chosen" ] && exit 0

if [[ "$chosen" == *"Disable Wi-Fi"* ]]; then
    nmcli radio wifi off
elif [[ "$chosen" == *"Enable Wi-Fi"* ]]; then
    nmcli radio wifi on
else
    ssid=$(echo "$chosen" | sed -E 's/^[ ]*[^ ]+  (.*)  \([0-9]+%\).*/\1/')
    saved=$(nmcli -g NAME connection show | grep -Fx "$ssid")
    if [[ -n "$saved" ]]; then
        nmcli connection up id "$ssid" || notify-send "Wi-Fi" "Failed to connect to $ssid"
    else
        if [[ "$chosen" == *""* ]]; then
            pass=$(rofi -dmenu -password -p "Password for $ssid" -theme-str 'window {width: 360px;} listview {lines: 0;}')
            [ -z "$pass" ] && exit 0
            nmcli device wifi connect "$ssid" password "$pass" || notify-send "Wi-Fi" "Failed to connect to $ssid"
        else
            nmcli device wifi connect "$ssid" || notify-send "Wi-Fi" "Failed to connect to $ssid"
        fi
    fi
fi
