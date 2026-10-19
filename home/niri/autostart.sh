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

# ── gnome-keyring: 创建/解锁无密码登录密钥环 ──
# Zed 等应用通过 Secret Service 存取凭据。SDDM 自动登录时 PAM 拿不到密码,
# 密钥环保持锁定 -> 每次启动都弹窗。这里用空密码创建并解锁 login 密钥环。
# 说明: 需要 --replace + --unlock, 且向 stdin 传一个换行 (空密码)。
if command -v gnome-keyring-daemon >/dev/null 2>&1; then
    printf '\n' | gnome-keyring-daemon --replace --unlock --components=secrets >/dev/null 2>&1
fi
