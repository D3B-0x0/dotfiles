-- lua/plugins/lualine.lua — roundy roundy statusline (nerd-font rounded separators)
-- Glyphs as decimal byte escapes (literal PUA chars get mojibake'd in transit):
--   section  left U+E0B4 = EE 82 B4, right U+E0B6 = EE 82 B6
--   component left U+E0B5, right U+E0B7
return {
  {
    'nvim-lualine/lualine.nvim',
    opts = function(_, opts)
      opts.options.section_separators = { left = '', right = '' }
      opts.options.component_separators = { left = '', right = '' }
    end,
  },
}
