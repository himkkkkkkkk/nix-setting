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

      " ═══ vim-visual-multi — 多光标 ═══
      " Ctrl-N 选中当前词并添加下一光标, 默认按键已可用
      let g:VM_show_matches = 0
      let g:VM_maps = {}

      " ═══ vim-surround — 成对符号 ═══
      " 用法: ys+动作+符号  包裹; cs旧新 替换; ds+符号 删除
      " 例如: ys iw "  → 给当前词加双引号

      " ═══ vim-wildfire — 快速选中相邻文本 ═══
      " 默认: 普通模式按 <Enter> 从内向外扩展选区
      "      visual 模式按 <BS> 收缩, <Enter> 继续扩展
      " 需要时自定义:
      " nmap <SPACE> <Plug>(wildfire-fuel)
      " vmap <SPACE> <Plug>(wildfire-water)

      " ═══ fcitx.vim — 中英文输入自动切换 ═══
      " 退出 insert 模式自动切英文, 进入恢复中文
      if executable('fcitx5-remote')
        let g:fcitx5_remote = 'fcitx5-remote'
      endif

      " ═══ asyncomplete — LSP 自动补全 ═══
      " 输入时自动弹出补全菜单, Ctrl-N/Ctrl-P 或 ↑/↓ 选择, Enter 确认
      set completeopt=menuone,noinsert,noselect
      let g:asyncomplete_auto_popup = 1
      let g:asyncomplete_auto_completeopt = 1
      imap <C-Space> <Plug>(asyncomplete_force_refresh)
      " 注册 LSP 补全源 (跟随 vim-lsp)
      call asyncomplete#register_source(asyncomplete#sources#lsp#get_source_options({
            \ 'name': 'lsp',
            \ 'whitelist': ['*'],
            \ 'completor': function('asyncomplete#sources#lsp#completor'),
            \ }))
      " Tab 与 UltiSnips 共存: 有补全菜单时 Tab 选择, 无菜单时 Tab 展开 snippet
      inoremap <expr> <Tab> pumvisible() ? "\<C-n>" : "\<Tab>"
      inoremap <expr> <S-Tab> pumvisible() ? "\<C-p>" : "\<C-d>"
    '';
  };

  # UltiSnips snippet 文件 → ~/.vim/UltiSnips/typst.snippets
  home.file.".vim/UltiSnips/typst.snippets".source = ./vim/ultisnips/typst.snippets;
}
