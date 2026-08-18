{ lib, config, pkgs, ... }:

{
  # WezTerm — GPU-accelerated terminal emulator
  programs.wezterm = {
    enable = true;
    settings = {
      font_size = 14;
      font = {
        family = "MapleMono NF CN";
        harfbuzz_features = [ "calt=1" "clig=1" "liga=1" ];
      };
    };
  };
}
