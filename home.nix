{ lib, config, pkgs, ... }:

{
  imports = [
    ./home/packages.nix
    ./home/shell.nix
    ./home/editors.nix
    ./home/terminal.nix
    ./home/dev.nix
    ./home/display.nix
    ./home/pi.nix
    ./home/vim.nix
    ./home/dsh.nix
  ];

  home.username = "Kazusa";
  home.homeDirectory = "/home/Kazusa";
  home.stateVersion = "26.05";

  # LibreOffice: Wayland (niri) 下使用 GTK3 后端 + 英文拼写词典
  home.sessionVariables = {
    SAL_USE_VCLPLUGIN = "gtk3";
    DICPATH = "${pkgs.hunspellDicts.en_US}/share/hunspell";

    # Vulkan loader (libvulkan.so.1) 位于此目录。
    # cargo 构建的程序 (如 burn/cubecl 的 wgpu 应用) 不带 nix rpath,
    # 需要此变量才能 dlopen 到 libvulkan, 否则报
    # "No possible adapter available for backend"。
    LD_LIBRARY_PATH = "/run/opengl-driver/lib";

    # Hugging Face: 国内直连被墙, 使用镜像 + 加速下载
    # (若要改用代理, 删掉 HF_ENDPOINT 并设 HTTPS_PROXY=http://127.0.0.1:7897)
    HF_ENDPOINT = "https://hf-mirror.com";
    HF_HUB_ENABLE_HF_TRANSFER = "1";
  };

  # niri compositor config
  xdg.configFile."niri/config.kdl".source = ./home/niri/config.kdl;

  # niri autostart (random wallpaper from ~/Pictures/)
  home.file.".config/niri/autostart.sh" = {
    source = ./home/niri/autostart.sh;
    executable = true;
  };

  # waybar (status bar)
  xdg.configFile."waybar/config.jsonc".source = ./home/waybar/config.jsonc;
  xdg.configFile."waybar/style.css".source = ./home/waybar/style.css;

  # fuzzel (launcher)
  xdg.configFile."fuzzel/fuzzel.ini".source = ./home/fuzzel/fuzzel.ini;

  # mako (notifications)
  xdg.configFile."mako/config".source = ./home/mako/config;

  # Zed snippets (Typst math)
  xdg.configFile."zed/snippets/typst.json".source = ./home/zed/snippets/typst.json;

  # fcitx5 — Rime Xiaohe double pinyin (小鹤双拼)
  xdg.configFile."fcitx5/profile" = {
    source = ./home/fcitx5/profile;
    force = true;  # fcitx5 auto-generates this; ours wins
  };
  home.file.".local/share/fcitx5/rime/default.custom.yaml".source = ./home/fcitx5/rime/default.custom.yaml;
}
