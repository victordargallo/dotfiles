-- options.lua
-- victordargallo - (c) GNU GPLv3 2026
-- nvim options configuration

local opt = vim.opt

-- general
opt.hidden = true             -- Hide buffers instead of closing them
opt.encoding = 'utf-8'
opt.fileencoding = 'utf-8'
opt.iskeyword:append('-')     -- Treat hyphenated words as single words
opt.virtualedit = 'block'     -- Allow cursor to move where there is no text in visual block mode
opt.conceallevel = 0          -- Disable conceal (always display markup syntax)
opt.updatetime = 300          -- Faster completion and diagnostic updates
opt.timeoutlen = 500          -- Time in milliseconds to wait for a mapped sequence
opt.formatoptions:remove({ 'c', 'r', 'o' }) -- Do not auto-insert comments on new lines
opt.clipboard = 'unnamedplus' -- Sync with system clipboard
opt.history = 1000            -- Remember more commands and search history
opt.autochdir = true          -- Automatically switch to current file's directory
opt.shortmess:append('c')     -- Do not show completion menu messages

-- ui and appearance
opt.termguicolors = true      -- Enable 24-bit RGB colors in terminal
opt.number = true             -- Show line numbers
opt.relativenumber = true     -- Show relative line numbers
opt.ruler = true              -- Show cursor position in status line
opt.cursorline = true         -- Highlight current line
opt.showtabline = 1           -- Show tabline only if there are at least two tabs
opt.showcmd = false           -- Hide partial commands in last line
opt.laststatus = 0            -- Statusline setting (0: never, 2: always, 3: global)
opt.pumheight = 10            -- Max num of items in popup completion menu
opt.scrolloff = 7             -- Min num of screen lines to keep above and below cursor
opt.sidescrolloff = 7         -- Min num of screen columns to keep to the left and right

vim.cmd.colorscheme('habamax')

-- custom highlights for c
local normal_fg   = vim.api.nvim_get_hl(0, { name = 'Normal' }).fg
local constant_fg = vim.api.nvim_get_hl(0, { name = 'Constant' }).fg

for _, group in ipairs({
  '@lsp.type.variable.c',
  '@lsp.type.parameter.c',
  '@lsp.type.property.c',
  '@variable.parameter',
  '@property.c',
  '@variable.c',
}) do
  vim.api.nvim_set_hl(0, group, { fg = normal_fg })
end

vim.api.nvim_set_hl(0, '@constant.builtin.c', { fg = constant_fg })
vim.api.nvim_set_hl(0, 'WinSeparator', { fg = '#444444' })

-- line wrapping
opt.wrap = false              -- Disable automatic line wrapping
opt.linebreak = true          -- Wrap long lines at convenient points (word boundary)
opt.breakindent = true        -- Preserve indentation for wrapped lines

-- indentation
opt.smartindent = true        -- Smart auto-indenting for new lines
opt.autoindent = true         -- Copy indent from current line when starting a new one
opt.expandtab = true          -- Convert tabs to spaces
opt.shiftwidth = 4            -- Number of spaces used for each step of (auto)indent
opt.tabstop = 4               -- Number of spaces that a <Tab> counts for
opt.smarttab = true           -- Insert shiftwidth spaces on <Tab> at beginning of line

-- folding
opt.foldlevel = 99            -- Start with folds open
opt.foldminlines = 99         -- Minimum number of lines required to fold

-- undo history
opt.undofile = true           -- Enable persistent undo history
opt.undodir = vim.fn.stdpath('config') .. '/undo'
opt.swapfile = false          -- Disable swap files

-- backups
opt.backup = false
opt.writebackup = false

-- search
opt.ignorecase = true         -- Ignore case when searching
opt.smartcase = true          -- Override ignorecase if search pattern contains uppercase
opt.infercase = true          -- Adjust completion cases to match search target
opt.incsearch = true          -- Show search matches as you type
opt.hlsearch = false          -- Do not highlight all search matches permanently

-- command-line completion
opt.path:append('**')         -- Recursive file search for file completion
opt.wildmenu = true           -- Enhanced command-line completion menu

-- ignored files and patters
opt.wildignore:append({
  '.git', '.hg', '.svn', '*.aux', '*.out', '*.toc', '*.o', '*.obj', '*.exe',
  '*.dll', '*.manifest', '*.rbc', '*.class', '*.ai', '*.bmp', '*.gif', '*.ico',
  '*.jpg', '*.jpeg', '*.png', '*.psd', '*.webp', '*.avi', '*.divx', '*.mp4',
  '*.webm', '*.mov', '*.m2ts', '*.mkv', '*.vob', '*.mpg', '*.mpeg', '*.mp3',
  '*.oga', '*.ogg', '*.wav', '*.flac', '*.eot', '*.otf', '*.ttf', '*.woff',
  '*.doc', '*.pdf', '*.cbr', '*.cbz', '*.zip', '*.tar.gz', '*.tar.bz2',
  '*.rar', '*.tar.xz', '*.kgb', '*.swp', '.lock', '.DS_Store', '._*', '*.pyc',
  '*/.git/*'
})

-- invisible characters display
opt.list = true
opt.listchars = {
  tab = '· ',
  trail = '·',
  extends = '»',
  precedes = '«',
  nbsp = '┃'
}

-- window split borders and fillchars
opt.fillchars = {
    vert = ' ',
    horiz = ' ',
    fold = '-',
    stl = ' ',
    stlnc = ' '
}

opt.splitbelow = true         -- Open new horizontal splits below current window
opt.splitright = true         -- Open new vertical splits to the right of current window

-- spell checking and latex flavor
vim.g.spellfile_URL = 'http://ftp.vim.org/vim/runtime/spell'
vim.g.tex_flavor = 'latex'

-- diagnostics appearance
vim.diagnostic.config({
  virtual_text = {
    prefix = '•',    -- other options: ●, ■, •, ×, ‹
  },
})
