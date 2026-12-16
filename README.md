# Twilight Slate Hyprland Dotfiles

Personal **Hyprland** desktop configuration on **CachyOS / Arch Linux**, styled with a translucent Twilight Slate (`#1e2030`) theme, lavender/peach accents (`#b4befe` / `#fab387`), floating Ghostty terminal, and custom Rofi menus.

## Structure

- `.config/hypr/` — Hyprland (`hyprland.lua` for 0.57+), `hyprlock`, `hypridle`, wallpaper, and custom scripts (`wifimenu`, `bluetoothmenu`, `volumemenu`, `brightnessmenu`, `powermenu`, `powerprofilemenu`, `nightlight`, `emojipicker`, `media.py`)
- `.config/waybar/` — Containerless floating-pill top bar (`config.jsonc`, `style.css`)
- `.config/ghostty/` — Floating centered translucent terminal (`94 × 26`)
- `.config/fastfetch/` — Minimal fetch layout + custom avatar (`avatar.png`)
- `.config/starship.toml` & `.config/fish/` — Prompt and Fish shell aliases (`ff`)
- `.config/rofi/` — Twilight Rofi theme and light skin-tone emoji dataset
- `.config/swaync/` & `.config/swayosd/` — Notification center and volume/brightness OSD
- `.config/gtk-3.0/` & `.config/gtk-4.0/` — `Breeze-Dark` theme settings

## Restore on a Fresh System

```bash
git clone <YOUR_REPO_URL> ~/dotfiles
cd ~/dotfiles
chmod +x install.sh
./install.sh
```

## Key Shortcuts (`Win` = `Super`)

| Shortcut | Action |
| :--- | :--- |
| `Win + Enter` | Open Ghostty (`ff` for `fastfetch`) |
| `Win + Space` | App launcher (`rofi`) |
| `Win + .` / `Win + Shift + .` | Emoji picker (light skin-tone / ask tone) |
| `Win + Q` / `Win + F` / `Win + V` | Close / Fullscreen / Float window |
| `Win + S` / `Win + Shift + S` | Toggle / Move to Scratchpad |
| `Win + Ctrl + Left/Right` | Previous / Next workspace |
| `Win + 1..9` | Switch workspace |
| `Print` | Area screenshot to clipboard |
| `Alt + Shift` | Switch keyboard layout (`us` ↔ `ir`) |
