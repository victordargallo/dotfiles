-- keymaps.lua
-- victordargallo - (c) GNU GPLv3 2026
-- mappings file for neovim

local map  = vim.keymap.set
local opts = { noremap = true, silent = true }

-- keep selection when indenting
map('v', '<', '<gv', opts)
map('v', '>', '>gv', opts)

-- Delete single character without copying to clipboard
vim.keymap.set({ 'n', 'v' }, 'x', '"_x', { desc = 'Delete character without saving to register' })

-- Paste over visual selection without losing/overwriting the copied text
vim.keymap.set('x', 'p', 'P', { desc = 'Paste without overwriting clipboard' })

-- slide lines up and down
map('v', '<A-j>', ":m '>+1<CR>gv=gv", { silent = true, desc = 'Move selection down' })
map('v', '<A-k>', ":m '<-2<CR>gv=gv", { silent = true, desc = 'Move selection up' })

map('n', '<A-j>', ':m .+1<CR>==', { silent = true, desc = 'Move line down' })
map('n', '<A-k>', ':m .-2<CR>==', { silent = true, desc = 'Move line up' })

map('i', '<A-j>', '<Esc>:m .+1<CR>==gi', { silent = true, desc = 'Move line down' })
map('i', '<A-k>', '<Esc>:m .-2<CR>==gi', { silent = true, desc = 'Move line up' })

-- fast global substitute
map('n', 'S', ':%s//g<Left><Left>', { desc = 'Global search and replace' })

-- uppercase current word in Normal and Insert modes
map('n', '<C-y>', 'viwU<Esc>',  { desc = 'Uppercase word (normal mode)' })
map('i', '<C-y>', '<Esc>viwUi', { desc = 'Uppercase word (insert mode)' })

-- toggle spell checking
map('n', '<leader>sp', ':setlocal spell!<CR>', { silent = true, desc = 'Toggle spell check' })

-- quick access to Neovim configuration entrypoint
map('n', '<leader>.', ':e $MYVIMRC<CR>', { desc = 'Open init configuration' })

-- embedded terminal shortcuts
map('n', '<leader>tv', ':vnew | term<CR>',   { desc = 'Open terminal in vertical split' })
map('n', '<leader>th', ':split | term<CR>',  { desc = 'Open terminal in horizontal split' })
map('n', '<leader>tt', ':tabnew | term<CR>', { desc = 'Open terminal in new tab' })

-- exit terminal mode to normal mode using escape
map('t', '<Esc>', '<C-\\><C-n>', { desc = 'Exit terminal mode' })

-- navigate directly from terminal mode to other splits with ctrl + h/j/k/l
map('t', '<C-h>', '<C-\\><C-n><C-w>h', { desc = 'Focus left window from terminal' })
map('t', '<C-j>', '<C-\\><C-n><C-w>j', { desc = 'Focus lower window from terminal' })
map('t', '<C-k>', '<C-\\><C-n><C-w>k', { desc = 'Focus upper window from terminal' })
map('t', '<C-l>', '<C-\\><C-n><C-w>l', { desc = 'Focus right window from terminal' })

-- split creation
map('n', '<leader>v', '<C-w>v', { desc = 'Split window vertically' })
map('n', '<leader>h', '<C-w>s', { desc = 'Split window horizontally' })
map('n', '<leader>=', '<C-w>=', { desc = 'Equally size all windows' })

-- navigate between splits without C-w prefix
map('n', '<C-h>', '<C-w>h', { desc = 'Focus left window' })
map('n', '<C-j>', '<C-w>j', { desc = 'Focus lower window' })
map('n', '<C-k>', '<C-w>k', { desc = 'Focus upper window' })
map('n', '<C-l>', '<C-w>l', { desc = 'Focus right window' })

-- list all active buffers
map('n', '<leader>bb', ':buffers<CR>:buffer<Space>', { desc = 'List and switch buffers' })

-- browse files in the current working directory
map('n', '<leader><Space>', ':e <C-d>', { desc = 'Explore current directory files' })

-- save file as sudo on files that require root permission
map('c', 'w!!', "execute 'silent! write !sudo tee % >/dev/null' <bar> edit!", {})

-- compile and preview commands
map('n', '<leader>dc', ':w! | !~/.local/bin/scripts/compiler "%"<CR>', { desc = 'Run build/compiler script' })
map('n', '<leader>dp', ':!~/.local/bin/scripts/opout %<CR><CR>', { desc = 'Open document output preview' })
