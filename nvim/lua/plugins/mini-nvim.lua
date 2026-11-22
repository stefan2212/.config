-- Carried over 1:1. Uses the mini.nvim monorepo directly (ai + surround +
-- statusline); LazyVim's split-out nvim-mini/mini.ai and mini.pairs are
-- disabled in disable-defaults.lua to avoid double setup.
return {
  "nvim-mini/mini.nvim",
  config = function()
    -- Better Around/Inside textobjects
    require("mini.ai").setup({ n_lines = 500 })

    -- Add/delete/replace surroundings (brackets, quotes, etc.)
    require("mini.surround").setup()

    -- Simple and easy statusline.
    local statusline = require("mini.statusline")
    statusline.setup({ use_icons = vim.g.have_nerd_font })

    ---@diagnostic disable-next-line: duplicate-set-field
    statusline.section_location = function()
      return "%2l:%-2v"
    end
  end,
}
