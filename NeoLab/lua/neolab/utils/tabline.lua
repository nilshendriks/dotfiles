-- Custom tabline: tab number, filename, unsaved marker; names truncated to fit
local M = {}

function M.render()
  local current = vim.fn.tabpagenr()
  local total = vim.fn.tabpagenr("$")
  local max_name = math.max(8, math.floor(vim.o.columns / total) - 8)
  local parts = {}

  for i = 1, total do
    local buflist = vim.fn.tabpagebuflist(i)
    local buf = buflist[vim.fn.tabpagewinnr(i)]
    local name = vim.fn.fnamemodify(vim.api.nvim_buf_get_name(buf), ":t")
    if name == "" then
      name = "[No Name]"
    end
    if vim.fn.strchars(name) > max_name then
      name = vim.fn.strcharpart(name, 0, max_name - 1) .. "…"
    end

    local modified = false
    for _, b in ipairs(buflist) do
      if vim.bo[b].modified then
        modified = true
      end
    end

    local hl = i == current and "%#TabLineSel#" or "%#TabLine#"
    parts[#parts + 1] = ("%s%%%dT %d %s%s "):format(
      hl,
      i,
      i,
      name,
      modified and " ●" or ""
    )
  end

  return table.concat(parts) .. "%#TabLineFill#%T"
end

return M
