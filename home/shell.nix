{ lib, config, pkgs, ... }:

{
  # Zsh — interactive shell with autosuggestion & syntax highlighting
  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    initContent = ''
      export GIT_KEY=REDACTED_GITHUB_TOKEN
      export KAGGLE_API_TOKEN=REDACTED_KAGGLE_TOKEN
    '';
  };

  # Starship — beautiful shell prompt (Catppuccin Mocha)
  programs.starship = {
    enable = true;
    settings = {
      add_newline = true;
      aws.disabled = true;
      gcloud.disabled = true;
      line_break.disabled = true;
      format = ''
        [┌](fg:#45475a)$directory$git_branch$git_status$python$rust$nix_shell$cmd_duration
        [└](fg:#45475a)$character'';

      directory = {
        style = "fg:#89b4fa bold";
        truncation_length = 3;
        truncate_to_repo = true;
      };

      git_branch = {
        style = "fg:#a6e3a1";
        symbol = " ";
      };

      git_status = {
        style = "fg:#fab387";
      };

      python = {
        style = "fg:#f9e2af";
        symbol = "󰌠 ";
      };

      rust = {
        style = "fg:#fab387";
        symbol = "󱘗 ";
      };

      nix_shell = {
        style = "fg:#89b4fa";
        symbol = "󱄅 ";
      };

      cmd_duration = {
        style = "fg:#6c7086";
        min_time = 2000;
      };

      character = {
        success_symbol = "[❯](fg:#cba6f7 bold)";
        error_symbol = "[❯](fg:#f38ba8 bold)";
      };
    };
  };
}
