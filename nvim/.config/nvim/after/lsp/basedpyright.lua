return {
  settings = {
    basedpyright = {
      disableOrganizeImports = true,
      analysis = {
        ignore = { "*" },
        diagnosticMode = "openFilesOnly",
        inlayHints = {
          callArgumentNames = true,
        },
      },
    },
  },
}
