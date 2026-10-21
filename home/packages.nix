{ lib, config, pkgs, unstable, ... }:

{
  home.packages = with pkgs; [
    # File manager
    yazi
    fastfetch

    # Archives
    zip
    unzip
    p7zip

    # CLI utilities
    ripgrep
    jq
    yq-go
    eza
    fzf
    zoxide

    # Networking
    inetutils

    # Misc
    cowsay
    file
    which
    tree
    gnused
    gnutar
    gawk
    zstd
    gnupg

    # Nix tooling
    nix-output-monitor

    # Productivity
    hugo
    glow
    ddgr

    # System monitoring
    btop
    iotop
    iftop

    # System call monitoring
    strace
    ltrace
    lsof

    # System tools
    sysstat
    lm_sensors
    ethtool
    pciutils
    usbutils

    # Desktop (Wayland/niri)
    waybar
    fuzzel
    mako
    swaylock
    xwayland-satellite
    swaybg
    cliphist
    wl-clipboard
    playerctl
    brightnessctl
    flameshot
    wlogout
    nautilus
    localsend
    papers
    libreoffice-fresh
    hunspellDicts.en_US
    vulkan-loader
    vulkan-tools
    nerd-fonts.jetbrains-mono
    maple-mono.NF-CN
    ibm-plex

    # Coding agent & Node.js toolchain (from unstable channel)
    unstable.pi-coding-agent
    unstable.deepseek-harness   # DeepSeek Harness (dsh)
    unstable.nodejs
    unstable.pnpm

    # Languages & toolchains
    (python3.withPackages (ps: with ps; [
      jupyter
      ipython
      pip
      kaggle
      huggingface-hub
      hf-transfer        # 加速 hf 下载 (配 HF_HUB_ENABLE_HF_TRANSFER=1)
    ]))
    uv
    cargo
    rustc
    clang
    cmake
    ghc
    hlint
    koka                 # Koka 函数式语言 (含内建 LSP)

    # R + 常用包 (含 ggplot2 等; rWrapper 会自动设置 R_LIBS)
    (rWrapper.override {
      packages = with rPackages; [
        survey
        sampling
        # tidyverse 核心
        ggplot2
        dplyr
        tidyr
        readr
        purrr
        tibble
        stringr
        forcats
        # 数据处理
        data_table
        lubridate
        janitor
        # 绘图扩展
        patchwork
        scales
        # 报告 / 文档 (knit → PDF/HTML)
        knitr
        rmarkdown
        # LSP (vim-lsp 自动检测) 与 Jupyter 内核
        languageserver
        IRkernel
      ];
    })
    radian               # 更好的 R 控制台 (语法高亮/补全)
    texlive.combined.scheme-full
    typst
    zed-editor

    # LSP servers (auto-detected by Helix)
    pyright                       # Python
    rust-analyzer                 # Rust
    clang-tools                   # C/C++ (clangd)
    haskell-language-server       # Haskell
    typescript-language-server    # TypeScript/JavaScript
    tinymist                      # Typst
    texlab                        # LaTeX

    # Formatters
    ruff               # Python (also linter)
    rustfmt            # Rust
    ormolu             # Haskell
    prettierd          # TypeScript/JavaScript
    typstyle           # Typst
    tex-fmt            # LaTeX
  ];
}
