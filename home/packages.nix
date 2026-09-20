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
    nerd-fonts.jetbrains-mono
    maple-mono.NF-CN
    ibm-plex

    # Coding agent & Node.js toolchain (from unstable channel)
    unstable.pi-coding-agent
    unstable.nodejs
    unstable.pnpm

    # Languages & toolchains
    (python3.withPackages (ps: with ps; [
      jupyter
      ipython
      pip
      kaggle
      huggingface-hub
    ]))
    uv
    cargo
    rustc
    clang
    cmake
    ghc
    hlint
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
