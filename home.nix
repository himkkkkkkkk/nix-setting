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

  # fcitx5 input method — Rime with XiaoHe double pinyin (小鹤双拼)
  xdg.configFile."fcitx5/profile".source = ./home/fcitx5/profile;
  home.file.".config/fcitx5/rime" = {
    source = ./home/fcitx5/rime;
    recursive = true;
  };
}
