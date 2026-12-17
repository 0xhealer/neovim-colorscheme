-- lualine theme for justblack, built from the same roles as the colorscheme.
-- Use it with: require("lualine").setup({ options = { theme = "justblack" } })
local r = require("justblack.theme").roles

local function mode(accent)
  return {
    a = { fg = r.bg, bg = accent, gui = "bold" },
    b = { fg = r.fg, bg = r.bg_visual },
    c = { fg = r.fg, bg = r.bg_cursorline },
  }
end

local theme = {
  normal = mode(r.func),
  insert = mode(r.string),
  visual = mode(r.keyword),
  replace = mode(r.error),
  command = mode(r.number),
  terminal = mode(r.info),
  inactive = {
    a = { fg = r.comment, bg = r.bg_cursorline },
    b = { fg = r.comment, bg = r.bg_cursorline },
    c = { fg = r.comment, bg = r.bg_cursorline },
  },
}

return theme
