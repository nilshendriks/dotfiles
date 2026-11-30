-- All plugins are declared here, in one vim.pack.add call
local plugins = {}

if #plugins > 0 then
  vim.pack.add(plugins)
end

-- One file per plugin group, e.g. require("neolab.plugins.ui")

-- Plugin keymaps last
require("neolab.plugins.keymaps")
