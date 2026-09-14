-- lua/plugins/colorscheme.lua — Catppuccin Mocha (transparent) as default
return {
  {
    'catppuccin/nvim',
    name = 'catppuccin',
    opts = {
      flavour = 'mocha',
      transparent_background = true,
    },
  },
  {
    'LazyVim/LazyVim',
    opts = { colorscheme = 'catppuccin' },
  },
}
