return {
  "mikavilpas/yazi.nvim",
  version = "*",
  event = "VeryLazy",
  dependencies = {
    { "nvim-lua/plenary.nvim", lazy = true },
  },
  -- stylua: ignore
  keys = {
    { "<leader>yy", "<cmd>Yazi<cr>", desc = "Open Yazi", mode = { "n", "v" } },
    { "<leader>yc", "<cmd>Yazi cwd<cr>", desc = "Yazi (cwd)" },
    { "<leader>yr", "<cmd>Yazi toggle<cr>", desc = "Resume Yazi" },
  },
  opts = {
    open_for_directories = false,
    keymaps = {
      show_help = "<f1>",
    },
  },
  init = function()
    vim.g.loaded_netrwPlugin = 1
  end,
}
