{ config, lib, pkgs, ... }:

{
  # NVIDIA GPU drivers
  services.xserver.videoDrivers = [ "nvidia" ];

  hardware.nvidia = {
    # Required for modesetting/wayland
    modesetting.enable = true;

    # Use open-source kernel modules (recommended for Turing+ GPUs)
    open = true;

    # NVIDIA settings GUI
    nvidiaSettings = true;

    # Stable driver branch
    package = config.boot.kernelPackages.nvidiaPackages.stable;
  };
}
