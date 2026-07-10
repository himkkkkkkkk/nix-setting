{ lib, config, pkgs, ... }:

{
  # WezTerm — GPU-accelerated terminal emulator
  programs.wezterm = {
    enable = true;
    settings.font_size = 13;
  };
}
