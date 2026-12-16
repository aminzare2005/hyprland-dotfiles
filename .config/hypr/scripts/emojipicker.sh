#!/usr/bin/env bash

TONE="${1:-light}"

if [[ "$TONE" == "light" && -f "$HOME/.config/rofi/emojis-light.csv" ]]; then
    rofimoji --selector rofi --files "$HOME/.config/rofi/emojis-light.csv" --skin-tone neutral --action copy --clipboarder wl-copy || exit 0
else
    rofimoji --selector rofi --skin-tone "$TONE" --action copy --clipboarder wl-copy || exit 0
fi

sleep 0.12
wtype -M ctrl v -m ctrl
