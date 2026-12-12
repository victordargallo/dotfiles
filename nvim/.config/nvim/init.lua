-- init.lua
-- victordargallo - (c) GNU GPLv3 2026
-- main config file for nvim

-- leader key
vim.g.mapleader = ','
vim.g.maplocalleader = ','

require('core.options')
require('core.keymaps')
require('core.autocmds')

-- highlight everything beyond column 80
vim.api.nvim_set_hl(0, "ColorColumn", { bg = "#202020" })
vim.opt.colorcolumn = table.concat(vim.fn.range(81, 336), ",")

-- bootstrap and install lazy.nvim package manager
local lazypath = vim.fn.stdpath('data') .. '/lazy/lazy.nvim'
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    'git',
    'clone',
    '--filter=blob:none',
    'https://github.com/folke/lazy.nvim.git',
    '--branch=stable',
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

require('lazy').setup('plugins')
