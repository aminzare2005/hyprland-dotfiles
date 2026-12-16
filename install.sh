#!/usr/bin/env bash
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "Installing required packages..."
sudo pacman -Syu --needed \
  hyprland waybar ghostty starship rofi swaync swayosd hyprsunset awww \
  hyprlock hypridle grim slurp wl-clipboard cliphist brightnessctl pamixer \
  playerctl bluez-utils rofimoji wtype xdg-desktop-portal-hyprland \
  hyprpolkitagent ttf-jetbrains-mono-nerd

echo "Copying configuration files..."
mkdir -p "$HOME/.config" "$HOME/.local/share/applications"
cp -rf "$DOTFILES_DIR/.config/"* "$HOME/.config/"
cp -rf "$DOTFILES_DIR/.local/share/applications/"* "$HOME/.local/share/applications/"

chmod +x "$HOME/.config/hypr/scripts/"*.sh "$HOME/.config/hypr/scripts/"*.py

echo "Done! Log out and select Hyprland at your login screen."
