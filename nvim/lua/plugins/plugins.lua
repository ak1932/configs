vim.pack.add({
  -- LSP
  { src = "https://github.com/williamboman/mason.nvim" },
  { src = "https://github.com/williamboman/mason-lspconfig.nvim" },
  { src = "https://github.com/neovim/nvim-lspconfig" },

  -- Folding
  { src = "https://github.com/kevinhwang91/promise-async" },
  {
    src = "https://github.com/kevinhwang91/nvim-ufo",
    depends = { "promise-async" },
  },

  -- Completion
  { src = "https://github.com/rafamadriz/friendly-snippets" },
  { src = "https://github.com/L3MON4D3/LuaSnip" },

  { src = "https://github.com/saghen/blink.lib" },
  {
    src = "https://github.com/saghen/blink.cmp",
    depends = {
      "blink.lib",
      "friendly-snippets",
      "LuaSnip",
    },
  },

  -- Tmux navigation
  {
    src = "https://github.com/alexghergh/nvim-tmux-navigation",
  },

  -- Project management
  {
    src = "https://github.com/DrKJeff16/project.nvim",
  },

  -- Arduino
  { src = "https://github.com/stevearc/vim-arduino" },
  { src = "https://github.com/sudar/vim-arduino-syntax" },

  -- Appearance
  {
    src = "https://github.com/shaunsingh/nord.nvim",
  },
  {
    src = "https://github.com/catppuccin/nvim",
    name = "catppuccin",
  },
  {
    src = "https://github.com/kyazdani42/nvim-web-devicons",
  },

  -- Comments
  {
    src = "https://github.com/numToStr/Comment.nvim",
  },

  -- Indent guides
  {
    src = "https://github.com/lukas-reineke/indent-blankline.nvim",
  },

  -- Autopairs
  {
    src = "https://github.com/windwp/nvim-autopairs",
    event = "InsertEnter",
  },

  -- Surround
  {
    src = "https://github.com/kylechui/nvim-surround",
    event = "VeryLazy",
  },

  -- Telescope
  {
    src = "https://github.com/nvim-lua/plenary.nvim",
  },
  {
    src = "https://github.com/nvim-telescope/telescope.nvim",
    depends = { "plenary.nvim" },
  },

  -- Treesitter
  {
    src = "https://github.com/nvim-treesitter/nvim-treesitter",
  },

  -- Statusline
  {
    src = "https://github.com/nvim-lualine/lualine.nvim",
  },

  -- Flutter
  {
    src = "https://github.com/stevearc/dressing.nvim",
  },
  {
    src = "https://github.com/akinsho/flutter-tools.nvim",
    depends = {
      "plenary.nvim",
      "dressing.nvim",
    },
  },

  -- Startup screen
  {
    src = "https://github.com/goolord/alpha-nvim",
    depends = {
      "nvim-web-devicons",
    },
  },

  -- File explorer
  {
    src = "https://github.com/stevearc/oil.nvim",
    depends = {
      "nvim-web-devicons",
    },
  },

  -- Git signs
  {
    src = "https://github.com/lewis6991/gitsigns.nvim",
  },

  -- Obsidian
  {
    src = "https://github.com/epwalsh/obsidian.nvim",
    ft = "markdown",
    depends = {
      "plenary.nvim",
    },
  },
})

-- blink.cmp
local cmp = require('blink.cmp')
cmp.build():wait(60000)
cmp.setup({
  keymap = { preset = "enter" },

  appearance = {
    nerd_font_variant = "mono",
  },

  completion = {
    documentation = {
      auto_show = false,
    },
  },

  snippets = {
    preset = "luasnip",
  },

  sources = {
    default = { "lsp", "path", "snippets", "buffer" },
  },

  fuzzy = {
    implementation = "prefer_rust_with_warning",
  },
})

-- nvim-tmux-navigation
require("nvim-tmux-navigation").setup({
  disable_when_zoomed = true,
  keybindings = {
    left = "<C-h>",
    down = "<C-j>",
    up = "<C-k>",
    right = "<C-l>",
    last_active = "<C-\\>",
    next = "<C-Space>",
  },
})

-- project.nvim
require("project_nvim").setup({})

-- Comment.nvim
require("Comment").setup({})

-- nvim-autopairs
require("nvim-autopairs").setup({})

-- alpha
require("alpha").setup(require("alpha.themes.theta").config)

-- oil
require("oil").setup({})

-- obsidian
require("obsidian").setup({
  workspaces = {
    {
      name = "personal",
      path = "~/Documents/Obsidian",
    },
  },

  follow_url_func = function(url)
    vim.fn.jobstart({ "xdg-open", url })
  end,

  mappings = {
    ["gf"] = {
      action = function()
        return require("obsidian").util.gf_passthrough()
      end,
      opts = { noremap = false, expr = true, buffer = true },
    },

    ["<leader>ch"] = {
      action = function()
        return require("obsidian").util.toggle_checkbox()
      end,
      opts = { buffer = true },
    },

    ["<cr>"] = {
      action = function()
        return require("obsidian").util.smart_action()
      end,
      opts = { buffer = true, expr = true },
    },
  },
})
