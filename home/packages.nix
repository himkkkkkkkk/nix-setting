{ lib, config, pkgs, unstable, ... }:

let
  # Koka 3.2.9 (unstable) + libuv, 供 std/async 使用。
  # 注意: koka 的 unix CC 配置寻找的是静态库 libuv.a
  # (源码 Options.hs: ccLibFile = \lib -> "lib" ++ lib ++ ".a"),
  # 而 nixpkgs 的 libuv 只提供 .so, 因此生成一个 GNU ld linker
  # script 充当 libuv.a, 指向真正的 libuv.so。
  kokaWithLibuv = pkgs.runCommand "koka-with-libuv" {
    nativeBuildInputs = [ pkgs.makeWrapper ];
  } ''
    mkdir -p $out/bin $out/lib
    printf 'INPUT(%s/lib/libuv.so)\n' ${pkgs.libuv} > $out/lib/libuv.a

    # 修补 kklib.h: glibc 2.44 的 features.h 已定义 _POSIX_C_SOURCE
    # (202405L), kklib.h 再次定义为 200809L 会产生 redefined 警告。
    # 这里复制一份 share 树并加上 #ifndef 保护。
    mkdir -p $out/share/koka
    cp -rL ${unstable.koka}/share/koka/v3.2.9 $out/share/koka/
    chmod -R u+w $out/share/koka/v3.2.9
    substituteInPlace $out/share/koka/v3.2.9/kklib/include/kklib.h \
      --replace-fail \
        '#define _POSIX_C_SOURCE     200809L' \
        '#ifndef _POSIX_C_SOURCE
#define _POSIX_C_SOURCE     200809L
#endif'

    makeWrapper ${unstable.koka}/bin/koka $out/bin/koka \
      --add-flags "--sharedir=$out/share/koka/v3.2.9" \
      --add-flags "--ccincdir=${pkgs.libuv.dev}/include" \
      --add-flags "--cclibdir=$out/lib" \
      --add-flags "--cclinkopts=-Wl,-rpath,${pkgs.libuv}/lib"

    ln -s ${unstable.koka}/bin/koka-plain $out/bin/koka-plain
  '';
in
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
    kokaWithLibuv                 # Koka 3.2.9 + libuv (std/async 可用)
    libuv                         # C 库, 供 koka 及其他项目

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
