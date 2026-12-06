-- Shared helpers, available as require("neolab.utils")
local M = {}

--- The project folder: the git root of the current file, or the cwd when the
--- file isn't in a git repo (or there is no file).
function M.project_root(buf)
  return vim.fs.root(buf or 0, ".git") or vim.uv.cwd()
end

--- Delete all buffers not shown in any window, skipping unsaved ones.
function M.close_hidden_buffers()
  local visible = {}
  for _, win in ipairs(vim.api.nvim_list_wins()) do
    visible[vim.api.nvim_win_get_buf(win)] = true
  end

  local closed, skipped = 0, 0
  for _, buf in ipairs(vim.api.nvim_list_bufs()) do
    if vim.bo[buf].buflisted and not visible[buf] then
      if vim.bo[buf].modified then
        skipped = skipped + 1
      else
        vim.api.nvim_buf_delete(buf, {})
        closed = closed + 1
      end
    end
  end

  local msg = ("Closed %d hidden buffer(s)"):format(closed)
  if skipped > 0 then
    msg = msg .. (", skipped %d unsaved"):format(skipped)
  end
  vim.notify(msg)
end

--- Open the version of this file from the commit that last changed the
--- current line (from git blame), in a new tab.
function M.open_blamed_version()
  local file = vim.api.nvim_buf_get_name(0)
  local line = vim.api.nvim_win_get_cursor(0)[1]
  local out = vim.fn.systemlist({
    "git",
    "-C",
    vim.fs.dirname(file),
    "blame",
    "--porcelain",
    "-L",
    line .. "," .. line,
    "--",
    file,
  })
  local sha = vim.v.shell_error == 0 and out[1] and out[1]:match("^(%x+) ")
  if not sha then
    vim.notify("Not in a git repository", vim.log.levels.WARN)
    return
  end
  if sha:match("^0+$") then
    vim.notify("Line not committed yet", vim.log.levels.WARN)
    return
  end
  vim.cmd("tab split")
  require("gitsigns").show(sha .. ":%")
end

--- Agentic coding helpers (see utils/agent.lua)
M.agent = require("neolab.utils.agent")

--- Lazygit helpers (see utils/lazygit.lua)
M.lazygit = require("neolab.utils.lazygit")

--- Tabline (see utils/tabline.lua)
function M.tabline()
  return require("neolab.utils.tabline").render()
end

return M
