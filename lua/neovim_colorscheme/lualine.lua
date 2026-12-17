-- Builds a lualine theme from a colorscheme's roles.
return function(name)
  local r = require(name .. ".theme").roles

  local function mode(accent)
    return {
      a = { fg = r.bg, bg = accent, gui = "bold" },
      b = { fg = r.fg, bg = r.bg_visual },
      c = { fg = r.fg, bg = r.bg_cursorline },
    }
  end

  return {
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
end
