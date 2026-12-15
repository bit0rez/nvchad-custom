local toggle = {
  ["<leader>aa"] = { "<cmd>Codex<CR>", "Toggle Codex" },
}

return {
  modes = {
    n = vim.tbl_extend("error", toggle, {
      ["<leader>af"] = { "<cmd>CodexAdd<CR>", "Attach current file to Codex" },
      ["<leader>ad"] = { "<cmd>CodexDiff<CR>", "Show Codex diff" },
      ["<leader>ar"] = { "<cmd>CodexContinue<CR>", "Resume latest Codex session" },
      ["<leader>ap"] = { "<cmd>CodexAsk<CR>", "Compose Codex request with file context" },
    }),
    t = toggle,
    x = {
      ["<leader>as"] = { ":<C-U>CodexSendVisual<CR>", "Send selection to Codex" },
    },
  },

  -- Codex registers these for selection hints and its own terminal buffer.
  selection = { ask = "<leader>aq", edit = "<leader>ae" },
  hide = { "<C-q>" },
}
