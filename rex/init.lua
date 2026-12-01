-- Rex config (read by the Rex server). After editing: rex config reload

-- cmd+k clears the screen, like in Ghostty
rex.bind("cmd+k", "pane.send_key", { key = "ctrl+l" })

-- Change Session moves from cmd+k to shift+cmd+k
rex.bind("shift+cmd+k", "session.switch")

-- From Herdr: alt+left/right switch tabs, alt+up/down switch sessions
-- (alt+left/right replace Rex's word-left/right in the shell)
rex.bind("alt+left", "client.tab.previous")
rex.bind("alt+right", "client.tab.next")
rex.bind("alt+up", "session.previous")
rex.bind("alt+down", "session.next")

-- ctrl+tab / ctrl+shift+tab cycle through panes (replaces Rex's next/previous tab)
rex.bind("ctrl+tab", "pane.focus_next")
rex.bind("ctrl+shift+tab", "pane.focus_previous")

-- New Project Session…: asks for a folder and opens a session named after it,
-- with my standard tabs, all starting in that folder.
local project_tabs = { "code", "git", "dev-server", "zsh" }
-- tabs with more than one pane, side by side, left to right
-- (any other tab has one pane, named after the tab)
local project_tab_panes = { code = { "ai", "nvim" } }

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
    -- make sure the project has a TODO.md (an existing one is left untouched)
    local todo, terr = rex.exec({ "/bin/sh", "-c", '[ -e "$1" ] || : > "$1"', "sh", dir .. "/TODO.md" })
    if todo == nil or not todo.ok then
      error("Could not create TODO.md: " .. tostring(terr or todo.stderr), 0)
    end

    -- a shell pane in the project folder; the "nvim" pane opens TODO.md in my
    -- nvim setup (same as the zsh alias nn) and drops back to a shell when you quit it
    local function pane(pane_name)
      local options = { cwd = dir }
      if pane_name == "nvim" then
        options.command     = { "/bin/sh", "-c",
          'NVIM_APPNAME=NeoNirusu nvim TODO.md; exec "${SHELL:-/bin/zsh}" -l' }
        options.interactive = true   -- read ~/.zshrc so nvim sees the usual environment
      end
      return rex.layout.block{ flavor = "com.superlogical.terminal.shell", options = options }
    end

    for _, name in ipairs(project_tabs) do
      local panes = project_tab_panes[name] or { name }
      local layout = pane(panes[1])
      if #panes == 2 then
        layout = rex.layout.horizontal(0.5, pane(panes[1]), pane(panes[2]))
      end
      local w, werr = rex.session.new_window{
        session_id   = s.session_id,
        window_label = name,
        focus        = false,
        layout       = layout,
      }
      if werr ~= nil then error(werr, 0) end
      first_window = first_window or w.window_id
      -- name each pane (shown in the pane header)
      for i, block_id in ipairs(w.block_ids) do
        rex.session.set_block_label{
          session_id = s.session_id,
          block_id   = block_id,
          label      = panes[i] or name,
        }
      end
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
