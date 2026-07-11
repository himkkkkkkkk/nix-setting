{ lib, config, pkgs, ... }:

let
  piDir = "${config.home.homeDirectory}/.pi/agent";
in
{
  # Pi coding agent — declarative configuration
  # Settings are written as text (not symlinked) so pi can still update
  # mutable fields like lastChangelogVersion at runtime.
  home.file.".pi/agent/settings.json".text = builtins.toJSON {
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
  };

  # Theme — symlinked from the nix store (read-only is fine for themes)
  home.file.".pi/agent/themes/kanagawa.json".source = ./pi/themes/kanagawa.json;

  # Prompt templates — type /config, /coding, /beautify in pi to expand
  home.file.".pi/agent/prompts/config.md".source = ./pi/prompts/config.md;
  home.file.".pi/agent/prompts/coding.md".source = ./pi/prompts/coding.md;
  home.file.".pi/agent/prompts/beautify.md".source = ./pi/prompts/beautify.md;

  # Skills — pi auto-loads these, or invoke via /skill:websearch
  home.file.".pi/agent/skills/websearch" = {
    source = ./pi/skills/websearch;
    recursive = true;
  };
}
