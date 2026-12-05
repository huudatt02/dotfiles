return {
  {
    "saghen/blink.cmp",
    version = "1.*",
    build = "cargo build --release",
    dependencies = {
      "onsails/lspkind.nvim",
      "rafamadriz/friendly-snippets",
    },
    event = { "InsertEnter", "CmdlineEnter" },
    opts = {
      keymap = {
        preset = "enter",
      },
      appearance = {
        nerd_font_variant = "mono",
      },
      completion = {
        list = { selection = { preselect = false, auto_insert = true } },
        menu = {
          draw = {
            treesitter = { "lsp" },
            components = {
              kind_icon = {
                text = function(ctx)
                  return require("lspkind").symbol_map[ctx.kind] or ""
                end,
              },
            },
          },
          border = "rounded",
        },
        accept = {
          auto_brackets = { enabled = true },
        },
        documentation = {
          auto_show = false,
          window = { border = "rounded" },
        },
        ghost_text = { enabled = true },
      },
      cmdline = {
        keymap = { preset = "inherit" },
        completion = {
          list = { selection = { preselect = false, auto_insert = true } },
          menu = { auto_show = true },
          ghost_text = { enabled = true },
        },
      },
      signature = {
        enabled = true,
        trigger = {
          enabled = false,
          show_on_trigger_character = false,
          show_on_insert_on_trigger_character = false,
        },
        window = { border = "rounded" },
      },
      sources = {
        default = { "lsp", "path", "snippets", "buffer" },
      },
      snippets = { preset = "luasnip" },
      fuzzy = { implementation = "prefer_rust_with_warning" },
    },
    opts_extend = { "sources.default" },
  },

  {
    "L3MON4D3/LuaSnip",
    version = "v2.*",
    event = "InsertEnter",
    build = "make install_jsregexp",
    dependencies = {
      "rafamadriz/friendly-snippets",
    },
    opts = {
      history = true,
      delete_check_events = "TextChanged",
    },
    config = function(_, opts)
      require("luasnip").setup(opts)

      require("luasnip.loaders.from_vscode").lazy_load()
      require("luasnip.loaders.from_lua").lazy_load({
        paths = { vim.fn.stdpath("config") .. "/lua/huudatt02/snippets" },
      })
    end,
  },
}
