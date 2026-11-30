-- Lazygit in a snacks float. Files opened from lazygit (`e`) land in the
-- window lazygit was started from, instead of a new tab.
local M = {}

local origin_win = nil

function M.open()
  origin_win = vim.api.nvim_get_current_win()
  Snacks.lazygit()
end

function M.focus_origin()
  if origin_win and vim.api.nvim_win_is_valid(origin_win) then
    pcall(vim.api.nvim_set_current_win, origin_win)
  end
end

--- Shell command for lazygit's os.edit / os.editAtLine (POSIX sh syntax).
--- Inside Neovim: quit lazygit, focus the origin window, open the file there.
function M.edit_command(opts)
  local at_line = opts and opts.at_line
  local server = 'nvim --server "$NVIM"'
  local inside = {
    server .. ' --remote-send "q"',
    server
      .. [[ --remote-send '<Cmd>lua require("neolab.utils").lazygit.focus_origin()<CR>']],
    server .. " --remote {{filename}}",
  }
  if at_line then
    inside[#inside + 1] = server .. ' --remote-send ":{{line}}<CR>"'
  end
  local outside = at_line and "nvim +{{line}} -- {{filename}}"
    or "nvim -- {{filename}}"
  return ('if [ -z "$NVIM" ]; then %s; else %s; fi'):format(
    outside,
    table.concat(inside, "; ")
  )
end

return M
