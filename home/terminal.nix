{ lib, config, pkgs, ... }:

{
  # Kitty — 默认终端 (replaces WezTerm)
  programs.kitty = {
    enable = true;

    extraConfig = ''
      # 字体
      font_family "MapleMono NF CN"
      font_size 14.0

      # 光标
      # 光标: 不强制形状, 交给应用/编辑器控制 (vim normal=方块)
      cursor_blink_interval 0
      shell_integration enabled

      # ── 光标轨迹动画 (cursor trail) ──
            cursor_trail 1
      cursor_trail_decay 0.1 0.35
      cursor_trail_start_threshold 2

      # 主题 (Catppuccin Mocha 底色)
      background_opacity 0.95
      background #1e1e2e
      foreground #cdd6f4
      selection_background #45475a

      # 常用颜色
      active_border_color #cba6f7
      inactive_border_color #313244

      # 滚动缓冲
      scrollback_lines 10000
    '';
  };

  # WezTerm 保留安装（非默认），如需彻底移除可删除
  home.packages = [ pkgs.wezterm ];
}
