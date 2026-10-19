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
  # 该文件的 math() helper 调用 typst#in_mode(), 而 autoload 风格函数名
  # 无法在 vimrc 定义 (E746), typst-vim 也只在 autoload/typst.vim 提供别的函数,
  # 若我们另建同名 autoload 文件会遮蔽 typst-vim 的功能。
  # 故在构建时把依赖名改为普通函数 TypstInMath (vimrc 中定义)。
  typst-snippets = pkgs.runCommand "typst-ultisnips-snippets" { nativeBuildInputs = [ pkgs.python3 ]; } ''
    mkdir -p $out
    cp ${pkgs.fetchurl {
      url = "https://raw.githubusercontent.com/jskherman/dotfiles-v1/4d6d95a249d68c7ebc4b104375b04c53a42e9987/nvim/UltiSnips/typst.snippets";
      hash = "sha256-k1xpt/o3Gl03lsoou1XABTSYAQfYddtNL05Ry0nP3Ik=";
    }} $out/typst.snippets
    chmod u+w $out/typst.snippets

    # UltiSnips 4.0 的 context "math()" 是 Python 求值, 而 vim.eval()
    # 返回字符串 "0"/"1" —— bool("0") 为真, 导致上下文永远成立
    # (数学 snippet 在文本环境也触发)。此处改为 int() 转换。
    python3 - "$out/typst.snippets" <<'PY'
import sys
p = sys.argv[1]
s = open(p).read()
s = s.replace('typst#in_mode', 'TypstInMath')
s = s.replace(
    'return vim.eval(\'TypstInMath("math")\')',
    'return int(vim.eval(\'TypstInMath("math")\'))',
)
open(p, 'w').write(s)
PY
  '';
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
      lightline-ale

      # ── UltiSnips + typst 支持 ──
      ultisnips
      typst-vim

      # ── 中英输入自动切换 ──
      fcitx-vim

      # ── LSP + 自动补全 ──
      vim-lsp
      asyncomplete-vim
      asyncomplete-lsp-vim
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
      "  光标形状: normal=方块, insert=竖线
      " ═══════════════════════════════════════════
      set guicursor=n-v-c:block,i-ci-ve:ver25,r-cr:hor20,o:hor50
      " kitty/wezterm 等支持 DECSCUSR 的终端
      let &t_SI = "\e[5 q"   " insert: 竖线
      let &t_SR = "\e[3 q"   " replace: 下划线
      let &t_EI = "\e[1 q"   " normal: 方块

      " ═══════════════════════════════════════════
      "  UltiSnips — typst snippets (jskherman)
      " ═══════════════════════════════════════════
      let g:UltiSnipsExpandTrigger="<Tab>"
      let g:UltiSnipsJumpForwardTrigger="<Tab>"
      let g:UltiSnipsJumpBackwardTrigger="<S-Tab>"
      let g:UltiSnipsSnippetDirectories=["UltiSnips", "typst-extra"]

      " Koka: .kk 文件识别为 koka (供 vim-lsp 启用)
      au BufNewFile,BufRead *.kk setfiletype koka

      " jskherman snippets 的 math() helper 需要此函数:
      " 判断光标是否位于 $...$ 数学模式内 (普通函数名, 避免 E746)
      function! TypstInMath(mode) abort
        " 判断光标前是否处于 $...$ 内: 字面 $ 个数为奇数
        let l:before = strpart(getline('.'), 0, col('.') - 1)
        return (len(split(l:before, "\\$", 1)) - 1) % 2 == 1
      endfunction

      " ═══════════════════════════════════════════
      "  输入法: 退出 insert 自动切英文, 进入恢复中文
      "  (fcitx.vim 插件; 需要 fcitx5 在运行)
      " ═══════════════════════════════════════════
      if executable('fcitx5-remote')
        let g:fcitx5_remote = 'fcitx5-remote'
      endif

      " ═══════════════════════════════════════════
      "  LSP + 自动补全 (vim-lsp + asyncomplete)
      "  注意: 定制 vim 的 pack 插件在 vimrc 之后才加载,
      "  lsp# 函数必须在 VimEnter 之后调用 (否则 E117)
      " ═══════════════════════════════════════════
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
        " Koka (.kk) — 编译器内建 LSP (注意: 需要 --lsstdio, 否则默认走 TCP:6061)
        if executable('koka')
          call lsp#register_server({
                \ 'name': 'koka',
                \ 'cmd': {server_info->['koka', '--language-server', '--lsstdio']},
                \ 'allowlist': ['koka'],
                \ })
        endif
      endfunction
      autocmd VimEnter * ++once call s:register_lsp()

      " asyncomplete: 输入时自动弹出菜单
      " 不要映射 Tab (会与 UltiSnips 冲突); 用 C-n/C-p 选择, Enter/C-y 确认
      set completeopt=menuone,noinsert,noselect
      let g:asyncomplete_auto_popup = 1
      let g:asyncomplete_auto_completeopt = 1
      imap <C-Space> <Plug>(asyncomplete_force_refresh)

      " ALE: 补全 + Haskell 自动 lint (hlint)
      let g:ale_completion_enabled = 1

      " ═══════════════════════════════════════════
      "  Haskell: 自动启用 HLint (ALE 内置 linter)
      " ═══════════════════════════════════════════
      let g:ale_linters = {
            \ 'haskell': ['hlint', 'hls'],
            \ }
      " 输入时即自动检查, 延迟 500ms
      let g:ale_lint_on_text_changed = 'always'
      let g:ale_lint_delay = 500
      " 保存时也检查
      let g:ale_lint_on_save = 1

      " 可选: 保存时自动格式化 (ormolu) / 应用 hlint 建议
      let g:ale_fixers = {
            \ 'haskell': ['ormolu'],
            \ }
      " 取消下一行注释即可在保存时自动修复/格式化
      " let g:ale_fix_on_save = 1

      " 查看 ALE / HLint 信息 (amix 已占用 ,a/b/c/d/... 所以用 ,i 前缀)
      nmap <leader>id :ALEDetail<CR>
      nmap <leader>in :ALENext<CR>
      nmap <leader>ip :ALEPrevious<CR>
      nmap <leader>ie :ALEToggle<CR>
      nmap <leader>io :ALEDocumentation<CR>
      nmap <leader>il :ALELint<CR>

      " 显示 sign 栏 (ALE 警告标记可见)
      set signcolumn=yes
      " 光标停在该行时在命令行显示信息
      let g:ale_echo_cursor = 1

      " lightline 状态栏显示 ALE 计数 (E:0 W:1)
      let g:lightline = {
            \ 'active': {
            \   'left':  [['mode', 'paste'], ['readonly', 'filename', 'modified']],
            \   'right': [['lineinfo'], ['percent'], ['fileformat', 'fileencoding', 'filetype'], ['linter_checking', 'linter_errors', 'linter_warnings', 'linter_infos']],
            \ },
            \ 'component_function': {
            \   'linter_checking': 'lightline#ale#checking',
            \   'linter_infos': 'lightline#ale#infos',
            \   'linter_warnings': 'lightline#ale#warnings',
            \   'linter_errors': 'lightline#ale#errors',
            \ },
            \ }
      let g:lightline#ale#indicator_checking = "\uf110"
      let g:lightline#ale#indicator_warnings = "W:"
      let g:lightline#ale#indicator_errors = "E:"
      let g:lightline#ale#indicator_infos = "I:"
    '';
  };

  # amix 运行时
  home.file.".vim_runtime" = {
    source = amix;
    recursive = true;
  };

  # jskherman 的 typst snippets → ~/.vim/UltiSnips/typst.snippets
  home.file.".vim/UltiSnips/typst.snippets".source = "${typst-snippets}/typst.snippets";

  # 自定义补充 snippets (两个 tab stop 的 $..$ 等)
  home.file.".vim/typst-extra/typst.snippets".source = ./vim/typst-extra.snippets;
}
