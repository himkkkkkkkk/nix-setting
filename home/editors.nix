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
        insert.j.k = "normal_mode";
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
        {
          name = "python";
          auto-format = true;
          formatter.command = lib.getExe pkgs.ruff;
          formatter.args = ["format" "-"];
          language-servers = ["pyright"];
        }
        {
          name = "rust";
          auto-format = true;
          formatter.command = lib.getExe pkgs.rustfmt;
        }
        {
          name = "typst";
          auto-format = true;
          formatter.command = lib.getExe pkgs.typstyle;
        }
        {
          name = "latex";
          auto-format = true;
          formatter.command = lib.getExe pkgs.tex-fmt;
        }
        {
          name = "c";
          auto-format = true;
          formatter.command = "${pkgs.clang-tools}/bin/clang-format";
        }
        {
          name = "cpp";
          auto-format = true;
          formatter.command = "${pkgs.clang-tools}/bin/clang-format";
        }
        {
          name = "haskell";
          auto-format = true;
          formatter.command = lib.getExe pkgs.ormolu;
        }
        {
          name = "typescript";
          auto-format = true;
          formatter.command = lib.getExe pkgs.prettierd;
        }
        {
          name = "javascript";
          auto-format = true;
          formatter.command = lib.getExe pkgs.prettierd;
        }
        {
          name = "tsx";
          auto-format = true;
          formatter.command = lib.getExe pkgs.prettierd;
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
