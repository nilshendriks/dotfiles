-- Blender's bundled Python packages, when Blender is installed
local blender = vim.fn.glob(
  "/Applications/Blender.app/Contents/Resources/*/python/lib/python3.13/site-packages"
)

return {
  settings = {
    python = {
      analysis = {
        typeCheckingMode = "strict",
        extraPaths = blender ~= "" and { blender } or {},
        inlayHints = {
          variableTypes = true,
          functionReturnTypes = true,
          parameterTypes = true,
          parameterNames = "all",
        },
      },
    },
  },
}
