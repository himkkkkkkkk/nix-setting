{ lib, config, pkgs, ... }:

{
  imports = [
    ./home/packages.nix
    ./home/shell.nix
    ./home/editors.nix
    ./home/terminal.nix
    ./home/dev.nix
    ./home/display.nix
    ./home/pi.nix
  ];

  home.username = "Kazusa";
  home.homeDirectory = "/home/Kazusa";
  home.stateVersion = "26.05";
}
