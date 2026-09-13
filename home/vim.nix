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

      # ── 保留: LSP / 补全 / snippet 栈 ──
      ultisnips
      vim-lsp
      vim-polyglot
      vim-visual-multi
      fcitx-vim
      wildfire-vim
      asyncomplete-vim
      asyncomplete-lsp-vim
    ];

    settings = {
      number = true;
      relativenumber = true;
      expandtab = true;
      shiftwidth = 2;
      tabstop = 2;
      hidden = true;
      ignorecase = true;
      smartcase = true;
      undofile = true;
    };

    extraConfig = ''
      " ═══════════════════════════════════════════
      "  amix / The Ultimate vimrc  (基础配置)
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

      " ═══════════════════════════════════════════
      "  以下为本地扩展 (snippet / LSP / 多光标)
      " ═══════════════════════════════════════════

      " ── UltiSnips ──
      let g:UltiSnipsExpandTrigger="<Tab>"
      let g:UltiSnipsJumpForwardTrigger="<Tab>"
      let g:UltiSnipsJumpBackwardTrigger="<S-Tab>"
      let g:UltiSnipsSnippetDirectories=["UltiSnips"]

      au BufNewFile,BufRead *.typ setfiletype typst

      " ── vim-lsp (须在 VimEnter 后注册) ──
      function! s:on_lsp_buffer_enabled() abort
        setlocal omnifunc=lsp#complete
        setlocal signcolumn=yes
        nmap <buffer> gd <plug>(lsp-definition)
        nmap <buffer> gr <plug>(lsp-references)
        nmap <buffer> gi <plug>(lsp-implementation)
        nmap <buffer> K  <plug>(lsp-hover)
        nmap <buffer> <leader>rn <plug>(lsp-rename)
        nmap <buffer> ]g <plug>(lsp-next-diagnostic)
        nmap <buffer> [g <plug>(lsp-previous-diagnostic)
      endfunction

      augroup lsp_install_au
        au!
        autocmd User lsp_buffer_enabled call s:on_lsp_buffer_enabled()
      augroup END

      function! s:register_lsp() abort
        if executable('pyright-langserver')
          call lsp#register_server({
                \ 'name': 'pyright',
                \ 'cmd': {server_info->['pyright-langserver', '--stdio']},
                \ 'allowlist': ['python'],
                \ })
        endif
        if executable('rust-analyzer')
          call lsp#register_server({
                \ 'name': 'rust-analyzer',
                \ 'cmd': {server_info->['rust-analyzer']},
                \ 'allowlist': ['rust'],
                \ })
        endif
        if executable('clangd')
          call lsp#register_server({
                \ 'name': 'clangd',
                \ 'cmd': {server_info->['clangd']},
                \ 'allowlist': ['c', 'cpp'],
                \ })
        endif
        if executable('typescript-language-server')
          call lsp#register_server({
                \ 'name': 'typescript-language-server',
                \ 'cmd': {server_info->['typescript-language-server', '--stdio']},
                \ 'allowlist': ['javascript', 'typescript', 'typescriptreact'],
                \ })
        endif
        if executable('tinymist')
          call lsp#register_server({
                \ 'name': 'tinymist',
                \ 'cmd': {server_info->['tinymist']},
                \ 'allowlist': ['typst'],
                \ })
        endif
        if executable('texlab')
          call lsp#register_server({
                \ 'name': 'texlab',
                \ 'cmd': {server_info->['texlab']},
                \ 'allowlist': ['tex'],
                \ })
        endif
        if executable('haskell-language-server')
          call lsp#register_server({
                \ 'name': 'haskell-language-server',
                \ 'cmd': {server_info->['haskell-language-server', '--lsp']},
                \ 'allowlist': ['haskell'],
                \ })
        endif
      endfunction

      autocmd VimEnter * ++once call s:register_lsp()

      " ── asyncomplete (不要映射 Tab) ──
      set completeopt=menuone,noinsert,noselect
      let g:asyncomplete_auto_popup = 1
      let g:asyncomplete_auto_completeopt = 1
      imap <C-Space> <Plug>(asyncomplete_force_refresh)

      " ── 其它 ──
      let g:VM_show_matches = 0
      if executable('fcitx5-remote')
        let g:fcitx5_remote = 'fcitx5-remote'
      endif
    '';
  };

  # amix 运行时 (~/.vim_runtime) — vimrcs/ + my_plugins 等
  home.file.".vim_runtime" = {
    source = amix;
    recursive = true;
  };

  # UltiSnips snippet 文件
  home.file.".vim/UltiSnips/typst.snippets".source = ./vim/ultisnips/typst.snippets;
}
