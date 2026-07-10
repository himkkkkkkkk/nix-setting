{ config, lib, pkgs, ... }:

{
  # System-wide zsh (also used as shell for user Kazusa)
  programs.zsh.enable = true;

  users.users.Kazusa = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];
    packages = with pkgs; [
      tree
      zsh
    ];
    shell = pkgs.zsh;
  };
}
