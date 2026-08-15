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
}
