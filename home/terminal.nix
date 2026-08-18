{ lib, config, pkgs, ... }:

{
  # WezTerm — GPU-accelerated terminal emulator
  programs.wezterm = {
    enable = true;

    settings = {
      font_size = 14;
    };

    # extraConfig must return a table of settings to merge
    extraConfig = ''
      return {
        font = wezterm.font("MapleMono NF CN"),
      }
    '';
  };
}
