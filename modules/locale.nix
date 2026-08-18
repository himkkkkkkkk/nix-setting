{ config, lib, pkgs, ... }:

{
  # Timezone & locale
  time.timeZone = "Asia/Shanghai";
  i18n.defaultLocale = "en_US.UTF-8";

  # Chinese input — Fcitx5 + Rime (小鹤双拼), Wayland frontend for niri
  i18n.inputMethod = {
    enable = true;
    type = "fcitx5";
    fcitx5 = {
      waylandFrontend = true;
      addons = with pkgs; [
        fcitx5-gtk
        fcitx5-rime
      ];
    };
  };

  # Environment for Wayland apps to pick up fcitx5
  environment.sessionVariables = {
    XMODIFIERS = "@im=fcitx";
    QT_IM_MODULES = "wayland;fcitx";
    SDL_IM_MODULE = "fcitx";
    GLFW_IM_MODULE = "ibus";
  };

  # Touchpad with natural scrolling
  services.libinput = {
    enable = true;
    touchpad.naturalScrolling = true;
  };
}
