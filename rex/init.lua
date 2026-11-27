-- Rex config (read by the Rex server). After editing: rex config reload

-- cmd+k clears the screen, like in Ghostty
rex.bind("cmd+k", "pane.send_key", { key = "ctrl+l" })

-- Change Session moves from cmd+k to shift+cmd+k
rex.bind("shift+cmd+k", "session.switch")

-- New Project Session…: asks for a folder and opens a session named after it,
-- with my standard tabs, all starting in that folder.
local project_tabs = { "zsh", "code", "git", "todo", "ai" }
-- pane names that differ from their tab name (others use the tab name)
local project_pane_names = { code = "nvim" }

rex.action{
  name        = "project_session",
  title       = "New Project Session…",
  description = "Open a session with my standard tabs in a project folder",
  keywords    = "project session new folder tabs",
  args        = { dir = "string?", label = "string?" },
  run         = function(ctx, args)
    local dir = args.dir or rex.ui.input{
      title   = "Project folder",
      value   = "~/",
      confirm = "Create session",
    }
    if dir == nil or dir == "" then return end
    dir = dir:match("^%s*(.-)%s*$")           -- strip spaces around it
    if dir == "" then return end
    dir = dir:gsub("^~", os.getenv("HOME"))
    dir = dir:gsub("/+$", "")

    local check, cerr = rex.exec({ "/bin/test", "-d", dir })
    if check == nil then error("Could not check folder: " .. tostring(cerr), 0) end
    if not check.ok then error("Not a folder: " .. dir, 0) end

    local s, err = rex.call("session.create", {
      label = args.label or dir:match("([^/]+)$"),
    })
    if err ~= nil then error(err, 0) end

    -- attach to the new session; session commands only work on attached sessions
    local _, aerr = rex.call("session.attach", { session_id = s.session_id })
    if aerr ~= nil then error(aerr, 0) end

    -- add the tabs one by one, each with its name
    local first_window
    for _, name in ipairs(project_tabs) do
      local w, werr = rex.session.new_window{
        session_id   = s.session_id,
        window_label = name,
        focus        = false,
        layout       = rex.layout.block{
          flavor  = "com.superlogical.terminal.shell",
          options = { cwd = dir },
        },
      }
      if werr ~= nil then error(werr, 0) end
      first_window = first_window or w.window_id
      -- give the pane the same name as its tab (shown in the pane header)
      rex.session.set_block_label{
        session_id = s.session_id,
        block_id   = w.block_ids[1],
        label      = project_pane_names[name] or name,
      }
    end

    -- open on the first tab, and switch the app to the new session
    rex.session.focus_window{ session_id = s.session_id, window_id = first_window }
    if ctx.client_id then
      rex.client.queue("session.select", {
        session_id = s.session_id,
        window_id  = first_window,
      })
      -- workaround for a Rex bug: without a short pause the app drops the
      -- switch because it doesn't know the new tabs yet (Discord, Oct 2026)
      rex.exec({ "sleep", "0.2" })
    end
    return { session_id = s.session_id }
  end,
}
