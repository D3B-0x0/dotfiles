-- lua/plugins/animations.lua — no motion, instant everything
return {
  {
    'folke/snacks.nvim',
    opts = {
      animate = { enabled = false },
      scroll = { enabled = false },
      indent = { enabled = true, animate = { enabled = true } },
    },
  },
}
