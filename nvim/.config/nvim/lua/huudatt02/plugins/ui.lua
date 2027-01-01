return {
  {
    "nvim-lualine/lualine.nvim",
    event = "VeryLazy",
    opts = function()
      local mode = {
        "mode",
        fmt = function(str)
          if vim.fn.winwidth(0) < 100 then
            return str:sub(1, 1)
          end
          return str
        end,
      }

      local branch = { "branch", icon = "" }

      local diagnostics = {
        "diagnostics",
        symbols = {
          error = " ",
          warn = " ",
          hint = " ",
          info = " ",
        },
      }

      local diff = {
        "diff",
        source = function()
          local gitsigns = vim.b.gitsigns_status_dict
          if gitsigns then
            return {
              added = gitsigns.added,
              modified = gitsigns.changed,
              removed = gitsigns.removed,
            }
          end
        end,
      }

      return {
        options = {
          theme = "auto",
          component_separators = "",
          section_separators = "",
          disabled_filetypes = {},
          globalstatus = false,
        },
        sections = {
          lualine_a = { mode },
          lualine_b = { branch, diff, diagnostics },
          lualine_c = {
            {
              function()
                return " "
              end,
              separator = "",
              padding = 0,
            },
            {
              "filetype",
              icon_only = true,
              separator = "",
              padding = 0,
            },
            {
              "filename",
              padding = 0,
            },
          },
          lualine_x = { "encoding" },
          lualine_y = { "progress" },
          lualine_z = { "location" },
        },
        extensions = { "lazy", "mason", "neo-tree", "quickfix", "nvim-dap-ui" },
      }
    end,
  },
  {
    "nvim-mini/mini.icons",
    version = false,
    lazy = true,
    opts = {
      file = {
        [".keep"] = { glyph = "󰊢", hl = "MiniIconsGrey" },
        ["devcontainer.json"] = { glyph = "", hl = "MiniIconsAzure" },
        [".go-version"] = { glyph = "", hl = "MiniIconsBlue" },
        ["go.mod"] = { glyph = "", hl = "MiniIconsCyan" },
        ["go.sum"] = { glyph = "", hl = "MiniIconsCyan" },
      },
      filetype = {
        env = { glyph = "", hl = "MiniIconsYellow" },
        dotenv = { glyph = "", hl = "MiniIconsYellow" },
        go = { glyph = "", hl = "MiniIconsBlue" },
        gotmpl = { glyph = "", hl = "MiniIconsGrey" },
      },
    },
    init = function()
      package.preload["nvim-web-devicons"] = function()
        require("mini.icons").mock_nvim_web_devicons()
        return package.loaded["nvim-web-devicons"]
      end
    end,
  },
  {
    "folke/noice.nvim",
    event = "VeryLazy",
    dependencies = {
      "MunifTanjim/nui.nvim",
    },
    opts = {
      notify = {
        enabled = false,
      },
      lsp = {
        override = {
          ["vim.lsp.util.convert_input_to_markdown_lines"] = true,
          ["vim.lsp.util.stylize_markdown"] = true,
          ["cmp.entry.get_documentation"] = true,
        },
        signature = {
          enabled = false,
        },
      },
      routes = {
        {
          filter = {
            event = "msg_show",
            any = {
              { find = "%d+L, %d+B" },
              { find = "; after #%d+" },
              { find = "; before #%d+" },
              { find = "%d fewer lines" },
              { find = "%d more lines" },
            },
          },
          view = "mini",
        },
      },
      presets = {
        bottom_search = true,
        command_palette = false,
        long_message_to_split = true,
        inc_rename = false,
        lsp_doc_border = true,
      },
    },
  },
  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = {
      preset = "helix",
      spec = {
        {
          mode = { "n", "x" },
          { "<leader>b", group = "Buffers", icon = "" },
          { "<leader>c", group = "Code", icon = "" },
          { "<leader>d", group = "Debug", icon = "" },
          { "<leader>e", desc = "Explorer", icon = "" },
          { "<leader>y", group = "Yazi", icon = "󰇥" },
          { "<leader>f", group = "Files", icon = "󰈮" },
          { "<leader>g", group = "Git", icon = "" },
          { "<leader>h", group = "Hunks", icon = "" },
          { "<leader>l", group = "LSP", icon = "" },
          { "<leader>n", group = "Notify", icon = "󰋚" },
          { "<leader>o", group = "OpenCode", icon = "󰚩" },
          { "<leader>q", desc = "Quit", icon = "󰅙" },
          { "<leader>Q", desc = "Quit All", icon = "󰅙" },
          { "<leader>s", group = "Search", icon = "" },
          { "<leader>t", group = "Test", icon = "󰙨" },
          { "<leader>u", group = "UI", icon = "" },
          { "g", group = "Goto" },
          { "gr", group = "LSP" },
          { "s", group = "Surround" },
          { "z", group = "Fold" },
          { "[", group = "Prev" },
          { "]", group = "Next" },
        },
      },
    },
    -- stylua: ignore
    keys = {
      { "<leader>?", function() require("which-key").show({ global = false }) end, desc = "Buffer Local Keymaps" },
    },
  },
}
