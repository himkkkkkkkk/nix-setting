{ config, lib, pkgs, ... }:

{
  # Enable flakes and nix-command
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  # Allow unfree packages (NVIDIA drivers)
  nixpkgs.config.allowUnfree = true;

  # Chinese mirrors for faster package downloads
  nix.settings.substituters = [
    "https://mirrors.ustc.edu.cn/nix-channels/store"
    "https://mirror.sjtu.edu.cn/nix-channels/store"
    "https://cache.nixos.org/"
  ];

  # System-wide packages
  environment.systemPackages = with pkgs; [
    vim
    firefox
    git
    flatpak
  ];

  # Flatpak service
  services.flatpak.enable = true;

  # Maple Mono NF CN as system default font
  fonts.fontconfig.defaultFonts = {
    monospace = [ "MapleMono NF CN" ];
    sansSerif = [ "MapleMono NF CN" ];
  };
  fonts.packages = [ pkgs.maple-mono.NF-CN ];

  # Firefox browser
  programs.firefox.enable = true;

  system.stateVersion = "26.05";
}
