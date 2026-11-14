-- Extra formatter/linter tools from the previous config. LSP servers don't
-- need to be listed here — LazyVim's lspconfig integration installs those
-- automatically for anything declared in `opts.servers` (see lspconfig.lua).
return {
  {
    "mason-org/mason.nvim",
    opts = {
      ensure_installed = {
        "prettier",
        "isort",
        "black",
        "pylint",
        "eslint_d",
        "markdownlint",
        "tflint",
      },
    },
  },
}
