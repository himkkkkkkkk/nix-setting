{ lib, config, pkgs, ... }:

{
  # Xresources — 与 niri scale 2.0 匹配 (96 * 2 = 192)
  # 若把 output scale 改成 1.5, 这里应改为 144, 否则 XWayland/X11
  # 应用会被重复缩放而发糊。
  xresources.properties = {
    "Xcursor.size" = 24;
    "Xft.dpi" = 192;
  };
}
