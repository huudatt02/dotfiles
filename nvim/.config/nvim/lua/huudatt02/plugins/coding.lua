return {
  {
    "JoosepAlviste/nvim-ts-context-commentstring",
    opts = {
      enable_autocmd = false,
    },
  },
  {
    "numToStr/Comment.nvim",
    event = "VeryLazy",
    dependencies = {
      "JoosepAlviste/nvim-ts-context-commentstring",
    },
    opts = function()
      return {
        pre_hook = require("ts_context_commentstring.integrations.comment_nvim").create_pre_hook(),
      }
    end,
  },
  {
    "nvim-mini/mini.pairs",
    version = false,
    event = "VeryLazy",
    opts = {},
  },
  {
    "nvim-mini/mini.surround",
    version = false,
    event = "VeryLazy",
    opts = {},
  },
  {
    "stevearc/quicker.nvim",
    ft = "qf",
    opts = {
      follow = {
        enabled = true,
      },
      highlight = {
        load_buffers = false,
      },
      keys = {
        {
          ">",
          function()
            require("quicker").expand({ before = 2, after = 2, add_to_existing = true })
            vim.api.nvim_win_set_height(0, math.min(20, vim.api.nvim_buf_line_count(0)))
          end,
          desc = "Expand quickfix context",
        },
        {
          "<",
          function()
            require("quicker").collapse()
            vim.api.nvim_win_set_height(0, math.max(4, math.min(10, vim.api.nvim_buf_line_count(0))))
          end,
          desc = "Collapse quickfix context",
        },
      },
    },
    -- stylua: ignore
    keys = {
      { "<leader>uq", function() require("quicker").toggle() end, desc = "Toggle Quickfix" },
      { "<leader>ul", function() require("quicker").toggle({ loclist = true }) end, desc = "Toggle Location List" },
    },
  },
}
