{ config, lib, pkgs, ... }:

{
  # X11 (SDDM login screen runs on X11)
  services.xserver.enable = true;

  # Niri — scrollable-tiling Wayland compositor
  programs.niri.enable = true;

  # SDDM display manager with auto-login to niri
  services.displayManager.sddm.enable = true;
  services.displayManager.defaultSession = "niri";
  services.displayManager.autoLogin = {
    enable = true;
    user = "Kazusa";
  };

  # gnome-keyring: 供 Zed 等应用通过 Secret Service 存取凭据
  # (自动登录时 PAM 拿不到密码, 由 niri autostart 用空密码解锁)
  services.gnome.gnome-keyring.enable = true;
  security.pam.services.sddm.enableGnomeKeyring = true;
}
