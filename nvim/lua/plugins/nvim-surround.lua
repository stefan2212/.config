-- Carried over 1:1. Coexists with mini.surround (from mini-nvim.lua) since
-- they use different keys (ys/cs/ds vs sa/sd/sr) -- same as the original setup.
return {
  "kylechui/nvim-surround",
  event = { "BufReadPre", "BufNewFile" },
  version = "*",
  config = true,
}
