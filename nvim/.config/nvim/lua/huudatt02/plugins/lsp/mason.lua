return {
  {
    "mason-org/mason.nvim",
    opts = {
      ui = {
        border = "rounded",
        icons = {
          package_installed = "✓",
          package_pending = "➜",
          package_uninstalled = "✗",
        },
      },
    },
  },

  {
    "mason-org/mason-lspconfig.nvim",
    opts = {
      ensure_installed = {
        "basedpyright",
        "bashls",
        "buf_ls",
        "cssls",
        "docker_language_server",
        "emmet_language_server",
        "gopls",
        "jdtls",
        "jsonls",
        "lua_ls",
        "oxlint",
        "ruff",
        "rust_analyzer",
        "superhtml",
        "tailwindcss",
        "tsc",
        "yamlls",
      },
      automatic_enable = {
        exclude = {
          "jdtls",
          "rust_analyzer",
        },
      },
    },
  },

  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    opts = {
      ensure_installed = {
        "codelldb",
        "debugpy",
        "delve",
        "goimports",
        "gofumpt",
        "golangci-lint",
        "gotestsum",
        -- "google-java-format",
        "java-debug-adapter",
        "java-test",
        "js-debug-adapter",
        "ktlint",
        "oxfmt",
        "shellcheck",
        "shfmt",
        "stylua",
        "vscode-spring-boot-tools",
      },
    },
  },
}
