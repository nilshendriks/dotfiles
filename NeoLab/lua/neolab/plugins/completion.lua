-- Completion (blink.cmp) and auto-pairs (mini.pairs)

-- Menu icon: color swatch for color items, otherwise the mini.icons kind icon
local function color_item(ctx)
  if ctx.item.source_name ~= "LSP" then
    return nil
  end
  return require("nvim-highlight-colors").format(
    ctx.item.documentation,
    { kind = ctx.kind }
  )
end

require("blink.cmp").setup({
  keymap = { preset = "default" },
  completion = {
    accept = { auto_brackets = { enabled = true } },
    ghost_text = { enabled = false },
    menu = {
      draw = {
        components = {
          kind_icon = {
            text = function(ctx)
              local color = color_item(ctx)
              if color and color.abbr ~= "" then
                return color.abbr .. ctx.icon_gap
              end
              return require("mini.icons").get("lsp", ctx.kind) .. ctx.icon_gap
            end,
            highlight = function(ctx)
              local color = color_item(ctx)
              if color and color.abbr_hl_group then
                return color.abbr_hl_group
              end
              local _, hl = require("mini.icons").get("lsp", ctx.kind)
              return hl
            end,
          },
        },
      },
    },
  },
  -- Signature help while typing; <C-k> toggles it
  signature = { enabled = true },
  cmdline = { enabled = true },
})

require("mini.pairs").setup()
