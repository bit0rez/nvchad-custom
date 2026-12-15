return {
  { -- Format on save
    "stevearc/conform.nvim",
    event = 'BufWritePre',
    opts = require "configs.conform",
  },
  { import = "nvchad.blink.lazyspec" },
  {
    "rmagatti/auto-session",
    lazy = false, -- плагин должен работать сразу при старте
    ---enables autocomplete for opts
    ---@module "auto-session"
    ---@type AutoSession.Config
    opts = {
      auto_save = true,
      auto_restore = true,
      auto_create = true,
      suppressed_dirs = {
        "~/", "~/work", "~/Downloads", "/", "~/src", "~/*"
      },
    },
  },
  {
    "neovim/nvim-lspconfig",
    lazy = false,
    event = { "BufReadPre", "BufNewFile" },
    dependencies = {
      -- Optional but recommended for installing servers easily
      "williamboman/mason.nvim",
      "williamboman/mason-lspconfig.nvim",
    },
    config = function()
      require "configs.lspconfig"
    end,
  },
  {
    "nvim-tree/nvim-tree.lua",
    opts = require "configs.nvimtree",
  },
  {
    "nvim-treesitter/nvim-treesitter",
    lazy = false,
    opts = {
      ensure_installed = {
        "vim",
        "vimdoc",
        "lua",
        "html",
        "css",
        "go",
        "c",
        "cpp",
        "rust",
        "yaml",
        "json",
        "python",
        "hcl",
        "terraform"
      },
    },
  },
  {
   'evanphx/jjsigns.nvim',
      config = function()
        require('jjsigns').setup()
      end
    },
    {
      'Spiegie/jj-conflict-highlight.nvim',
      version = "*",
      config = function()
          require("jj_conflict_highlight").setup({})
      end,
    },
  { "jceb/jiejie.nvim", lazy = false },
  { "rafikdraoui/jj-diffconflicts", lazy = false },
  { "https://tpope.io/vim/fugitive.git", lazy = false },

  -- {
  --   "javiorfo/nvim-soil",
  --   dependencies = { 'javiorfo/nvim-nyctophilia' },
  --   ft = "plantuml",
  --   config = function()
  --     local config = require "configs.nvimsoil"
  --     require('soil').setup(config) end,
  -- },
  -- { "natecraddock/workspaces.nvim",      {} },
  {
    "natecraddock/sessions.nvim",
    config = function()
      local config = require "configs.sessions"
      require('sessions').setup(config)
    end,
    lazy = false
  },
  {
    "preservim/tagbar",
    lazy = false
  },
  {
    "mfussenegger/nvim-dap",
    config = function()
      require "configs.dap"
    end,
    lazy = false
  },
  {
    "nvim-neotest/nvim-nio",
    lazy = false
  },
  {
    "rcarriga/nvim-dap-ui",
  },
  {
    "theHamsta/nvim-dap-virtual-text",
  },
  {
    "ray-x/go.nvim",
    dependencies = { -- optional packages
      "ray-x/guihua.lua",
      "neovim/nvim-lspconfig",
      "nvim-treesitter/nvim-treesitter",
    },
    config = function()
      require("go").setup({
        gofmt = "gofumpt",
        luasnip = true,
        lsp_codelens = false, -- Отключает внутренний вызов сломанного автокомплита
      })
      local format_sync_grp = vim.api.nvim_create_augroup("GoFormat", {})
      vim.api.nvim_create_autocmd("BufWritePre", {
        pattern = "*.go",
        callback = function()
          require('go.format').goimports()
          require('go.format').gofmt()
        end,
        group = format_sync_grp,
      })
    end,
    event = { "CmdlineEnter" },
    ft = { "go", 'gomod' },
    build = ':lua require("go.install").update_all_sync()' -- if you need to install/update all binaries
  },
  {
    "ray-x/navigator.lua",
    dependencies = {
      "ray-x/guihua.lua",
      "neovim/nvim-lspconfig",
    },
    config = function()
      require('navigator').setup()
    end,
    lazy = true,
  },
  -- {
  --   'mistweaverco/kulala.nvim',
  --   opts = {},
  --   lazy = true
  -- },
  {
    'nanotee/sqls.nvim',
    opts = {},
    lazy = true
  },
  {
    "kndndrj/nvim-dbee",
    dependencies = {
      "MunifTanjim/nui.nvim",
    },
    build = function()
      -- Install tries to automatically detect the install method.
      -- if it fails, try calling it with one of these parameters:
      --    "curl", "wget", "bitsadmin", "go"
      require("dbee").install()
    end,
    config = function()
      require("dbee").setup( --[[optional config]])
    end,
    lazy = false,
  },
  {
    'akinsho/git-conflict.nvim',
    version = "*",
    lazy = false,
    config = true
  },
  -- {
  --   "ravibrock/spellwarn.nvim",
  --   event = "VeryLazy",
  --   config = false,
  -- },
  -- {
  --   'kkrampis/codex.nvim',
  --   lazy = false,
  --   cmd = { 'Codex', 'CodexToggle' }, -- Optional: Load only on command execution
  --   opts = require "configs.codex",
  -- },
  {
    'nwiizo/codex.nvim',
    name = 'nwiizo-codex.nvim',
    main = 'codex',
    lazy = false,
    opts = require "configs.codex",
  },
}
