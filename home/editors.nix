{ lib, config, pkgs, ... }:

{
  # Helix — modal text editor
  programs.helix = {
    enable = true;

    settings = {
      theme = "autumn_night_transparent";
      editor = {
        line-number = "relative";
        cursor-shape = {
          normal = "block";
          insert = "bar";
          select = "underline";
        };
        lsp.display-messages = true;
      };
      keys = {
        insert."jk" = "normal mode";
        normal = {
          esc = [ "collapse_selection" "keep_primary_selection" ];
          space = {
            q = ":q";
            w = ":w";
          };
        };
      };
    };

    languages = {
      language = [
        {
          name = "nix";
          auto-format = true;
          formatter.command = lib.getExe pkgs.nixfmt;
        }
      ];
    };

    themes = {
      autumn_night_transparent = {
        "inherits" = "autumn_night";
        "ui.background" = { };
      };
    };
  };
}
