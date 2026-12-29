local options = {

  base46 = {
    theme = "rosepine-dawn", -- default theme
    hl_add = {},
    hl_override = {},
    integrations = {},
    -- base46's catppuccin-latte palette has `vibrant_gree` (typo) instead of
    -- `vibrant_green`; nil color crashes cmp integration. Patch via override.
    changed_themes = {
      catppuccin_latte = {
        base_30 = {
          vibrant_green = "#179299",
        },
      },
    },
    transparency = false,
    theme_toggle = { "rosepine-dawn", "rosepine" },
  },

  ui = {
    cmp = {
      icons = true,
      lspkind_text = true,
      style = "atom_colored", -- default/flat_light/flat_dark/atom/atom_colored
    },

    telescope = { style = "borderless" }, -- borderless / bordered

    statusline = {
      theme = "default", -- default/vscode/vscode_colored/minimal
      -- default/round/block/arrow separators work only for default statusline theme
      -- round and block will work for minimal theme only
      separator_style = "arrow",
      order = nil,
      modules = nil,
    },

    -- lazyload it when there are 1+ buffers
    tabufline = {
      enabled = true,
      lazyload = true,
      order = { "treeOffset", "buffers", "tabs", "btns" },
      modules = nil,
    },

      },


  lsp = { signature = true },

  cheatsheet = {
    theme = "grid", -- simple/grid
    excluded_groups = { "terminal (t)", "autopairs", "Nvim", "Opens" }, -- can add group name or with mode
  },

  mason = { cmd = true, pkgs = {} },


  nvdash = {
     load_on_startup = true,

     header = {
       "                            ",
       "     ▄▄         ▄ ▄▄▄▄▄▄▄   ",
       "   ▄▀███▄     ▄██ █████▀    ",
       "   ██▄▀███▄   ███           ",
       "   ███  ▀███▄ ███           ",
       "   ███    ▀██ ███           ",
       "   ███      ▀ ███           ",
       "   ▀██ █████▄▀█▀▄██████▄    ",
       "     ▀ ▀▀▀▀▀▀▀ ▀▀▀▀▀▀▀▀▀▀   ",
       "                            ",
       "     Powered By  eovim    ",
       "                            ",
     },

     buttons = {
       { txt = "  Find File", keys = "Spc f f", cmd = "Telescope find_files" },
       { txt = "  Recent Files", keys = "Spc f o", cmd = "Telescope oldfiles" },
       { txt = "  Change Theme", keys = "Spc t h", cmd = "Telescope changetheme" }
       -- more... check nvconfig.lua file for full list of buttons
     },
   }
}
-- require("configs.luasnip") -- Load LuaSnip Config


return options

