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

  # Starship — beautiful shell prompt
  programs.starship = {
    enable = true;
    settings = {
      add_newline = false;
      aws.disabled = true;
      gcloud.disabled = true;
      line_break.disabled = true;
    };
  };
}
