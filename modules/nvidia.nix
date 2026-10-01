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

  # Vulkan / OpenGL 运行时
  # 注意: /run/opengl-driver/lib 原本缺少 libvulkan.so (loader),
  # 这就是 wgpu/cubecl 报 "No possible adapter available" 的原因
  # (active_backends: 0x0)。把 vulkan-loader 放进 extraPackages 后,
  # /run/opengl-driver/lib/libvulkan.so.1 才存在。
  hardware.graphics = {
    enable = true;
    extraPackages = with pkgs; [
      vulkan-loader
    ];
  };
}
