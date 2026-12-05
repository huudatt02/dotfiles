return {
  "folke/tokyonight.nvim",
  lazy = false,
  priority = 1000,
  opts = {
    style = "moon",
    transparent = true,
    terminal_colors = true,
    styles = {
      sidebars = "transparent",
      floats = "transparent",
    },
    on_colors = function(c)
      c.git.add = c.green
      c.git.change = c.yellow
      c.git.delete = c.red
    end,
    on_highlights = function(hl, c)
      hl.LineNr = { fg = c.orange }
      hl.LineNrAbove = { fg = c.dark3 }
      hl.LineNrBelow = { fg = c.dark3 }
      hl.LspInlayHint = { fg = c.dark3, italic = true }

      hl.Pmenu = { fg = c.magenta, bg = c.none }

      hl.SnacksPickerTree = { fg = c.dark3 }
    end,
  },
  config = function(_, opts)
    require("tokyonight").setup(opts)
    vim.cmd.colorscheme("tokyonight")
  end,
}
