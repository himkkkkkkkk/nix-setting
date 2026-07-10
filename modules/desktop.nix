{ config, lib, pkgs, ... }:

{
  # X11 windowing system
  services.xserver.enable = true;

  # KDE Plasma 6 desktop
  services.desktopManager.plasma6.enable = true;

  # SDDM display manager with auto-login
  services.displayManager.sddm.enable = true;
  services.displayManager.autoLogin = {
    enable = true;
    user = "Kazusa";
  };
}
