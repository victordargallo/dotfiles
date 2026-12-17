-- init.lua
-- victordargallo - (c) GNU GPLv3 2026
-- main config file for nvim plugins

return {
  {
    'preservim/nerdcommenter',
    init = function()
      vim.g.NERDCreateDefaultMappings = 0
      vim.g.NERDToggleCheckAllLines = 0
      vim.g.NERDTrimTrailingWhitespace = 1
      vim.g.NERDSpaceDelims = 1
      vim.g.NERDCompactSexyComs = 0
      vim.g.NERDDefaultAlign = 'left'

      vim.g.NERDCustomDelimiters = {
        c = {
          left = '//',
          leftAlt = '/*',
          rightAlt = '*/',
        },
      }
    end,
    config = function()
      vim.keymap.set('n', '<leader>c', '<plug>NERDCommenterToggle', { silent = true })
      vim.keymap.set('x', '<leader>c', function()
        local filetype = vim.bo.filetype
        if filetype == 'c' or filetype == 'cpp' then
            local top_line = math.min(vim.fn.line('v'), vim.fn.line('.'))
            local first_line = vim.fn.getline(top_line)
            if first_line:match('^%s*/%*') or first_line:match('^%s*//') then
                return '<Plug>NERDCommenterUncomment'
            else
                return '<Plug>NERDCommenterSexy'
            end
        else
            return '<Plug>NERDCommenterToggle'
        end
      end, { expr = true, remap = true, silent = true })
    end,
  },


  'jiangmiao/auto-pairs',

  {
    'sirver/ultisnips',
    init = function()
      vim.g.UltiSnipsExpandTrigger = '<tab>'
      vim.g.UltiSnipsJumpForwardTrigger = '<tab>'
      vim.g.UltiSnipsJumpBackwardTrigger = '<s-tab>'
      vim.g.UltiSnipsSnippetDirectories = { '~/.config/nvim/UltiSnips', 'UltiSnips' }
    end,
  },

  -- Syntax highlighting and identation
  {
    'nvim-treesitter/nvim-treesitter',
    branch = 'master',
    build = ':TSUpdate',
    config = function()
      require('nvim-treesitter.configs').setup({
        ensure_installed = { 'c', 'lua', 'markdown', 'bash', 'python', 'gnuplot' },
        highlight = { enable = true },
      })
    end,
  },

  -- language server protocol
  {
    'neovim/nvim-lspconfig',
    tag = 'v2.5.0',
    config = function()
      local lspconfig = require('lspconfig')
      lspconfig.clangd.setup({ })
    end,
  },

  -- autocompletion
  {
    'hrsh7th/nvim-cmp',
    dependencies = {
      'hrsh7th/cmp-nvim-lsp',
      'hrsh7th/cmp-buffer',
      'hrsh7th/cmp-path',
      'quangnguyen30192/cmp-nvim-ultisnips',
    },
    config = function()
      local cmp = require('cmp')
      cmp.setup({
        snippet = {
          expand = function(args)
            vim.fn['UltiSnips#Anon'](args.body)
          end,
        },
        mapping = cmp.mapping.preset.insert({
          ['<C-b>'] = cmp.mapping.scroll_docs(-4),
          ['<C-f>'] = cmp.mapping.scroll_docs(4),
          ['<C-Space>'] = cmp.mapping.complete(),
          ['<CR>'] = cmp.mapping.confirm({ select = true }),
        }),
        sources = cmp.config.sources({
          { name = 'nvim_lsp' },
          { name = 'ultisnips' },
          { name = 'buffer' },
          { name = 'path' },
        }),
      })
    end,
  },

  {
      'lewis6991/gitsigns.nvim',
      tag = 'v1.0.2',
      config = true,
  }
}
