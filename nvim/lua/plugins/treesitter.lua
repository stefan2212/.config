-- go/rust/c/cpp/python parsers already come from the official lang extras.
-- This just adds the remaining languages the previous config installed.
-- (Note: the old nvim-treesitter "playground"/"query_linter" module config
-- doesn't exist anymore on the `main` branch LazyVim now uses, so it isn't
-- carried over -- it also had an empty `config` function in the old setup,
-- so nothing functional is lost.)
return {
  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      ensure_installed = {
        "ninja",
        "rst",
        "scala",
        "dockerfile",
        "yaml",
      },
    },
  },
}
