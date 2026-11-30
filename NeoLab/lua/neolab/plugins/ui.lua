-- Icons, statusline, window labels, key hints

-- Icons (also stands in for the nvim-web-devicons API)
require("mini.icons").setup()
MiniIcons.mock_nvim_web_devicons()

-- Statusline
local function project_root()
  local root = vim.fs.root(0, ".git") or vim.uv.cwd()
  return "󰉋 " .. vim.fs.basename(root)
end

local function macro_recording()
  local reg = vim.fn.reg_recording()
  return reg ~= "" and ("recording @" .. reg) or ""
end

require("lualine").setup({
  options = {
    theme = "auto",
    globalstatus = true,
    section_separators = "",
    component_separators = "",
  },
  sections = {
    lualine_a = { "mode" },
    lualine_b = { "branch" },
    lualine_c = { project_root, "filetype" },
    lualine_x = { macro_recording, "diagnostics", "diff" },
    lualine_y = { "progress" },
    lualine_z = { "location" },
  },
})

-- Show/hide the macro indicator right away
vim.api.nvim_create_autocmd({ "RecordingEnter", "RecordingLeave" }, {
  group = vim.api.nvim_create_augroup("neolab_lualine", { clear = true }),
  callback = function()
    vim.schedule(function()
      require("lualine").refresh()
    end)
  end,
})

-- Window labels: filename in each window's corner, hidden near the cursor
require("incline").setup({
  window = { margin = { horizontal = 1, vertical = 0 } },
  hide = { cursorline = true },
  render = function(props)
    local name = vim.fn.fnamemodify(vim.api.nvim_buf_get_name(props.buf), ":t")
    if name == "" then
      name = "[No Name]"
    end
    if vim.bo[props.buf].modified then
      name = "[+] " .. name
    end
    return { { name, guifg = "#ffffff", guibg = "#009ce1" } }
  end,
})

-- Key hints: press a prefix (like <leader>) and see what follows
require("which-key").setup({ preset = "modern" })
require("which-key").add({
  { "<leader>b", group = "buffers" },
  { "<leader>f", group = "find" },
  { "<leader>g", group = "git" },
  { "<leader>l", group = "lsp" },
  { "<leader>s", group = "search" },
  { "<leader>y", group = "copy for agents" },
})
