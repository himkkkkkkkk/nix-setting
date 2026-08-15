{ lib, config, pkgs, ... }:

{
  # Zsh — interactive shell with autosuggestion & syntax highlighting
  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    initContent = ''
      # Load secrets from a local, gitignored file
      if [ -f "$HOME/.config/zsh/secrets.zsh" ]; then
        source "$HOME/.config/zsh/secrets.zsh"
      fi
    '';
  };

  # Starship — pure preset (minimal, like sindresorhus/pure)
  programs.starship = {
    enable = true;
    settings = {
      add_newline = false;
      aws.disabled = true;
      gcloud.disabled = true;
      format = "$directory$git_branch$git_status$line_break$character";

      directory = {
        style = "blue";
        truncation_length = 3;
        truncate_to_repo = true;
      };

      character = {
        success_symbol = "[❯](bold green)";
        error_symbol = "[❯](bold red)";
        vicmd_symbol = "[❮](bold green)";
      };

      git_branch = {
        format = "[$symbol$branch]($style) ";
        symbol = "";
        style = "bold";
      };

      git_status = {
        format = "[*$conflicted$stashed$deleted$renamed$modified$untracked]($style) ";
        style = "yellow";
      };
    };
  };
}
