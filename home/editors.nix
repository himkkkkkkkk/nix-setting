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
      # Koka (.kk): 编译器内建 LSP — 默认走 TCP 6061, 必须加 --lsstdio
      language-server.koka = {
        command = "koka";
        args = [ "--language-server" "--lsstdio" ];
      };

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
          name = "koka";
          scope = "source.koka";
          file-types = [ "kk" ];
          comment-token = "//";
          indent = { tab-width = 2; unit = "  "; };
          language-servers = [ "koka" ];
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


  # Helix: 预编译的 tree-sitter-koka 语法与查询 (无需运行时编译)
  home.file.".config/helix/runtime/grammars/koka.so".source =
    "${pkgs.tree-sitter-grammars.tree-sitter-koka}/parser";
  home.file.".config/helix/runtime/queries/koka" = {
    source = "${pkgs.tree-sitter-grammars.tree-sitter-koka}/queries";
    recursive = true;
  };
}
