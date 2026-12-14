local keymap = vim.keymap.set
local opts = { noremap = true }

-- General
keymap('n', '<leader><leader>', vim.cmd.Ex, opts)
keymap('n', '<leader>x', vim.cmd.so, opts)
keymap('n', '<leader>cd', ':lcd %:p:h<CR>', opts)

-- Escape
keymap({ 'i', 'v' }, 'fj', '<ESC>', opts)
keymap({ 'i', 'v' }, 'jf', '<ESC>', opts)
keymap({ 'i', 'v' }, 'FJ', '<ESC>', opts)
keymap({ 'i', 'v' }, 'JF', '<ESC>', opts)

-- Save and quit
keymap('n', '<leader>q', ':q<CR>', opts)
keymap('n', '<leader>Q', ':q!<CR>', opts)
keymap('n', '<leader>w', ':w<CR>', opts)
keymap('n', '<leader>W', ':w!<CR>', opts)

-- Undo
keymap('n', '<leader>u', function()
	vim.cmd.packadd('nvim.undotree')
	require('undotree').open()
end, opts)

-- Search
keymap('n', 'n', 'nzzzv', opts)
keymap('n', 'N', 'Nzzzv', opts)
keymap('n', '<C-d>', '<C-d>zz', opts)
keymap('n', '<C-u>', '<C-u>zz', opts)
keymap('n', '<leader>nh', ':nohlsearch<CR>', opts)
keymap('n', '<leader>s', ':%s/\\<<C-r><C-w>\\>//gI<Left><Left><Left>', opts)
keymap('n', '<leader>S', ':%s/\\<<C-r><C-w>\\>/<C-r><C-w>/gI<Left><Left><Left>', opts)

-- Indentation
keymap('v', '<', '<gv', opts)
keymap('v', '>', '>gv', opts)

-- Line movement
keymap('n', '<A-j>', ':m .+1<CR>==', opts)
keymap('n', '<A-k>', ':m .-2<CR>==', opts)
keymap('v', '<A-j>', ":m '>+1<CR>gv=gv", opts)
keymap('v', '<A-k>', ":m '<-2<CR>gv=gv", opts)

-- Clipboard
keymap({ 'n', 'v' }, '<leader>d', '"_d', opts)
keymap('v', '<leader>p', '"_dP', opts)

-- Terminal
keymap('n', '<leader>st', function()
	vim.cmd.new()
	vim.cmd.term()
	vim.cmd.startinsert()
	vim.cmd.wincmd('J')
	vim.api.nvim_win_set_height(0, 10)
end, opts)

keymap('t', '<C-q>', '<C-\\><C-N>:q<CR>', opts)
