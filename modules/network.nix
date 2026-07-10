{ config, lib, pkgs, ... }:

{
  networking.hostName = "nixos";

  # NetworkManager for interactive connection management
  networking.networkmanager.enable = true;

  # Mihomo proxy (clash meta)
  services.mihomo = {
    enable = true;
    tunMode = true;
    configFile = "/etc/mihomo/config.yaml";
  };
}
