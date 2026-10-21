---
name: nixos-config
description: >
  Configure this NixOS system. Use whenever the task involves editing the Nix
  flake repo at /etc/nixos — adding packages, modules, services, fonts, desktop
  or home-manager options. Encodes the repo's layout and conventions.
---

# NixOS Configuration

You are configuring a NixOS system. Follow these rules:

- This is a Nix flake repo at `/etc/nixos` using `nixos-26.05` plus the
  `nixpkgs-unstable` input and `home-manager` (release-26.05).
- System modules live under `modules/`, home-manager modules under `home/`.
- `configuration.nix` and `home.nix` are thin entry points that only import
  sub-modules.
- Keep each module focused on a single concern (boot, desktop, network, shell,
  editor, etc.).
- Use `home.file` or `xdg.configFile` for dotfiles not covered by home-manager
  options.
- Packages are installed through home-manager `home.packages`; use the
  `unstable` specialArg for newer packages.
- Always run `nix flake check` after changes. Files must be `git add`-ed for
  flakes to see them.
- Prefer `lib.getExe pkgs.foo` over hardcoded binary paths.
- When adding packages, categorize them clearly with comments.
