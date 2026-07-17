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

  # fcitx5 input method — XiaoHe double pinyin by default
  xdg.configFile."fcitx5/profile".source = ./home/fcitx5/profile;
  xdg.configFile."fcitx5/conf/pinyin.conf".source = ./home/fcitx5/pinyin.conf;
}
