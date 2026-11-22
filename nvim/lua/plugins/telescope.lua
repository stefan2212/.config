-- Carried over 1:1 from the previous config: same keymaps, same trouble
-- integration. `lazyvim.plugins.extras.editor.telescope` is imported too, for
-- LazyVim's own telescope-backed pickers (Snacks-style `LazyVim.pick`), but
-- this file's `config` function fully replaces the extra's own telescope
-- setup/keymaps with the previous, exact ones.
return {
  "nvim-telescope/telescope.nvim",
  event = "VimEnter",
  -- (no `branch = "0.1.x"` pin anymore: that release calls
  -- nvim-treesitter's removed `ft_to_lang` and crashes the previewer with
  -- the `main` nvim-treesitter LazyVim uses)
  dependencies = {
    "nvim-lua/plenary.nvim",
    {
      "nvim-telescope/telescope-fzf-native.nvim",
      build = "make",
      cond = function()
        return vim.fn.executable("make") == 1
      end,
    },
    { "nvim-telescope/telescope-ui-select.nvim" },
    { "nvim-tree/nvim-web-devicons", enabled = vim.g.have_nerd_font },
  },
  -- The telescope extra binds these same keys to its own pickers (and
  -- <leader>sm to marks, which belongs to vim-maximizer). Drop them so the
  -- mappings set in `config` below are the only ones.
  keys = {
    { "<leader>/", false },
    { "<leader><space>", false },
    { "<leader>s/", false },
    { "<leader>sd", false },
    { "<leader>sg", false },
    { "<leader>sh", false },
    { "<leader>sk", false },
    { "<leader>sm", false },
    { "<leader>ss", false },
    { "<leader>sw", false },
  },
  config = function()
    local actions = require("telescope.actions")
    local trouble = require("trouble")
    local trouble_telescope = require("trouble.sources.telescope")
    local transform_mod = require("telescope.actions.mt").transform_mod

    local custom_actions = transform_mod({
      open_trouble_qflist = function(prompt_bufnr)
        trouble.toggle("quickfix")
      end,
    })

    require("telescope").setup({
      defaults = {
        path_display = { "smart" },
        mappings = {
          i = {
            ["<C-k>"] = actions.move_selection_previous,
            ["<C-j>"] = actions.move_selection_next,
            ["<C-q>"] = actions.send_selected_to_qflist + custom_actions.open_trouble_qflist,
            ["<C-t>"] = trouble_telescope.open,
          },
        },
      },
      extensions = {
        ["ui-select"] = {
          require("telescope.themes").get_dropdown(),
        },
      },
    })

    pcall(require("telescope").load_extension, "fzf")
    pcall(require("telescope").load_extension, "ui-select")

    local builtin = require("telescope.builtin")
    vim.keymap.set("n", "<leader>sh", builtin.help_tags, { desc = "[S]earch [H]elp" })
    vim.keymap.set("n", "<leader>sk", builtin.keymaps, { desc = "[S]earch [K]eymaps" })
    vim.keymap.set("n", "<leader>sf", builtin.find_files, { desc = "[S]earch [F]iles" })
    vim.keymap.set("n", "<leader>ss", builtin.builtin, { desc = "[S]earch [S]elect Telescope" })
    vim.keymap.set("n", "<leader>sw", builtin.grep_string, { desc = "[S]earch current [W]ord" })
    vim.keymap.set("n", "<leader>sg", builtin.live_grep, { desc = "[S]earch by [G]rep" })
    vim.keymap.set("n", "<leader>sd", builtin.diagnostics, { desc = "[S]earch [D]iagnostics" })
    vim.keymap.set("n", "<leader>sr", builtin.resume, { desc = "[S]earch [R]esume" })
    vim.keymap.set("n", "<leader>s.", builtin.oldfiles, { desc = '[S]earch Recent Files ("." for repeat)' })
    vim.keymap.set("n", "<leader><leader>", builtin.buffers, { desc = "[ ] Find existing buffers" })

    vim.keymap.set("n", "<leader>/", function()
      builtin.current_buffer_fuzzy_find(require("telescope.themes").get_dropdown({
        winblend = 10,
        previewer = false,
      }))
    end, { desc = "[/] Fuzzily search in current buffer" })

    vim.keymap.set("n", "<leader>s/", function()
      builtin.live_grep({
        grep_open_files = true,
        prompt_title = "Live Grep in Open Files",
      })
    end, { desc = "[S]earch [/] in Open Files" })

    vim.keymap.set("n", "<leader>sn", function()
      builtin.find_files({ cwd = vim.fn.stdpath("config") })
    end, { desc = "[S]earch [N]eovim files" })
  end,
}
