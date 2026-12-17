-- Headless checks for every theme. From the repo root:
--   nvim --headless --clean --cmd "set rtp^=." -c "luafile tests/run.lua"
-- Exits 0 when every check passes, 1 otherwise.
local failures = 0
local function check(ok, msg)
  if not ok then
    failures = failures + 1
    io.stdout:write("FAIL " .. msg .. "\n")
  end
end

local function is_hex(v)
  return type(v) == "string" and v:match("^#%x%x%x%x%x%x$") ~= nil
end

-- WCAG relative luminance contrast, for a readability report
local function lum(hex)
  local function ch(i)
    local v = tonumber(hex:sub(i, i + 1), 16) / 255
    return v <= 0.03928 and v / 12.92 or ((v + 0.055) / 1.055) ^ 2.4
  end
  return 0.2126 * ch(2) + 0.7152 * ch(4) + 0.0722 * ch(6)
end
local function contrast(a, b)
  local l1, l2 = lum(a), lum(b)
  if l1 < l2 then
    l1, l2 = l2, l1
  end
  return (l1 + 0.05) / (l2 + 0.05)
end

-- Fail on any use of a deprecated Neovim API.
local deprecated = {}
vim.deprecate = function(name)
  table.insert(deprecated, name)
end

local ok_run, run_err = xpcall(function()
  local highlights = require("neovim_colorscheme.highlights")

  for _, name in ipairs({ "aura", "justblack", "wryan" }) do
    local plugin = require(name)
    local theme = require(name .. ".theme")

    for _, role in ipairs(highlights.required) do
      check(is_hex(theme.roles[role]), name .. ": role '" .. role .. "' missing or not #rrggbb")
    end
    check(#theme.terminal == 16, name .. ": terminal needs 16 colors, has " .. #theme.terminal)
    for i, col in ipairs(theme.terminal) do
      check(is_hex(col), name .. ": terminal[" .. i .. "] invalid")
    end

    -- every spec uses valid colors and every link points at a defined group
    for _, transparent in ipairs({ false, true }) do
      local hl = highlights.build(theme, { transparent = transparent, italic = {} })
      for group, spec in pairs(hl) do
        for _, key in ipairs({ "fg", "bg", "sp" }) do
          local v = spec[key]
          check(v == nil or v == "NONE" or is_hex(v), name .. ": " .. group .. "." .. key .. " = " .. tostring(v))
        end
        if spec.link then
          check(hl[spec.link] ~= nil, name .. ": " .. group .. " links to undefined " .. spec.link)
        end
      end
    end

    -- load through :colorscheme like a user would
    plugin.setup({})
    local ok, err = pcall(vim.cmd, "colorscheme " .. name)
    check(ok, name .. ": :colorscheme failed: " .. tostring(err))
    check(vim.g.colors_name == name, name .. ": colors_name is " .. tostring(vim.g.colors_name))
    local normal = vim.api.nvim_get_hl(0, { name = "Normal" })
    check(normal.bg == tonumber(theme.roles.bg:sub(2), 16), name .. ": Normal bg not applied")
    check(normal.fg == tonumber(theme.roles.fg:sub(2), 16), name .. ": Normal fg not applied")
    local kw = vim.api.nvim_get_hl(0, { name = "@keyword", link = false })
    check(kw.fg == tonumber(theme.roles.keyword:sub(2), 16), name .. ": @keyword does not resolve to keyword color")
    check(vim.g.terminal_color_15 == theme.terminal[16], name .. ": terminal colors not set")

    -- options
    plugin.setup({ transparent = true, italic = { comments = false } })
    vim.cmd("colorscheme " .. name)
    check(vim.api.nvim_get_hl(0, { name = "Normal" }).bg == nil, name .. ": transparent left a Normal bg")
    check(not vim.api.nvim_get_hl(0, { name = "Comment" }).italic, name .. ": italic.comments=false ignored")

    plugin.setup({
      on_highlights = function(hl)
        hl.Comment = { fg = "#123456" }
      end,
    })
    vim.cmd("colorscheme " .. name)
    check(vim.api.nvim_get_hl(0, { name = "Comment" }).fg == 0x123456, name .. ": on_highlights ignored")

    -- italic shorthand and the roles argument
    local seen_roles
    plugin.setup({
      italic = true,
      on_highlights = function(_, _, _, roles)
        seen_roles = roles
      end,
    })
    local ok_it, err_it = pcall(vim.cmd, "colorscheme " .. name)
    check(ok_it, name .. ": italic = true failed: " .. tostring(err_it))
    check(vim.api.nvim_get_hl(0, { name = "Comment" }).italic, name .. ": italic = true did not italicize comments")
    check(seen_roles and seen_roles.bg == theme.roles.bg, name .. ": on_highlights did not receive roles")

    -- lualine theme has every mode with a/b/c sections of valid colors
    local lt = require("lualine.themes." .. name)
    for _, m in ipairs({ "normal", "insert", "visual", "replace", "command", "terminal", "inactive" }) do
      for _, sec in ipairs({ "a", "b", "c" }) do
        local s = lt[m] and lt[m][sec]
        check(s and is_hex(s.fg) and is_hex(s.bg), name .. ": lualine " .. m .. "." .. sec .. " invalid")
      end
    end

    check(#deprecated == 0, name .. ": deprecated API used: " .. table.concat(deprecated, ", "))

    -- readability report against the editor background
    local r = theme.roles
    local parts = {}
    for _, role in ipairs({ "fg", "comment", "keyword", "func", "type", "string", "number", "punct", "line_nr" }) do
      table.insert(parts, string.format("%s %.1f", role, contrast(r[role], r.bg)))
    end
    io.stdout:write(string.format("%-10s contrast vs bg: %s\n", name, table.concat(parts, ", ")))
  end
end, debug.traceback)
if not ok_run then
  failures = failures + 1
  io.stdout:write("ERROR " .. tostring(run_err) .. "\n")
end

io.stdout:write(failures == 0 and "ALL CHECKS PASSED\n" or (failures .. " check(s) failed\n"))
vim.cmd(failures == 0 and "qall!" or "cquit!")
