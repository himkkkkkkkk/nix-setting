{ lib, config, pkgs, ... }:

{
  # Xresources — cursor size & font DPI (4K display)
  xresources.properties = {
    "Xcursor.size" = 8;
    "Xft.dpi" = 172;
  };
}
