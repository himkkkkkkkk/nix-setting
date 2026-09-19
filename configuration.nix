{ config, lib, pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix

    # System modules
    ./modules/boot.nix
    ./modules/locale.nix
    ./modules/desktop.nix
    ./modules/network.nix
    ./modules/audio.nix
    ./modules/user.nix
    ./modules/system.nix
    ./modules/nvidia.nix
    ./modules/nix-ld.nix
    ./modules/fonts.nix
    ./modules/cuda.nix
  ];
}
