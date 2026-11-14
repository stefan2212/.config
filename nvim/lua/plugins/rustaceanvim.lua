-- Carried over 1:1 from the previous config. This fully replaces the
-- `lazyvim.plugins.extras.lang.rust` on_attach/keymaps (LazyVim's rust extra
-- still contributes treesitter parsers, mason tools, crates.nvim and the
-- rust_analyzer-via-lspconfig disable, since those are separate spec entries).
return {
  "mrcjkb/rustaceanvim",
  version = "^6",
  lazy = false, -- must be loaded eagerly for filetype detection
  ft = { "rust" },
  config = function()
    vim.g.rustaceanvim = {
      server = {
        on_attach = function(_, bufnr)
          -- LazyVim sets its generic LSP keys (K, <leader>ca, ...) for every
          -- client on LspAttach; scheduling ours runs them after that, so the
          -- rustaceanvim versions win, as they did in the previous config.
          local map = function(keys, func, desc)
            vim.schedule(function()
              if vim.api.nvim_buf_is_valid(bufnr) then
                vim.keymap.set("n", keys, func, { buffer = bufnr, desc = "LSP: " .. desc })
              end
            end)
          end
          map("<leader>ca", function()
            vim.cmd.RustLsp("codeAction")
          end, "[C]ode [A]ction")
          map("K", function()
            vim.cmd.RustLsp({ "hover", "actions" })
          end, "Hover Documentation")
          map("<leader>rr", function()
            vim.cmd.RustLsp("runnables")
          end, "[R]ust [R]unnables")
          map("<leader>rd", function()
            vim.cmd.RustLsp("debuggables")
          end, "[R]ust [D]ebuggables")
        end,
        default_settings = {
          ["rust-analyzer"] = {
            cargo = { allFeatures = true },
            checkOnSave = { command = "clippy" },
            inlayHints = {
              lifetimeElisionHints = { enable = true, useParameterNames = true },
            },
          },
        },
      },
    }
  end,
}
