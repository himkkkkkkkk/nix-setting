{ config, lib, pkgs, ... }:

{
  # Timezone & locale
  time.timeZone = "Asia/Shanghai";
  i18n.defaultLocale = "en_US.UTF-8";

  # Chinese input method (fcitx5 + pinyin)
  i18n.inputMethod = {
    enable = true;
    type = "fcitx5";
    fcitx5.addons = with pkgs; [
      qt6Packages.fcitx5-chinese-addons   # pinyin, shuangpin, wubi
      fcitx5-gtk                          # GTK app support
      qt6Packages.fcitx5-qt               # Qt6/KDE app support
    ];
  };

  # Touchpad with natural scrolling
  services.libinput = {
    enable = true;
    touchpad.naturalScrolling = true;
  };
}
