local options = {

  base46 = {
    theme = "catppuccin",
    hl_add = {},
    hl_override = {},
    integrations = {},
    changed_themes = {},
    transparency = true,
    theme_toggle = { "catppuccin", "rosepine" },
  },

  ui = {
    cmp = {
      icons = true,
      lspkind_text = true,
      style = "atom_colored",
    },
    telescope = { style = "borderless" },
    statusline = {
      theme = "minimal",
      separator_style = "round",
      order = nil,
      modules = nil,
    },
    tabufline = {
      enabled = true,
      lazyload = true,
      order = { "treeOffset", "buffers", "tabs", "btns" },
      modules = nil,
    },
    term = {
      winopts = { number = true, relativenumber = true },
      sizes = { sp = 0.3, vsp = 0.2, ["bo sp"] = 0.3, ["bo vsp"] = 0.2 },
      float = {
        relative = "editor",
        row = 0.3,
        col = 0.25,
        width = 0.5,
        height = 0.4,
        border = "single",
      },
    },
  },

  lsp = { signature = true },

  cheatsheet = {
    theme = "grid",
    excluded_groups = { "terminal (t)", "autopairs", "Nvim", "Opens" },
  },

  mason = {
    cmd = true,
    pkgs = {
      "marksman",
      "jdtls",
      "java-debug-adapter",
      "java-test",
      "google-java-format",
      "sqls",
      "sql-formatter",
      "pg_format",
      "stylua",
      "prettier",
      "black",
      "shfmt",
    },
  },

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
      { txt = "  Change Theme", keys = "Spc t h", cmd = "Telescope changetheme" },
    },
  },
}

return options
