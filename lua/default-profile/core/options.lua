vim.cmd("let g:netrw_liststyle = 3")

local set = vim.opt

set.expandtab = true
set.smarttab = true
set.shiftwidth = 2
set.tabstop = 2
set.autoindent = true

set.hlsearch = true
set.incsearch = true
set.ignorecase = true
set.smartcase = true

set.splitbelow = true
set.splitright = true
set.wrap = false
set.scrolloff = 5
set.fileencoding = "utf-8"

set.termguicolors = true
set.background = "dark"
set.signcolumn = "yes"

set.mouse = "a"
set.cursorline = true
set.relativenumber = true
set.hidden = true

set.backspace = "indent,eol,start"
set.clipboard:append("unnamedplus")
