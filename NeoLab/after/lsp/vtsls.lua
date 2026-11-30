local lang = {
  inlayHints = {
    parameterNames = { enabled = "all" },
    parameterTypes = { enabled = true },
    variableTypes = { enabled = true },
    propertyDeclarationTypes = { enabled = true },
    functionLikeReturnTypes = { enabled = true },
    enumMemberValues = { enabled = true },
  },
  tsserver = {
    experimental = { enableProjectDiagnostics = true },
  },
}

return {
  filetypes = {
    "javascript",
    "javascriptreact",
    "typescript",
    "typescriptreact",
  },
  settings = {
    typescript = vim.tbl_extend("force", lang, {
      suggestionActions = { enabled = false },
    }),
    javascript = lang,
  },
}
