{ config, lib, pkgs, ... }:

{
  programs.vim = {
    enable = true;
    # vim-full (default) — includes +python3 required by UltiSnips

    plugins = with pkgs.vimPlugins; [
      ultisnips       # Gilles Castel 式 snippet (iA 词内展开)
      vim-lsp         # LSP client
      vim-polyglot    # 语法高亮 + 语言检测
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
      syntax on
      filetype plugin indent on
      set termguicolors
      set signcolumn=yes
      set clipboard=unnamedplus
      set scrolloff=4

      " ═══ UltiSnips — Gilles Castel 风格 (iA 词内自动展开) ═══
      let g:UltiSnipsExpandTrigger="<Tab>"
      let g:UltiSnipsJumpForwardTrigger="<Tab>"
      let g:UltiSnipsJumpBackwardTrigger="<S-Tab>"
      let g:UltiSnipsSnippetDirectories=["UltiSnips"]

      " .typ 文件识别为 typst，从而加载 typst.snippets
      au BufNewFile,BufRead *.typ setfiletype typst

      " ═══ vim-lsp — 常用 LSP ═══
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

      " Python
      if executable('pyright-langserver')
        au User lsp_buffer_enabled call lsp#register_server({
              \ 'name': 'pyright',
              \ 'cmd': {server_info->['pyright-langserver', '--stdio']},
              \ 'allowlist': ['python'],
              \ })
      endif
      " Rust
      if executable('rust-analyzer')
        au User lsp_buffer_enabled call lsp#register_server({
              \ 'name': 'rust-analyzer',
              \ 'cmd': {server_info->['rust-analyzer']},
              \ 'allowlist': ['rust'],
              \ })
      endif
      " C/C++
      if executable('clangd')
        au User lsp_buffer_enabled call lsp#register_server({
              \ 'name': 'clangd',
              \ 'cmd': {server_info->['clangd']},
              \ 'allowlist': ['c', 'cpp'],
              \ })
      endif
      " TypeScript / JavaScript
      if executable('typescript-language-server')
        au User lsp_buffer_enabled call lsp#register_server({
              \ 'name': 'typescript-language-server',
              \ 'cmd': {server_info->['typescript-language-server', '--stdio']},
              \ 'allowlist': ['javascript', 'typescript', 'typescriptreact'],
              \ })
      endif
      " Typst
      if executable('tinymist')
        au User lsp_buffer_enabled call lsp#register_server({
              \ 'name': 'tinymist',
              \ 'cmd': {server_info->['tinymist']},
              \ 'allowlist': ['typst'],
              \ })
      endif
      " LaTeX
      if executable('texlab')
        au User lsp_buffer_enabled call lsp#register_server({
              \ 'name': 'texlab',
              \ 'cmd': {server_info->['texlab']},
              \ 'allowlist': ['tex'],
              \ })
      endif
      " Haskell
      if executable('haskell-language-server')
        au User lsp_buffer_enabled call lsp#register_server({
              \ 'name': 'haskell-language-server',
              \ 'cmd': {server_info->['haskell-language-server', '--lsp']},
              \ 'allowlist': ['haskell'],
              \ })
      endif
    '';
  };

  # UltiSnips snippet 文件 → ~/.vim/UltiSnips/typst.snippets
  home.file.".vim/UltiSnips/typst.snippets".source = ./vim/ultisnips/typst.snippets;
}
