# NixOS Configuration

You are configuring a NixOS system. Follow these rules:

- This is a Nix flake repo at `/etc/nixos` using `nixos-26.05` and `home-manager` (release-26.05).
- System modules live under `modules/`, home-manager modules under `home/`.
- `configuration.nix` and `home.nix` are thin entry points that only import sub-modules.
- Keep each module focused on a single concern (boot, desktop, network, shell, editor, etc.).
- Use `home.file` or `xdg.configFile` for dotfiles not covered by home-manager options.
- Always run `nix flake check` after changes. Files must be `git add`-ed for flakes to see them.
- Prefer `lib.getExe pkgs.foo` over hardcoded binary paths.
- When adding packages, categorize them clearly with comments.
