-- load defaults i.e lua_lsp
require("nvchad.configs.lspconfig").defaults()

local servers = {
  html = {},
  cssls = {},
  gopls = {
    cmd = {"gopls", "serve"},
    cmd_env = { GOPROXY = "https://goproxy.msk.avito.ru|https://proxy.golang.org,direct"},
    filetypes = { 'go', 'gomod', 'gowork' },
    root_markers = { 'go.mod', '.git', 'go.work' },
    -- Разрешает запуск для одиночных файлов без go.mod
    single_file_support = true,
    settings = {
      gopls = {
        analyses = {
          nilness = true,
          shadow = true,
          unusedparams = true,
          unusedwrite = true,
          unusedvariable = true,
        },
        ["formatting.gofumpt"] = true,
        staticcheck = true,
      },
    },
  },
  -- ansiblels = {},
  arduino_language_server = {
    cmd = {
      "arduino-language-server",
      "-cli",
      vim.fn.exepath("arduino-cli") ~= "" and vim.fn.exepath("arduino-cli")
        or "/opt/arduino-ide/resources/app/lib/backend/resources/arduino-cli",
      "-cli-config",
      vim.fn.expand("~/.arduinoIDE/arduino-cli.yaml"),
      "-clangd",
      "clangd",
    },
  },
  -- tflint = {},
  clangd = {
    before_init = function(params)
      -- Neovim advertises standard general.positionEncodings already.
      params.capabilities.offsetEncoding = nil
    end,
  },
  -- cmake = {},
  rust_analyzer = {},
  -- puppet = {},
  -- pylsp = {},
  regols = {},
  sqls = {},
  lua_ls = {},
  -- terraformls = {},
  ts_ls = {},
  yamlls = {},
  briefls = {
    cmd = {"briefls"},
    filetypes = {'brief'},
    root_markers = {"brief"},
    capabilities = {
      workspace = {
        didChangeWatchedFiles = {
          dynamicRegistration = true,
        },
      },
    },
  }
}

-- lsps with default config
for name, opts in pairs(servers) do
  vim.lsp.config(name, opts)
  vim.lsp.enable(name)
end

