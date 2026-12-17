-- Shared setup/load logic. Each theme module is `require("neovim_colorscheme.engine").new(name)`.
local defaults = {
  -- Leave Normal/SignColumn/FoldColumn background unset so the terminal shows through.
  transparent = false,
  -- Set g:terminal_color_0 .. g:terminal_color_15 for :terminal buffers.
  terminal_colors = true,
  italic = {
    comments = true,
    keywords = false,
    functions = false,
    strings = false,
    variables = false,
  },
  -- function(hl, palette, name, roles): edit the `hl` table in place before it is applied.
  on_highlights = nil,
}

local function supported(name)
  if vim.fn.has("nvim-0.11") == 1 then
    return true
  end
  vim.notify(name .. ": Neovim 0.11 or newer is required", vim.log.levels.ERROR)
  return false
end

local function new(name)
  local M = {}
  M.config = vim.deepcopy(defaults)

  function M.setup(opts)
    if not supported(name) then
      return
    end
    vim.validate("opts", opts, "table", true)
    opts = vim.deepcopy(opts or {})
    -- Accept italic = true/false as shorthand for every kind of text.
    if type(opts.italic) == "boolean" then
      local all = opts.italic
      opts.italic = {}
      for k in pairs(defaults.italic) do
        opts.italic[k] = all
      end
    end
    vim.validate("opts.italic", opts.italic, "table", true)
    M.config = vim.tbl_deep_extend("force", vim.deepcopy(defaults), opts)
  end

  function M.load()
    if not supported(name) then
      return
    end

    -- Drop cached modules so edits to the palette apply on the next :colorscheme.
    package.loaded[name .. ".theme"] = nil
    package.loaded["neovim_colorscheme.highlights"] = nil

    local theme = require(name .. ".theme")
    local hl = require("neovim_colorscheme.highlights").build(theme, M.config)

    if type(M.config.on_highlights) == "function" then
      M.config.on_highlights(hl, theme.palette, name, theme.roles)
    end

    vim.cmd("highlight clear")
    if vim.fn.exists("syntax_on") == 1 then
      vim.cmd("syntax reset")
    end
    vim.o.background = "dark"
    vim.g.colors_name = name

    for group, spec in pairs(hl) do
      vim.api.nvim_set_hl(0, group, spec)
    end

    if M.config.terminal_colors then
      for i, color in ipairs(theme.terminal) do
        vim.g["terminal_color_" .. (i - 1)] = color
      end
    end
  end

  return M
end

return { new = new }
