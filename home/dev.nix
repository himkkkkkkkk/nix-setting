{ lib, config, pkgs, ... }:

{
  # Git configuration
  programs.git = {
    enable = true;
    settings.user.name = "Himkkk";
    settings.user.email = "2794305264@qq.com";
  };
}
