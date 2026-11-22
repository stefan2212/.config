-- Extend (never replace) LazyVim's own nvim-lspconfig setup: go/rust/c/c++/python
-- come from the official lang extras (see lua/config/lazy.lua). This file only
-- adds the extra keymaps and extra servers the previous config had, so LazyVim's
-- modern LSP plumbing (vim.lsp.enable, mason wiring, etc.) keeps working as-is.
return {
  {
    "neovim/nvim-lspconfig",
    opts = function(_, opts)
      opts.servers = opts.servers or {}

      opts.servers["*"] = opts.servers["*"] or {}
      opts.servers["*"].keys = opts.servers["*"].keys or {}
      vim.list_extend(opts.servers["*"].keys, {
        {
          "<leader>D",
          function()
            require("telescope.builtin").lsp_type_definitions()
          end,
          desc = "Type [D]efinition",
        },
        {
          "<leader>ds",
          function()
            require("telescope.builtin").lsp_document_symbols()
          end,
          desc = "[D]ocument [S]ymbols",
        },
        {
          "<leader>js",
          function()
            require("telescope.builtin").lsp_dynamic_workspace_symbols()
          end,
          desc = "[W]orkspace [S]ymbols",
        },
        { "<leader>rn", vim.lsp.buf.rename, desc = "[R]e[n]ame", has = "rename" },
        {
          "<leader>th",
          function()
            vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled({ bufnr = 0 }))
          end,
          desc = "[T]oggle Inlay [H]ints",
          has = "inlayHint",
        },
      })

      -- extra servers from the previous config that don't have an official
      -- LazyVim lang extra
      opts.servers.graphql = {
        cmd = { "graphql-lsp", "server", "-m", "stream" },
        filetypes = { "graphql", "typescriptreact", "javascriptreact" },
      }
      opts.servers.omnisharp = {}

      return opts
    end,
  },
}
