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

  home.sessionVariables.NPM_CONFIG_PREFIX = "$HOME/.npm-global"; 
  home.sessionPath = [ "$HOME/.npm-global/bin" ];

  home.username = "Kazusa";
  home.homeDirectory = "/home/Kazusa";
  home.stateVersion = "26.05";

  # niri compositor config
  xdg.configFile."niri/config.kdl".source = ./home/niri/config.kdl;
}
