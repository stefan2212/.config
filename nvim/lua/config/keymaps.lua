-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
--
-- This file is loaded AFTER LazyVim's own defaults, so anything defined here
-- wins over a LazyVim default that happens to use the same key. Everything
-- below is carried over 1:1 from the previous (kickstart-based) config so
-- that no existing keybinding changes.

-- LazyVim's defaults remap some built-in Vim keys (wrapped-line j/k, Alt
-- line moves, <S-h>/<S-l> buffer cycling, "saner" n/N, <C-s> save, sticky
-- visual indent). The previous config left these as stock Vim, so drop them.
-- (Flash's s/S/r/R and bufferline's <S-h>/<S-l> are disabled in
-- plugins/disable-defaults.lua.)
for _, m in ipairs({
  { { "n", "x" }, "j" },
  { { "n", "x" }, "k" },
  { "x", "<Down>" },
  { "x", "<Up>" },
  { { "n", "i", "v" }, "<A-j>" },
  { { "n", "i", "v" }, "<A-k>" },
  { "n", "<S-h>" },
  { "n", "<S-l>" },
  { { "n", "x", "o" }, "n" },
  { { "n", "x", "o" }, "N" },
  { { "i", "x", "n", "s" }, "<C-s>" },
  { "x", "<" },
  { "x", ">" },
}) do
  pcall(vim.keymap.del, m[1], m[2])
end

vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>")

-- Diagnostic keymaps
vim.keymap.set("n", "[d", vim.diagnostic.goto_prev, { desc = "Go to previous [D]iagnostic message" })
vim.keymap.set("n", "]d", vim.diagnostic.goto_next, { desc = "Go to next [D]iagnostic message" })
vim.keymap.set("n", "<leader>e", vim.diagnostic.open_float, { desc = "Show diagnostic [E]rror messages" })
vim.keymap.set("n", "<leader>q", vim.diagnostic.setloclist, { desc = "Open diagnostic [Q]uickfix list" })
-- LazyVim's <leader>qq (quit all) would make <leader>q wait for a second key
pcall(vim.keymap.del, "n", "<leader>qq")

-- Exit terminal mode in the builtin terminal with a shortcut that is a bit easier
-- for people to discover.
vim.keymap.set("t", "<Esc><Esc>", "<C-\\><C-n>", { desc = "Exit terminal mode" })

-- TIP: Disable arrow keys in normal mode
vim.keymap.set("n", "<left>", '<cmd>echo "Use h to move!!"<CR>')
vim.keymap.set("n", "<right>", '<cmd>echo "Use l to move!!"<CR>')
vim.keymap.set("n", "<up>", '<cmd>echo "Use k to move!!"<CR>')
vim.keymap.set("n", "<down>", '<cmd>echo "Use j to move!!"<CR>')

-- Keybinds to make split navigation easier, via vim-tmux-navigator so it also
-- moves between tmux panes. This intentionally re-asserts the mapping here
-- (rather than only in plugins/tmux-navigator.lua) because LazyVim's own
-- defaults also bind <C-h/j/k/l> and, being loaded first, would otherwise
-- win over the plugin's `keys` shim.
vim.keymap.set("n", "<C-h>", "<cmd><C-U>TmuxNavigateLeft<cr>", { desc = "Move focus to the left window" })
vim.keymap.set("n", "<C-l>", "<cmd><C-U>TmuxNavigateRight<cr>", { desc = "Move focus to the right window" })
vim.keymap.set("n", "<C-j>", "<cmd><C-U>TmuxNavigateDown<cr>", { desc = "Move focus to the lower window" })
vim.keymap.set("n", "<C-k>", "<cmd><C-U>TmuxNavigateUp<cr>", { desc = "Move focus to the upper window" })
vim.keymap.set("n", "<C-\\>", "<cmd><C-U>TmuxNavigatePrevious<cr>")

vim.keymap.set("n", "<leader>+", "<C-a>", { desc = "Increment number" })
vim.keymap.set("n", "<leader>-", "<C-x>", { desc = "Decrement number" })

-- window management
vim.keymap.set("n", "<leader>sv", "<C-w>v", { desc = "Split window vertically" })
-- (the old config also mapped <leader>sh to a horizontal split, but Telescope
-- re-mapped it to help_tags right after, so help_tags is what <leader>sh
-- actually did. That stays in plugins/telescope.lua; this file loads last and
-- would otherwise flip it to the split.)
vim.keymap.set("n", "<leader>se", "<C-w>=", { desc = "Make splits equal size" })
vim.keymap.set("n", "<leader>sx", "<cmd>close<CR>", { desc = "Close current split" })

vim.keymap.set("n", "<leader>to", "<cmd>tabnew<CR>", { desc = "Open new tab" })
vim.keymap.set("n", "<leader>tx", "<cmd>tabclose<CR>", { desc = "Close current tab" })
vim.keymap.set("n", "<leader>tn", "<cmd>tabn<CR>", { desc = "Go to next tab" })
vim.keymap.set("n", "<leader>tp", "<cmd>tabp<CR>", { desc = "Go to previous tab" })
vim.keymap.set("n", "<leader>tf", "<cmd>tabnew %<CR>", { desc = "Open current buffer in new tab" })

-- Trouble owned these two in the previous config (not the native quickfix/
-- location list). LazyVim's own defaults bind the same keys to the native
-- lists and load before this file, so reassert Trouble's version here.
vim.keymap.set("n", "<leader>xq", "<cmd>Trouble quickfix toggle<CR>", { desc = "Open trouble quickfix list" })
vim.keymap.set("n", "<leader>xl", "<cmd>Trouble loclist toggle<CR>", { desc = "Open trouble location list" })
