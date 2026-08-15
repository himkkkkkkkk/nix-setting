#!/usr/bin/env bash
# niri autostart — random wallpaper from ~/Pictures/

# Wayland session env
export XDG_CURRENT_DESKTOP=niri
export XDG_SESSION_DESKTOP=niri
export XDG_SESSION_TYPE=wayland
export GTK_USE_PORTAL=1

# Random wallpaper from ~/Pictures/ (jpg, png, jpeg, webp)
WALLPAPER_DIR="$HOME/Pictures"
WALLPAPER=""
if [ -d "$WALLPAPER_DIR" ]; then
    WALLPAPER=$(find "$WALLPAPER_DIR" -maxdepth 1 -type f \( -iname '*.jpg' -o -iname '*.png' -o -iname '*.jpeg' -o -iname '*.webp' \) | shuf -n 1)
fi

if [ -n "$WALLPAPER" ] && [ -f "$WALLPAPER" ]; then
    swaybg -i "$WALLPAPER" -m fill &
else
    # Fallback: Catppuccin Mocha base color
    swaybg -c "#1e1e2e" &
fi

# Clipboard history
wl-paste --watch cliphist store &
