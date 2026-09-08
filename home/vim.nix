{ config, lib, pkgs, ... }:

{
  programs.vim = {
    enable = true;
    # vim-full (default) — includes +python3 required by UltiSnips

    plugins = with pkgs.vimPlugins; [
      ultisnips       # Gilles Castel 式 snippet (iA 词内展开)
      vim-lsp         # LSP client
      vim-polyglot    # 语法高亮 + 语言检测
      vim-visual-multi # 多光标 (Ctrl-N)
      fcitx-vim       # 中文输入法自动切换 (fcitx)
      wildfire-vim    # 快速选择相邻文本
      vim-surround    # 成对符号包裹/删除/替换
      asyncomplete-vim # LSP 自动补全框架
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
      syntax on
      filetype plugin indent on
      set termguicolors
      set signcolumn=yes
      set clipboard=unnamedplus
      set scrolloff=4

      " ═══ UltiSnips — Gilles Castel 风格 ═══
      let g:UltiSnipsExpandTrigger="<Tab>"
      let g:UltiSnipsJumpForwardTrigger="<Tab>"
      let g:UltiSnipsJumpBackwardTrigger="<S-Tab>"
      let g:UltiSnipsSnippetDirectories=["UltiSnips"]

      " .typ 识别为 typst (加载 typst.snippets + tinymist LSP)
      au BufNewFile,BufRead *.typ setfiletype typst

      " ═══ vim-lsp ═══
      " 注意: 定制 vim 的插件(pack/start)在 vimrc 之后才加载,
      " 所以 lsp# 函数只能在 VimEnter 之后调用, 否则 E117.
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

      " 插件加载完成后注册所有 LSP (VimEnter 时 pack 已就绪)
      autocmd VimEnter * ++once call s:register_lsp()

      " ═══ asyncomplete — LSP 自动补全 ═══
      set completeopt=menuone,noinsert,noselect
      let g:asyncomplete_auto_popup = 1
      let g:asyncomplete_auto_completeopt = 1
      imap <C-Space> <Plug>(asyncomplete_force_refresh)
      inoremap <expr> <Tab> pumvisible() ? "\<C-n>" : "\<Tab>"
      inoremap <expr> <S-Tab> pumvisible() ? "\<C-p>" : "\<C-d>"

      " ═══ vim-visual-multi — 多光标 ═══
      let g:VM_show_matches = 0

      " ═══ vim-surround — ys/cs/ds 成对符号 ═══

      " ═══ vim-wildfire — 默认 Enter 扩展 / BS 收缩 ═══

      " ═══ fcitx.vim — insert 退出自动切英文 ═══
      if executable('fcitx5-remote')
        let g:fcitx5_remote = 'fcitx5-remote'
      endif
    '';
  };

  # UltiSnips snippet 文件 → ~/.vim/UltiSnips/typst.snippets
  home.file.".vim/UltiSnips/typst.snippets".source = ./vim/ultisnips/typst.snippets;
}
