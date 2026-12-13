vim.opt_local.expandtab = true
vim.opt_local.tabstop = 4
vim.opt_local.shiftwidth = 4
vim.opt_local.softtabstop = 4

local bufname = vim.api.nvim_buf_get_name(0)
local root_dir = vim.fs.root(bufname, {
  "mvnw", -- Maven
  "gradlew", -- Gradle
  "settings.gradle", -- Gradle
  "settings.gradle.kts", -- Gradle
  ".git",
  "build.xml", -- Ant
  "pom.xml", -- Maven
  "build.gradle", -- Gradle
  "build.gradle.kts", -- Gradle
}) or vim.fs.dirname(bufname)

local project_name = vim.fs.basename(root_dir)
local workspace_dir = vim.fn.stdpath("data") .. "/jdtls-workspace/" .. project_name
local mason_path = vim.fn.stdpath("data") .. "/mason"
local jdtls_path = mason_path .. "/packages/jdtls"

local lombok_path = jdtls_path .. "/lombok.jar"
local jar_path = vim.fn.glob(jdtls_path .. "/plugins/org.eclipse.equinox.launcher_*.jar")

local java_debug_path = mason_path .. "/packages/java-debug-adapter/extension/server"
local java_test_path = mason_path .. "/packages/java-test/extension/server"

local bundles = {
  vim.fn.glob(java_debug_path .. "/com.microsoft.java.debug.plugin-*.jar", 1),
}
local java_test_bundles = vim.split(vim.fn.glob(java_test_path .. "/*.jar", 1), "\n")
local excluded = {
  "com.microsoft.java.test.runner-jar-with-dependencies.jar",
  "jacocoagent.jar",
}
for _, java_test_jar in ipairs(java_test_bundles) do
  local fname = vim.fn.fnamemodify(java_test_jar, ":t")
  if not vim.tbl_contains(excluded, fname) then
    table.insert(bundles, java_test_jar)
  end
end
vim.list_extend(bundles, require("spring_boot").java_extensions())

local status, jdtls = pcall(require, "jdtls")
if not status then
  return
end

local extendedClientCapabilities = jdtls.extendedClientCapabilities
extendedClientCapabilities.resolveAdditionalTextEditsSupport = true

local os_config_path = jdtls_path .. "/" .. "config_mac_arm"

local config = {
  name = "jdtls",
  on_attach = function()
    require("jdtls").setup_dap({ hotcodereplace = "auto" })
    require("jdtls.dap").setup_dap_main_class_configs()
  end,
  cmd = {
    "java",
    "-Declipse.application=org.eclipse.jdt.ls.core.id1",
    "-Dosgi.bundles.defaultStartLevel=4",
    "-Declipse.product=org.eclipse.jdt.ls.core.product",
    "-Dlog.level=ALL",
    "-Xms1G",
    "-Xmx4G",
    "--add-modules=ALL-SYSTEM",
    "--add-opens",
    "java.base/java.util=ALL-UNNAMED",
    "--add-opens",
    "java.base/java.lang=ALL-UNNAMED",
    "-javaagent:" .. lombok_path,
    "-jar",
    jar_path,
    "-configuration",
    os_config_path,
    "-data",
    workspace_dir,
  },
  root_dir = root_dir,
  settings = {
    java = {
      eclipse = {
        downloadSources = true,
      },
      maven = {
        downloadSources = true,
      },
      format = {
        enabled = true,
      },
      saveActions = {
        organizeImports = true,
      },
      referencesCodeLens = {
        enabled = true,
      },
      references = {
        includeDecompiledSources = true,
      },
      inlayHints = {
        parameterNames = {
          enabled = "all",
        },
      },
      configuration = {
        updateBuildConfiguration = "interactive",
      },
      sources = {
        organizeImports = {
          starThreshold = 9999,
          staticThreshold = 9999,
        },
      },
      signatureHelp = {
        enabled = true,
        description = {
          enabled = true,
        },
      },
    },
  },
  init_options = {
    bundles = bundles,
    extendedClientCapabilities = extendedClientCapabilities,
  },
}
require("jdtls").start_or_attach(config)

local function map(mode, lhs, rhs, desc)
  vim.keymap.set(mode, lhs, rhs, {
    buffer = true,
    desc = desc,
  })
end
-- stylua: ignore start
map("n", "<leader>co", jdtls.organize_imports, { desc = "Organize Imports" })
map("n", "<leader>crv", jdtls.extract_variable, { desc = "Extract Variable" })
map("v", "<leader>crv", function() jdtls.extract_variable(true) end, { desc = "Extract Variable" })
map("n", "<leader>crc", jdtls.extract_constant, { desc = "Extract Constant" })
map("v", "<leader>crc", function() jdtls.extract_constant(true) end, { desc = "Extract Constant" })
map("v", "<leader>crm", function() jdtls.extract_method(true) end, { desc = "Extract Method" })

map("n", "<leader>df", jdtls.test_class, { desc = "Test Class" })
map("n", "<leader>dn", jdtls.test_nearest_method, { desc = "Test Nearest Method" })
-- stylua: ignore end
