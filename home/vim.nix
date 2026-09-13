{ config, lib, pkgs, ... }:

let
  # amix/vimrc — The Ultimate vimrc (pinned commit)
  amix = pkgs.fetchFromGitHub {
    owner = "amix";
    repo = "vimrc";
    rev = "46294d589d15d2e7308cf76c58f2df49bbec31e8";
    hash = "sha256-g1appWgZlE27Rm8gorGp9B1c6UvGhg1bESgHk8umJ8g=";
  };

  # jskherman 的 UltiSnips typst snippets (pinned commit)
  typst-snippets = pkgs.fetchurl {
    url = "https://raw.githubusercontent.com/jskherman/dotfiles-v1/4d6d95a249d68c7ebc4b104375b04c53a42e9987/nvim/UltiSnips/typst.snippets";
    hash = "sha256-k1xpt/o3Gl03lsoou1XABTSYAQfYddtNL05Ry0nP3Ik=";
  };
in
{
  programs.vim = {
    enable = true;

    plugins = with pkgs.vimPlugins; [
      # ── amix sources_non_forked 的 nixpkgs 对应 ──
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

      # ── UltiSnips + typst 支持 ──
      ultisnips
      typst-vim
    ];

    extraConfig = ''
      " ═══════════════════════════════════════════
      "  amix / The Ultimate vimrc
      " ═══════════════════════════════════════════
      set runtimepath+=~/.vim_runtime

      source ~/.vim_runtime/vimrcs/basic.vim
      source ~/.vim_runtime/vimrcs/filetypes.vim
      try
        source ~/.vim_runtime/vimrcs/plugins_config.vim
      catch
      endtry
      try
        source ~/.vim_runtime/vimrcs/extended.vim
      catch
      endtry

      " ═══════════════════════════════════════════
      "  UltiSnips (typst snippets: jskherman)
      " ═══════════════════════════════════════════
      let g:UltiSnipsExpandTrigger="<Tab>"
      let g:UltiSnipsJumpForwardTrigger="<Tab>"
      let g:UltiSnipsJumpBackwardTrigger="<S-Tab>"
      let g:UltiSnipsSnippetDirectories=["UltiSnips"]

      " jskherman 的 math() 依赖 typst#in_mode(); typst-vim 只提供了
      " typst#in_markup, 所以这里自行实现: 判断光标是否在 $...$ 数学模式内
      function! typst#in_mode(mode) abort
        let l:line = getline('.')
        let l:col = col('.') - 1
        let l:before = strpart(l:line, 0, l:col)
        " 去掉转义的 \$
        let l:clean = substitute(l:before, '\\\$', '', 'g')
        let l:count = len(split(l:clean, '\$', 1)) - 1
        return (l:count % 2) == 1
      endfunction
    '';
  };

  # amix 运行时
  home.file.".vim_runtime" = {
    source = amix;
    recursive = true;
  };

  # jskherman 的 typst snippets → ~/.vim/UltiSnips/typst.snippets
  home.file.".vim/UltiSnips/typst.snippets".source = typst-snippets;
}
