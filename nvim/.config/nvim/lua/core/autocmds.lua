-- autocmds.lua
-- victordargallo - (c) GNU GPLv3 2026
-- autocommand definitions

local augroup = vim.api.nvim_create_augroup
local autocmd = vim.api.nvim_create_autocmd

-- formatting on save
local format_group = augroup('FormatGroup', { clear = true })

-- strip trailing whitespace and empty lines at the end of file on save.
-- append a final newline for .c and .h files if missing.
autocmd('BufWritePre', {
  group = format_group,
  pattern = '*',
  callback = function()
    local currPos = vim.fn.getpos('.')
    vim.cmd('silent! %s/\\s\\+$//e')
    vim.cmd('silent! %s/\\n\\+\\%$//e')
    local filetype = vim.bo.filetype
    if filetype == 'c' or filetype == 'h' then
      vim.cmd('silent! %s/\\%$/\\r/e')
    end
    vim.fn.cursor(currPos[2], currPos[3])
  end,
})

-- filetype-specific hooks and skeleton templates
local filetype_group = augroup('FileTypeGroup', { clear = true })

-- auto-wrap text for latex files
autocmd({ 'BufRead', 'BufNewFile' }, {
  group = filetype_group,
  pattern = '*.tex',
  callback = function()
    vim.opt_local.textwidth = 80
    vim.opt_local.formatoptions:append('t')   -- auto-wrap text while typing
    vim.opt_local.wrap = true                 -- visual wrap for long lines
  end,
})

-- clean up auxiliary latex build files on exit
autocmd('VimLeave', {
  group = filetype_group,
  pattern = '*.tex',
  command = 'silent !latexmk -c %',
})

autocmd('BufNewFile', {
  group = filetype_group,
  pattern = '*.c',
  command = '0r ~/.config/nvim/templates/skeleton.c',
})

autocmd('BufNewFile', {
  group = filetype_group,
  pattern = '*.tex',
  command = '0r ~/.config/nvim/templates/skeleton.tex',
})

autocmd('BufNewFile', {
  group = filetype_group,
  pattern = '*.java',
  command = '0r ~/.config/nvim/templates/skeleton.java',
})

-- dynamic template for new c header files with include guards
autocmd('BufNewFile', {
  group = filetype_group,
  pattern = '*.h',
  callback = function()
    local filename = vim.fn.expand('%:t:r')
    local guard = filename:upper():gsub('[^%w_]', '_') .. '_H'

    local license_path = vim.fn.expand('~/.config/nvim/templates/license-gplv3.c')
    local lines = {}
    if vim.fn.filereadable(license_path) == 1 then
      lines = vim.fn.readfile(license_path)
    end

    table.insert(lines, '#ifndef ' .. guard)
    table.insert(lines, '#define ' .. guard)
    table.insert(lines, '')
    table.insert(lines, '')
    table.insert(lines, '')
    table.insert(lines, '#endif /* ' .. guard .. ' */')

    vim.api.nvim_buf_set_lines(0, 0, -1, false, lines)
    vim.api.nvim_win_set_cursor(0, { #lines - 2, 0 })
  end,
})
