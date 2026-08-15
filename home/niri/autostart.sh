#!/usr/bin/env bash
# niri autostart — random wallpaper from ~/Pictures/

# Cursor
export XCURSOR_THEME="Bibata-Modern-Classic"
export XCURSOR_SIZE=24

# Wayland session env
export XDG_CURRENT_DESKTOP=niri
export XDG_SESSION_DESKTOP=niri
export XDG_SESSION_TYPE=wayland
export GTK_USE_PORTAL=1

# Random wallpaper from ~/Pictures/ (jpg, png, jpeg, webp)
WALLPAPER_DIR="$HOME/Pictures"
if [ -d "$WALLPAPER_DIR" ] && [ -n "$(ls -A "$WALLPAPER_DIR" 2>/dev/null)" ]; then
    WALLPAPER=$(find "$WALLPAPER_DIR" -maxdepth 1 -type f \( -iname '*.jpg' -o -iname '*.png' -o -iname '*.jpeg' -o -iname '*.webp' \) | shuf -n 1)
fi

if [ -n "$WALLPAPER" ]; then
    swaybg -i "$WALLPAPER" -m fill &
fi

# Clipboard history
wl-paste --watch cliphist store &
