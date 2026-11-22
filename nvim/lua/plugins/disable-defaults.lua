-- LazyVim ships default plugins that the previous config replaced with its
-- own choice (or didn't use at all). Turn those specific defaults off here
-- so there's exactly one plugin doing each job, matching the old behaviour.
return {
  -- using the mini.nvim monorepo directly (mini.ai + mini.surround +
  -- mini.statusline) instead of the split-out nvim-mini/mini.ai / mini.pairs
  { "nvim-mini/mini.ai", enabled = false },
  { "nvim-mini/mini.pairs", enabled = false }, -- using windwp/nvim-autopairs instead
  { "nvim-mini/mini.icons", enabled = false }, -- using nvim-tree/nvim-web-devicons instead

  -- using goolord/alpha-nvim (custom header/menu) and lukas-reineke/indent-blankline.nvim,
  -- and rcarriga/nvim-notify as the notification backend, exactly as before
  {
    "snacks.nvim",
    opts = {
      dashboard = { enabled = false },
      indent = { enabled = false },
      notifier = { enabled = false },
      -- nvim-tree owns directory buffers, as before
      explorer = { replace_netrw = false },
    },
    keys = {
      -- <leader>e is the diagnostic float and <leader>e* is nvim-tree
      -- (snacks explorer stays reachable on LazyVim's <leader>fe / <leader>fE)
      { "<leader>e", false },
      { "<leader>E", false },
      -- nvim-notify's dismiss (plugins/nvim-notify.lua) owns this key
      { "<leader>un", false },
    },
  },

  -- using rmagatti/auto-session instead
  { "folke/persistence.nvim", enabled = false },

  -- <leader>sr is Telescope resume (grug-far stays available as :GrugFar)
  { "MagicDuck/grug-far.nvim", keys = { { "<leader>sr", false } } },

  -- <leader>sn is Telescope "search Neovim files"; LazyVim's noice keys would
  -- turn it into a prefix group (noice itself stays enabled, as before)
  {
    "folke/noice.nvim",
    keys = {
      { "<leader>sn", false },
      { "<leader>snl", false },
      { "<leader>snh", false },
      { "<leader>sna", false },
      { "<leader>snd", false },
      { "<leader>snt", false },
    },
  },

  -- s/S/r/R stay stock Vim (substitute / replace), as before
  {
    "folke/flash.nvim",
    keys = {
      { "s", mode = { "n", "x", "o" }, false },
      { "S", mode = { "n", "o", "x" }, false },
      { "r", mode = "o", false },
      { "R", mode = { "o", "x" }, false },
      { "<c-s>", mode = { "c" }, false },
    },
  },

  -- H/L stay stock Vim (top/bottom of screen); [b / ]b still cycle
  {
    "akinsho/bufferline.nvim",
    keys = {
      { "<S-h>", false },
      { "<S-l>", false },
    },
  },

  -- ]c / [c are gitsigns hunk navigation, not "next/prev class"
  {
    "nvim-treesitter/nvim-treesitter-textobjects",
    opts = function(_, opts)
      local keys = vim.tbl_get(opts, "move", "keys") or {}
      if keys.goto_next_start then
        keys.goto_next_start["]c"] = nil
      end
      if keys.goto_previous_start then
        keys.goto_previous_start["[c"] = nil
      end
    end,
  },
}
