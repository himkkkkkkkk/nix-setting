{ config, lib, pkgs, ... }:

{
  # Timezone & locale
  time.timeZone = "Asia/Shanghai";
  i18n.defaultLocale = "en_US.UTF-8";

  # Touchpad with natural scrolling
  services.libinput = {
    enable = true;
    touchpad.naturalScrolling = true;
  };
}
