{ config, lib, pkgs, ... }:

{
  # 新版 nixpkgs 需要显式接受 NVIDIA 许可 (cudaPackages 是 unfree)
  nixpkgs.config.nvidia.acceptLicense = true;

  # CUDA 工具链 — 系统级可用
  environment.systemPackages = with pkgs; [
    cudaPackages.cudatoolkit   # nvcc + cuBLAS/cuFFT/cuSPARSE + runtime (12.9)
    cudaPackages.cudnn         # 深度学习原语库
  ];

  # 让 CMake / 构建脚本 / pip 找到 CUDA
  environment.sessionVariables = {
    CUDA_PATH = "${pkgs.cudaPackages.cudatoolkit}";
    CUDA_HOME = "${pkgs.cudaPackages.cudatoolkit}";
  };
}
