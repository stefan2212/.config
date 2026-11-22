-- Carried over 1:1: turns off signs, on top of LazyVim's own todo-comments
-- defaults (]t/[t, <leader>xt Trouble toggle, etc. all still work).
return {
  "folke/todo-comments.nvim",
  opts = { signs = false },
}
