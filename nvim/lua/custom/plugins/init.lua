-- You can add your own plugins here or in other files in this directory!
--  I promise not to create any merge conflicts in this directory :)
--
-- See the kickstart.nvim README for more information
return {
  {
    'jessarcher/onedark.nvim',
    config = function()
      vim.cmd 'colorscheme onedark'

      vim.api.nvim_set_hl(0, 'FloatBorder', {
        fg = vim.api.nvim_get_hl_by_name('NormalFloat', true).background,
        bg = vim.api.nvim_get_hl_by_name('NormalFloat', true).background,
      })

      -- Make the curso line background invisible
      vim.api.nvim_set_hl(0, 'CursorLineBg', {
        fg = vim.api.nvim_get_hl_by_name('CursorLine', true).background,
        bg = vim.api.nvim_get_hl_by_name('CursorLine', true).background,
      })

      -- colors for the sidebar tree
      vim.api.nvim_set_hl(0, 'NvimTreeIndentMarker', { fg = '#30323E' })

      -- colors for indentation
      vim.api.nvim_set_hl(0, 'IndentBlanklineChar', { fg = '#2F313C' })

      vim.keymap.set('n', '<leader>n', ':NvimTreeFindFileToggle<CR>')
    end,
  },
  -- Set the base path as the project
  'tpope/vim-projectionist',

  -- Useful commandslike :Rename and :SudoWrite
  'tpope/vim-eunuch',

  -- Add, change and delete surrounding text
  'tpope/vim-surround',

  -- Pairs of hande brackets mappings, like [b and ]b
  'tpope/vim-unimpaired',

  -- Navigate seamlessly between Vim windows and Tmux panes
  'christoomey/vim-tmux-navigator',

  -- Jump to the last location when opening a file.
  'farmergreg/vim-lastplace',

  -- Add Support for floating terminal
  {
    'voldikss/vim-floaterm',
    config = function()
      vim.keymap.set('n', '<F1>', ':FloatermToggle scratch<CR>')
      vim.keymap.set('t', '<F1>', '<C-\\><C-n>:FloatermToggle scratch<CR>')

      vim.g.floaterm_gitcommit = 'floaterm'
      vim.g.floaterm_autoinsert = 1
      vim.g.floaterm_width = 0.8
      vim.g.floaterm_height = 0.8
      vim.g.floaterm_wintitle = 0

      vim.cmd [[
        highlight link Floaterm CursorLine
        highlight link FloatermBorder CursorLineBg
      ]]
    end,
  },

  -- WAKATIME
  {
    'wakatime/vim-wakatime',
  },

  {
    'vim-test/vim-test',
    config = function()
      vim.keymap.set('n', '<Leader>tn', ':TestNearest<CR>')
      vim.keymap.set('n', '<Leader>tf', ':TestFile<CR>')
      vim.keymap.set('n', '<Leader>ts', ':TestSuite<CR>')
      vim.keymap.set('n', '<Leader>tl', ':TestLast<CR>')
      vim.keymap.set('n', '<Leader>tv', ':TestVisit<CR>')

      vim.cmd [[
        let test#php#pest#executable = 'php artisan test'

        function! FloatermStrategy(cmd)
          execute 'silent FloatermKill scratch'
          execute 'FloatermNew! --autoclose=2 --name=scratch '.a:cmd
        endfunction

        let g:test#custom_strategies = {'floaterm': function('FloatermStrategy')}
        let g:test#strategy = 'floaterm'
      ]]
    end,
  },

  -- Git client
  {
    'tpope/vim-fugitive',
    requires = 'tpope/vim-rhubarb',
  },

  -- Bitbucket
  {
    'tommcdo/vim-fubitive',
  },

  -- A Status line
  {
    'nvim-lualine/lualine.nvim',
    requires = 'kyazdani42/nvim-web-devicons',
    config = function()
      require('lualine').setup {
        options = {
          globalstatus = true,
          section_separators = '',
          component_separators = '|',
          theme = 'onedark',
        },
      }
    end,
  },
  --
  -- Automatically create parent dirs when saving
  { 'jessarcher/vim-heritage' },

  -- Context awareness
  {
    'nvim-treesitter/nvim-treesitter-context',
    opts = {
      enable = true,
      multiwindow = false,
      max_lines = 3,
      min_window_height = 0,
      line_numbers = true,
      multiline_threshold = 20,
      trim_scope = 'outer',
      mode = 'cursor',
      separator = nil,
      zindex = 20,
      on_attach = nil,
    },
  },

  -- Do you like colors?
  { 'HiPhish/rainbow-delimiters.nvim' },

  -- Do you like AI?
  {
    'supermaven-inc/supermaven-nvim',
    config = function()
      require('supermaven-nvim').setup {
        keymaps = {
          accept_suggestion = '<C-y>',
          accept_word = '<C-j>',
          clear_suggestion = '<C-]>',
        },
      }
    end,
  },

  -- What about copilot?
  {
    'github/copilot.vim',
  },

  {
    'MeanderingProgrammer/render-markdown.nvim',
    dependencies = { 'nvim-treesitter/nvim-treesitter', 'echasnovski/mini.nvim' }, -- if you use the mini.nvim suite
    -- dependencies = { 'nvim-treesitter/nvim-treesitter', 'echasnovski/mini.icons' }, -- if you use standalone mini plugins
    -- dependencies = { 'nvim-treesitter/nvim-treesitter', 'nvim-tree/nvim-web-devicons' }, -- if you prefer nvim-web-devicons
    ---@module 'render-markdown'
    ---@type render.md.UserConfig
    opts = {
      file_types = { 'markdown', 'Avante' },
    },
    ft = { 'markdown', 'Avante' },
  },

  -- More Superpower IA
  {
    'NickvanDyke/opencode.nvim',
    dependencies = {
      -- Recommended for `ask()` and `select()`.
      -- Required for `toggle()`.
      { 'folke/snacks.nvim', opts = { input = {}, picker = {} } },
    },
    config = function()
      vim.g.opencode_opts = {
        -- Your configuration, if any — see `lua/opencode/config.lua`, or "goto definition" on `opencode_opts`.
      }

      -- Required for `vim.g.opencode_opts.auto_reload`.
      vim.o.autoread = true

      -- Recommended/example keymaps.
      vim.keymap.set({ 'n', 'x' }, '<leader>oa', function()
        require('opencode').ask('@this: ', { submit = true })
      end, { desc = 'Ask about this' })
      vim.keymap.set({ 'n', 'x' }, '<leader>os', function()
        require('opencode').select()
      end, { desc = 'Select prompt' })
      vim.keymap.set({ 'n', 'x' }, '<leader>o+', function()
        require('opencode').prompt '@this'
      end, { desc = 'Add this' })
      vim.keymap.set('n', '<leader>ot', function()
        require('opencode').toggle()
      end, { desc = 'Toggle embedded' })
      vim.keymap.set('n', '<leader>oc', function()
        require('opencode').command()
      end, { desc = 'Select command' })
      vim.keymap.set('n', '<leader>on', function()
        require('opencode').command 'session_new'
      end, { desc = 'New session' })
      vim.keymap.set('n', '<leader>oi', function()
        require('opencode').command 'session_interrupt'
      end, { desc = 'Interrupt session' })
      vim.keymap.set('n', '<leader>oA', function()
        require('opencode').command 'agent_cycle'
      end, { desc = 'Cycle selected agent' })
      vim.keymap.set('n', '<S-C-u>', function()
        require('opencode').command 'messages_half_page_up'
      end, { desc = 'Messages half page up' })
      vim.keymap.set('n', '<S-C-d>', function()
        require('opencode').command 'messages_half_page_down'
      end, { desc = 'Messages half page down' })
    end,
  },

  -- blazingly fast change files
  {
    'ThePrimeagen/harpoon',
    branch = 'harpoon2',
    dependencies = {
      'nvim-lua/plenary.nvim',
      'nvim-telescope/telescope.nvim',
    },
    config = function()
      local harpoon = require 'harpoon'

      -- REQUIRED
      harpoon:setup()
      -- REQUIRED

      vim.keymap.set('n', '<leader>ha', function()
        harpoon:list():add()
      end)
      vim.keymap.set('n', '<leader>he', function()
        harpoon.ui:toggle_quick_menu(harpoon:list())
      end)

      vim.keymap.set('n', '<leader>h1', function()
        harpoon:list():select(1)
      end)
      vim.keymap.set('n', '<leader>h2', function()
        harpoon:list():select(2)
      end)
      vim.keymap.set('n', '<leader>h3', function()
        harpoon:list():select(3)
      end)
      vim.keymap.set('n', '<leader>h4', function()
        harpoon:list():select(4)
      end)
      vim.keymap.set('n', '<leader>hr', function()
        harpoon:list():remove()
      end)

      -- Toggle previous & next buffers stored within Harpoon list
      vim.keymap.set('n', '<C-S-P>', function()
        harpoon:list():prev()
      end)
      vim.keymap.set('n', '<C-S-N>', function()
        harpoon:list():next()
      end)

      -- basic telescope configuration
      local conf = require('telescope.config').values
      local function toggle_telescope(harpoon_files)
        local file_paths = {}
        for _, item in ipairs(harpoon_files.items) do
          table.insert(file_paths, item.value)
        end

        require('telescope.pickers')
          .new({}, {
            prompt_title = 'Harpoon',
            finder = require('telescope.finders').new_table {
              results = file_paths,
            },
            previewer = conf.file_previewer {},
            sorter = conf.generic_sorter {},
          })
          :find()
      end

      vim.keymap.set('n', '<leader>ht', function()
        toggle_telescope(harpoon:list())
      end, { desc = 'Open harpoon window' })
    end,
  },

  {
    'olexsmir/gopher.nvim',
    ft = 'go',
    config = function(_, opts)
      require('gopher').setup(opts)
    end,
    build = function()
      vim.cmd [[silent! GoInstallDeps]]
    end,
  },

  config = function()
    require('nvim-treesitter.configs').setup {
      ensure_installed = { 'php', 'html' },
      highlight = {
        enable = true,
        additional_vim_regex_highlighting = false,
      },
    }

    -- Asociate .volt files with PHP
    vim.cmd [[
      autocmd BufRead,BufNewFile *.volt set filetype=php
    ]]

    -- Asociate PHP lsp with .volt files
    require('lspconfig').intelephense.setup {
      filetypes = { 'php', 'volt' },
      settings = {
        format = {
          enable = false,
        },
      },
    }
  end,
}
