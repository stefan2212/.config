-- NOTE: LazyVim's conform.nvim integration errors if you override its
-- `config` function directly (it needs to own that to drive format-on-save),
-- so this only extends `opts` and adds the previous config's manual format
-- keymap via `keys` (which goes through lazy.nvim's normal load path).
return {
  {
    "stevearc/conform.nvim",
    keys = {
      {
        "<leader>mp",
        function()
          require("conform").format({
            lsp_fallback = true,
            async = false,
            timeout_ms = 1000,
          })
        end,
        mode = { "n", "v" },
        desc = "Format file or range (in visual mode)",
      },
    },
    opts = {
      formatters_by_ft = {
        javascript = { "prettier" },
        typescript = { "prettier" },
        javascriptreact = { "prettier" },
        typescriptreact = { "prettier" },
        svelte = { "prettier" },
        css = { "prettier" },
        html = { "prettier" },
        json = { "prettier" },
        yaml = { "prettier" },
        markdown = { "prettier" },
        graphql = { "prettier" },
        liquid = { "prettier" },
        lua = { "stylua" },
        python = { "isort", "black" },
        go = { "gofmt" },
      },
    },
  },
}
