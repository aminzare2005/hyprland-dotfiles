#!/usr/bin/env bash

AC_PATH="/sys/class/power_supply/AC/online"
ECO_SCRIPT="$HOME/.config/hypr/scripts/ecomode.sh"

apply_power_state() {
    local online
    online=$(cat "$AC_PATH" 2>/dev/null || echo "1")
    if [[ "$online" == "0" ]]; then
        if [[ "$(powerprofilesctl get)" != "power-saver" ]]; then
            powerprofilesctl set power-saver
        fi
        "$ECO_SCRIPT" on
    else
        if [[ "$(powerprofilesctl get)" == "power-saver" ]]; then
            powerprofilesctl set balanced
        fi
        "$ECO_SCRIPT" off
    fi
}

last_state=$(cat "$AC_PATH" 2>/dev/null || echo "1")
apply_power_state

# Event-driven monitoring via upower (zero CPU polling)
upower --monitor | while read -r _; do
    cur_state=$(cat "$AC_PATH" 2>/dev/null || echo "1")
    if [[ "$cur_state" != "$last_state" ]]; then
        last_state="$cur_state"
        apply_power_state
    fi
done
