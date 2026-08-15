{ config, lib, pkgs, ... }:

{
  # nix-ld — run unpatched binaries (non-NixOS ELF executables)
  programs.nix-ld.enable = true;

  # Common libraries for unpatched binaries
  programs.nix-ld.libraries = with pkgs; [
    stdenv.cc.cc
    zlib
    openssl
    glibc
  ];
}
