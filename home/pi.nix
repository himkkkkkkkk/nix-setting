{ lib, config, pkgs, ... }:

let
  # Initial pi settings — written as a REAL writable file (activation),
  # so pi can register plugins, update model/changelog at runtime.
  # Only applied if the file is missing or is a read-only store symlink.
  initialSettings = builtins.toJSON {
    defaultProvider = "deepseek";
    defaultModel = "deepseek-v4-pro";
    defaultThinkingLevel = "high";
    theme = "kanagawa";
    showHardwareCursor = true;
    quietStartup = false;
    compaction.enabled = true;
    compaction.reserveTokens = 16384;
    compaction.keepRecentTokens = 20000;
    retry.enabled = true;
    retry.maxRetries = 3;
    warnings.anthropicExtraUsage = true;

    # Re-register installed plugins (they were installed but couldn't
    # be registered because settings.json was a read-only symlink)
    packages = [
      "git:github.com/DietrichGebert/ponytail"
      "npm:@juicesharp/rpiv-todo"
      "npm:pi-background-tasks"
      "npm:pi-subagents"
    ];
  };
in
{
  # Theme — read-only symlink is fine (static resource)
  home.file.".pi/agent/themes/kanagawa.json".source = ./pi/themes/kanagawa.json;

  # Prompt templates — read-only symlinks are fine (static resources)
  home.file.".pi/agent/prompts/config.md".source = ./pi/prompts/config.md;
  home.file.".pi/agent/prompts/coding.md".source = ./pi/prompts/coding.md;
  home.file.".pi/agent/prompts/beautify.md".source = ./pi/prompts/beautify.md;
  home.file.".pi/agent/prompts/websearch.md".source = ./pi/prompts/websearch.md;

  # Custom models — pi only reads this (reloads on /model), symlink is fine.
  # Adds DeepSeek's vision model not in pi's built-in list.
  home.file.".pi/agent/models.json".source = ./pi/models.json;

  # settings.json must be a REAL writable file — pi modifies it at runtime
  # (plugin registration, model selection, changelog version, etc.).
  # A store symlink is read-only and silently breaks `pi install`.
  home.activation.initPiSettings = lib.hm.dag.entryAfter [ "linkGeneration" ] ''
    # Replace a read-only store symlink (from the old .text approach) or
    # create the file on first run. Never clobber a real writable file.
    if [ ! -e "$HOME/.pi/agent/settings.json" ] || [ -L "$HOME/.pi/agent/settings.json" ]; then
      mkdir -p "$HOME/.pi/agent"
      rm -f "$HOME/.pi/agent/settings.json"
      cat > "$HOME/.pi/agent/settings.json" <<'EOF'
${initialSettings}
EOF
      chmod 600 "$HOME/.pi/agent/settings.json"
      echo "pi: wrote writable settings.json"
    fi
  '';
}
