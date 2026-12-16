#!/usr/bin/env bash

if pgrep -x hyprsunset >/dev/null; then
    pkill -x hyprsunset
    notify-send "Night Light" "Off"
else
    if command -v hyprsunset >/dev/null 2>&1; then
        setsid -f hyprsunset -t 4500 >/dev/null 2>&1
        notify-send "Night Light" "On (4500K)"
    else
        notify-send "Night Light" "Please install hyprsunset first"
    fi
fi
