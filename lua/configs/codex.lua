-- kkrampis/codex.nvim
-- return {
--   -- cmd = {'avito', '--skip-self-update', 'llm', 'codex'},
--   cmd = {'codex', '--no-daemon'},
--   border      = 'rounded',  -- Options: 'single', 'double', or 'rounded'
--   width       = 0.5,        -- Width of the floating window (0.0 to 1.0)
--   height      = 1.0,        -- Height of the floating window (0.0 to 1.0)
--   model       = nil,        -- Optional: pass a string to use a specific model (e.g., 'o3-mini')
--   autoinstall = false,       -- Automatically install the Codex CLI if not found
--   panel       = true,      -- Open Codex in a side-panel (vertical split) instead of floating window
--   use_buffer  = false,      -- Capture Codex stdout into a normal buffer instead of a terminal buffer
-- }

local keys = require "mappings.codex"

return {
  backend = 'terminal',
  cmd = { 'codex', '--no-daemon' },
  terminal = {
    split_side = 'right',
    split_width_percentage = 0.5,
    hide_keys = keys.hide,
  },
  selection = {
    keymaps = keys.selection,
  },
}
