local opt = vim.opt

-- UI
opt.termguicolors = true
opt.winborder = 'rounded'
opt.cmdheight = 0
opt.laststatus = 3

vim.api.nvim_set_hl(0, 'StatusLine', { bg = 'none' })
vim.api.nvim_set_hl(0, 'StatusLineNC', { bg = 'none' })

-- Files
opt.swapfile = false
opt.backup = false
opt.undofile = true

-- Display
opt.number = true
opt.relativenumber = true
opt.signcolumn = 'yes'
opt.colorcolumn = '0'
opt.scrolloff = 4
opt.wrap = false

-- Editing
opt.tabstop = 4
opt.softtabstop = 4
opt.shiftwidth = 4
opt.autoindent = true
opt.smartindent = true
opt.backspace = { 'start', 'eol', 'indent' }

-- Navigation
opt.startofline = false
opt.whichwrap = 'hl<>[,]'

-- Input
opt.mouse = 'a'
opt.clipboard:append('unnamedplus')

-- Search
opt.ignorecase = true
opt.smartcase = true
opt.incsearch = true
opt.hlsearch = true

-- Splits
opt.splitright = true
opt.splitbelow = true

-- Miscellaneous
opt.isfname:append('@-@')

-- Statusline
opt.statusline = ' [%{%mode()%}] | %t [%M] %Y %= row: %l col: %c '
