local lint = {
  unknownProperties = "warning",
  duplicateProperties = "warning",
}

return {
  settings = {
    css = {
      validate = true,
      lint = vim.tbl_extend("force", lint, {
        duplicateDeclarations = "warning",
        emptyRules = "error",
        importStatement = "warning",
        zeroUnits = "warning",
      }),
    },
    scss = { validate = true, lint = lint },
    less = { validate = true, lint = lint },
  },
}
