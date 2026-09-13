{ config, lib, pkgs, ... }:

let
  # amix/vimrc — The Ultimate vimrc (pinned commit)
  amix = pkgs.fetchFromGitHub {
    owner = "amix";
    repo = "vimrc";
    rev = "46294d589d15d2e7308cf76c58f2df49bbec31e8";
    hash = "sha256-g1appWgZlE27Rm8gorGp9B1c6UvGhg1bESgHk8umJ8g=";
  };
in
{
  programs.vim = {
    enable = true;

    # amix sources_non_forked 的 nixpkgs 对应
    plugins = with pkgs.vimPlugins; [
      nerdtree
      ctrlp-vim
      lightline-vim
      gruvbox
      vim-airline
      vim-fugitive
      vim-easymotion
      nerdcommenter
      auto-pairs
      tabular
      vim-gitgutter
      ale
      editorconfig-vim
      rust-vim
      vim-surround
    ];

    extraConfig = ''
      " ═══════════════════════════════════════════
      "  amix / The Ultimate vimrc
      "  ~/.vim_runtime 由 home-manager 部署
      " ═══════════════════════════════════════════
      set runtimepath+=~/.vim_runtime

      source ~/.vim_runtime/vimrcs/basic.vim
      source ~/.vim_runtime/vimrcs/filetypes.vim
      " 插件配置: 用 amix 的 plugins_config, 出错不中断 (插件由 nix 提供)
      try
        source ~/.vim_runtime/vimrcs/plugins_config.vim
      catch
      endtry
      try
        source ~/.vim_runtime/vimrcs/extended.vim
      catch
      endtry
    '';
  };

  # amix 运行时 (~/.vim_runtime) — vimrcs/ + my_plugins 等
  home.file.".vim_runtime" = {
    source = amix;
    recursive = true;
  };
}
