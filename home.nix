{ lib ,config, pkgs, ... }:

{
  # 注意修改这里的用户名与用户目录
  home.username = "Kazusa";
  home.homeDirectory = "/home/Kazusa";

  # 将当前配置目录中的文件导入 Nix store，并在 Home 目录下生成指向该 store 文件的符号链接
  # home.file.".config/i3/wallpaper.jpg".source = ./wallpaper.jpg;

  # 将 scripts 目录导入 Nix store，并在 Home 目录下递归生成指向 store 中的文件的符号链接
  # home.file.".config/i3/scripts" = {
  #   source = ./scripts;
  #   recursive = true;   # 递归整个文件夹
  #   executable = true;  # 将其中所有文件添加「执行」权限
  # };

  # 直接以 text 的方式，在 nix 配置文件中硬编码文件内容
  # home.file.".xxx".text = ''
  #     xxx
  # '';

  # 设置鼠标指针大小以及字体 DPI（适用于 4K 显示器）
  xresources.properties = {
    "Xcursor.size" = 8;
    "Xft.dpi" = 172;
  };

  # 通过 home.packages 安装一些常用的软件
  # 这些软件将仅在当前用户下可用，不会影响系统级别的配置
  # 建议将所有 GUI 软件，以及与 OS 关系不大的 CLI 软件，都通过 home.packages 安装
  home.packages = with pkgs;[
    # 如下是我常用的一些命令行工具，你可以根据自己的需要进行增删
    yazi # terminal file manager
    fastfetch

    # archives
    zip
    # xz
    unzip
    p7zip

    # utils
    ripgrep # recursively searches directories for a regex pattern
    jq # A lightweight and flexible command-line JSON processor
    yq-go # yaml processor https://github.com/mikefarah/yq
    eza # A modern replacement for ‘ls’
    fzf # A command-line fuzzy finder
    zoxide # A modern replacement for "cd"

    # networking tools
    # mtr # A network diagnostic tool
    # iperf3
    # dnsutils  # `dig` + `nslookup`
    # ldns # replacement of `dig`, it provide the command `drill`
    # aria2 # A lightweight multi-protocol & multi-source command-line download utility
    # socat # replacement of openbsd-netcat
    # nmap # A utility for network discovery and security auditing
    # ipcalc  # it is a calculator for the IPv4/v6 addresses

    # misc
    cowsay
    file
    which
    tree
    gnused
    gnutar
    gawk
    zstd
    gnupg

    # nix related
    #
    # it provides the command `nom` works just like `nix`
    # with more details log output
    nix-output-monitor

    # productivity
    hugo # static site generator
    glow # markdown previewer in terminal

    btop  # replacement of htop/nmon
    iotop # io monitoring
    iftop # network monitoring

    # system call monitoring
    strace # system call monitoring
    ltrace # library call monitoring
    lsof # list open files

    # system tools
    sysstat
    lm_sensors # for `sensors` command
    ethtool
    pciutils # lspci
    usbutils # lsusb

    # dolphin
    xmobar
    picom
    xsetroot
    # network-manager-applet
    volumeicon

    pi-coding-agent
  ];

  # git 相关配置
  programs.git = {
    enable = true;
    settings.user.name = "Himkkk";
    settings.user.email = "2794305264@qq.com";
  };

  # 启用 starship，这是一个漂亮的 shell 提示符
  programs.starship = {
    enable = true;
    # 自定义配置
    settings = {
      add_newline = false;
      aws.disabled = true;
      gcloud.disabled = true;
      line_break.disabled = true;
    };
  };

  # alacritty - 一个跨平台终端，带 GPU 加速功能
  # programs.alacritty = {
    # enable = true;
    # 自定义配置
    # settings = {
      # env.TERM = "xterm-256color";
      # font = {
        # size = 12;
        # draw_bold_text_with_bright_colors = true;
      # };
      # scrolling.multiplier = 5;
      # selection.save_to_clipboard = true;
    # };
  # };
  
  programs.wezterm = {
    enable = true;
    # enableZshIntergration = true;
  };

  # programs.bash = {
    # enable = true;
    # enableCompletion = true;
    # TODO 在这里添加你的自定义 bashrc 内容
    # bashrcExtra = ''
      # export PATH="$PATH:$HOME/bin:$HOME/.local/bin:$HOME/go/bin"
    # '';
  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;
  };

  programs.helix = {
    enable = true;  # 启用并安装 Helix[reference:6][reference:7]

    # 1. 使用 'settings' 配置 config.toml
    settings = {
      theme = "autumn_night_transparent"; # 设置主题[reference:8][reference:9]
      editor = {
        line-number = "relative";         # 使用相对行号[reference:10]
        cursor-shape = {                  # 设置不同模式下的光标形状[reference:11][reference:12]
          normal = "block";
          insert = "bar";
          select = "underline";
        };
        lsp = {
          display-messages = true;        # 显示 LSP 信息[reference:13]
        };
      };
      keys = {                            # 自定义快捷键[reference:14]
        insert = {
          "jk" = "normal mode";
        };
        normal = {
          esc = [ "collapse_selection" "keep_primary_selection" ];
          space = {
            q = ":q";
            # space = "file_picker";
            w = ":w";
          };
        };
      };
    };

    # 2. 使用 'languages' 配置 language.toml
    languages = {
      language = [
        {
          name = "nix";                  # 为 Nix 语言配置格式化工具[reference:15][reference:16]
          auto-format = true;
          formatter = {
            command = lib.getExe pkgs.nixfmt; # 推荐使用 nixfmt-rfc-style[reference:17][reference:18]
          };
        }
        # 可以继续为其他语言（如 Python, Rust）添加配置
      ];
    };

    # 3. 使用 'themes' 定义自定义主题
    themes = {
      autumn_night_transparent = {
        "inherits" = "autumn_night";     # 继承内置主题[reference:19][reference:20]
        "ui.background" = { };           # 使背景透明
      };
    };
  };
  
    # TODO 设置一些别名方便使用，你可以根据自己的需要进行增删
    # shellAliases = {
      # k = "kubectl";
    #  urldecode = "python3 -c 'import sys, urllib.parse as ul; print(ul.unquote_plus(sys.stdin.read()))'";
    #  urlencode = "python3 -c 'import sys, urllib.parse as ul; print(ul.quote_plus(sys.stdin.read()))'";
    # };


  # This value determines the Home Manager release that your
  # configuration is compatible with. This helps avoid breakage
  # when a new Home Manager release introduces backwards
  # incompatible changes.
  #
  # You can update Home Manager without changing this value. See
  # the Home Manager release notes for a list of state version
  # changes in each release.
  home.stateVersion = "26.05";
}
