{ lib, config, pkgs, ... }:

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

    # Desktop (X11)
    xmobar
    picom
    xsetroot
    volumeicon

    # Coding agent
    pi-coding-agent
  ];
}
