-- Extends (doesn't replace) LazyVim's own nvim-lint config, which already
-- wires up a debounced autocmd runner. Just adds linters + the manual trigger.
return {
  {
    "mfussenegger/nvim-lint",
    keys = {
      {
        "<leader>ll",
        function()
          require("lint").try_lint()
        end,
        desc = "Trigger linting for current file",
      },
    },
    opts = {
      linters_by_ft = {
        javascript = { "eslint_d" },
        typescript = { "eslint_d" },
        javascriptreact = { "eslint_d" },
        typescriptreact = { "eslint_d" },
        svelte = { "eslint_d" },
        python = { "pylint" },
        markdown = { "markdownlint" },
        terraform = { "tflint" },
      },
    },
  },
}
