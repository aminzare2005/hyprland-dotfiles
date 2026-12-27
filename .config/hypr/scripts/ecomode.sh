#!/usr/bin/env bash
set -euo pipefail

mode="${1:-toggle}"
is_enabled=$(hyprctl getoption animations:enabled -j | grep -oE '"bool":\s*(true|false)' | awk '{print $2}')

enable_eco() {
    if [[ "$is_enabled" == "true" ]]; then
        hyprctl eval "hl.config({ animations = { enabled = false }, decoration = { blur = { enabled = false }, shadow = { enabled = false } } })" >/dev/null
        notify-send -u low "Eco Mode" "Enabled (Blur, Shadow & Animations OFF)"
    fi
}

disable_eco() {
    if [[ "$is_enabled" == "false" ]]; then
        hyprctl eval "hl.config({ animations = { enabled = true }, decoration = { blur = { enabled = true }, shadow = { enabled = true } } })" >/dev/null
        notify-send -u low "Eco Mode" "Disabled (Blur, Shadow & Animations ON)"
    fi
}

case "$mode" in
    on)  enable_eco ;;
    off) disable_eco ;;
    *)
        if [[ "$is_enabled" == "true" ]]; then
            enable_eco
        else
            disable_eco
        fi
        ;;
esac
