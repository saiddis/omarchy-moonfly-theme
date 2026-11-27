-- Neovim in the original moonfly colorscheme (bluz71/vim-moonfly-colors).
--
-- Omarchy loads this only for a theme it doesn't consider downloaded: one of
-- its own, or a folder without .git. Installed with `omarchy theme install`,
-- Omarchy skips it (it doesn't run Lua from a git repo) and colours Neovim
-- from colors.toml instead; the README says how to use this file anyway.
return {
  {
    "bluz71/vim-moonfly-colors",
    name = "moonfly",
    lazy = false,
    priority = 1000,
  },
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "moonfly",
    },
  },
}
