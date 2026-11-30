-- Helpers for working with coding agents (Claude Code):
-- copy file paths with line numbers, copy code as a Markdown block
local M = {}

-- Filetypes whose Markdown fence name differs
local fence_lang = {
  javascriptreact = "jsx",
  typescriptreact = "tsx",
  sh = "bash",
}

local function project_root(buf)
  return vim.fs.root(buf, ".git") or vim.uv.cwd()
end

--- Current line, or the selected line range when in visual mode.
local function line_range()
  local mode = vim.fn.mode()
  if mode == "v" or mode == "V" or mode == "\22" then
    local s, e = vim.fn.line("v"), vim.fn.line(".")
    return math.min(s, e), math.max(s, e), true
  end
  local l = vim.fn.line(".")
  return l, l, false
end

local function lines_suffix(s, e)
  return s == e and ("#L" .. s) or ("#L%d-L%d"):format(s, e)
end

local function copy(text, label)
  vim.fn.setreg("+", text)
  vim.notify("Copied " .. label)
end

local function leave_visual(was_visual)
  if was_visual then
    vim.api.nvim_feedkeys(vim.keycode("<Esc>"), "n", false)
  end
end

--- Copy the file path (relative to the project root, or absolute) + #L<line(s)>.
function M.copy_path(absolute)
  local buf = vim.api.nvim_get_current_buf()
  local file = vim.api.nvim_buf_get_name(buf)
  if file == "" then
    vim.notify("Buffer has no file", vim.log.levels.WARN)
    return
  end
  local path = absolute and file
    or (vim.fs.relpath(project_root(buf), file) or file)
  local s, e, visual = line_range()
  local text = path .. lines_suffix(s, e)
  copy(text, text)
  leave_visual(visual)
end

--- Copy the file name, or the path (relative or absolute) without line number.
---@param what "name"|"relative"|"absolute"
function M.copy_file(what)
  local buf = vim.api.nvim_get_current_buf()
  local file = vim.api.nvim_buf_get_name(buf)
  if file == "" then
    vim.notify("Buffer has no file", vim.log.levels.WARN)
    return
  end
  local text = what == "name" and vim.fs.basename(file)
    or what == "relative" and (vim.fs.relpath(project_root(buf), file) or file)
    or file
  copy(text, text)
end

--- Copy the selected lines as a Markdown code block, preceded by
--- `path#Lstart-Lend` (path relative to the project root).
function M.copy_code_block()
  local buf = vim.api.nvim_get_current_buf()
  local file = vim.api.nvim_buf_get_name(buf)
  local s, e, visual = line_range()
  local path = file ~= "" and (vim.fs.relpath(project_root(buf), file) or file)
    or "[No Name]"
  local ft = vim.bo[buf].filetype
  local lines = vim.api.nvim_buf_get_lines(buf, s - 1, e, false)
  local text = table.concat({
    path .. lines_suffix(s, e),
    "```" .. (fence_lang[ft] or ft),
    table.concat(lines, "\n"),
    "```",
  }, "\n")
  copy(text, ("%d line(s) as code block"):format(e - s + 1))
  leave_visual(visual)
end

--- Open the nearest package.json (searching upward) in a large float.
function M.open_package_json()
  local start = vim.api.nvim_buf_get_name(0)
  start = start ~= "" and vim.fs.dirname(start) or vim.uv.cwd()
  local found = vim.fs.find("package.json", { upward = true, path = start })[1]
  if not found then
    vim.notify("No package.json found", vim.log.levels.WARN)
    return
  end
  local width = math.floor(vim.o.columns * 0.8)
  local height = math.floor(vim.o.lines * 0.8)
  local buf = vim.fn.bufadd(found)
  vim.fn.bufload(buf)
  vim.bo[buf].buflisted = true
  vim.api.nvim_open_win(buf, true, {
    relative = "editor",
    width = width,
    height = height,
    col = math.floor((vim.o.columns - width) / 2),
    row = math.floor((vim.o.lines - height) / 2),
    title = " " .. vim.fn.fnamemodify(found, ":~:.") .. " ",
    title_pos = "center",
  })
end

return M
