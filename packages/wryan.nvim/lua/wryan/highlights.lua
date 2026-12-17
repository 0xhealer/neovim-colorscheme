-- Builds the highlight table from the semantic roles in theme.lua.
local function rgb(hex)
  assert(type(hex) == "string" and hex:match("^#%x%x%x%x%x%x$"), "expected #rrggbb, got " .. tostring(hex))
  return tonumber(hex:sub(2, 3), 16), tonumber(hex:sub(4, 5), 16), tonumber(hex:sub(6, 7), 16)
end

-- Mix `fg` over `bg`. alpha = 1 gives fg, alpha = 0 gives bg.
local function blend(fg, bg, alpha)
  local r1, g1, b1 = rgb(fg)
  local r2, g2, b2 = rgb(bg)
  local function ch(a, b)
    return math.floor(a * alpha + b * (1 - alpha) + 0.5)
  end
  return string.format("#%02x%02x%02x", ch(r1, r2), ch(g1, g2), ch(b1, b2))
end

local M = {}

-- Role names theme.lua must define. tests/run.lua checks this.
M.required = {
  -- ui
  "bg",
  "fg",
  "bg_float",
  "bg_cursorline",
  "bg_visual",
  "bg_search",
  "search_cur",
  "line_nr",
  "nontext",
  "border",
  "statusline_fg",
  "statusline_bg",
  "pmenu_sel",
  "match_paren",
  -- syntax
  "comment",
  "keyword",
  "conditional",
  "include",
  "macro",
  "preproc",
  "storage",
  "structure",
  "func",
  "type",
  "constant",
  "number",
  "string",
  "character",
  "escape",
  "regex",
  "operator",
  "punct",
  "identifier",
  "variable",
  "variable_builtin",
  "parameter",
  "property",
  "namespace",
  "label",
  "attribute",
  "symbol",
  "special",
  "todo",
  "tag",
  "tag_attr",
  "tag_delim",
  "title",
  "link",
  "url",
  "list",
  -- state
  "error",
  "warn",
  "info",
  "hint",
  "ok",
  "add",
  "change",
  "delete",
}

function M.build(theme, cfg)
  local c = theme.roles
  local it = cfg.italic or {}
  local bg = cfg.transparent and "NONE" or c.bg
  local hl = {}

  -- Editor UI ---------------------------------------------------------------
  hl.Normal = { fg = c.fg, bg = bg }
  hl.NormalNC = { link = "Normal" }
  hl.NormalFloat = { fg = c.fg, bg = c.bg_float }
  hl.FloatBorder = { fg = c.border, bg = c.bg_float }
  hl.FloatTitle = { fg = c.title, bg = c.bg_float, bold = true }
  hl.Cursor = { fg = c.bg, bg = c.fg }
  hl.lCursor = { link = "Cursor" }
  hl.CursorIM = { link = "Cursor" }
  hl.TermCursor = { link = "Cursor" }
  hl.CursorLine = { bg = c.bg_cursorline }
  hl.CursorColumn = { link = "CursorLine" }
  hl.ColorColumn = { bg = c.bg_cursorline }
  hl.LineNr = { fg = c.line_nr }
  hl.CursorLineNr = { fg = c.fg, bold = true }
  hl.SignColumn = { fg = c.line_nr, bg = bg }
  hl.FoldColumn = { fg = c.line_nr, bg = bg }
  hl.Folded = { fg = c.comment, bg = c.bg_cursorline }
  hl.NonText = { fg = c.nontext }
  hl.EndOfBuffer = { link = "NonText" }
  hl.Whitespace = { fg = c.nontext }
  hl.SpecialKey = { fg = c.nontext }
  hl.Visual = { bg = c.bg_visual }
  hl.VisualNOS = { link = "Visual" }
  hl.Search = { fg = c.fg, bg = c.bg_search }
  hl.IncSearch = { fg = c.bg, bg = c.search_cur }
  hl.CurSearch = { link = "IncSearch" }
  hl.Substitute = { link = "IncSearch" }
  hl.MatchParen = { fg = c.bg, bg = c.match_paren, bold = true }
  hl.Pmenu = { fg = c.fg, bg = c.bg_float }
  hl.PmenuSel = { fg = c.bg, bg = c.pmenu_sel, bold = true }
  hl.PmenuSbar = { bg = c.bg_visual }
  hl.PmenuThumb = { bg = c.line_nr }
  hl.WildMenu = { link = "PmenuSel" }
  hl.StatusLine = { fg = c.statusline_fg, bg = c.statusline_bg }
  hl.StatusLineNC = { fg = c.line_nr, bg = c.bg_float }
  hl.TabLine = { fg = c.line_nr, bg = c.bg_float }
  hl.TabLineFill = { bg = bg }
  hl.TabLineSel = { fg = c.fg, bg = bg, bold = true }
  hl.WinSeparator = { fg = c.border }
  hl.VertSplit = { link = "WinSeparator" }
  hl.WinBar = { fg = c.fg, bold = true }
  hl.WinBarNC = { fg = c.line_nr }
  hl.Title = { fg = c.title, bold = true }
  hl.Directory = { fg = c.func }
  hl.Conceal = { fg = c.escape }
  hl.ErrorMsg = { fg = c.error }
  hl.WarningMsg = { fg = c.warn }
  hl.MoreMsg = { fg = c.string }
  hl.ModeMsg = { fg = c.fg, bold = true }
  hl.Question = { fg = c.info }
  hl.QuickFixLine = { bg = c.bg_visual, bold = true }
  hl.SpellBad = { undercurl = true, sp = c.error }
  hl.SpellCap = { undercurl = true, sp = c.warn }
  hl.SpellLocal = { undercurl = true, sp = c.info }
  hl.SpellRare = { undercurl = true, sp = c.hint }
  hl.DiffAdd = { bg = blend(c.add, c.bg, 0.20) }
  hl.DiffChange = { bg = blend(c.change, c.bg, 0.12) }
  hl.DiffDelete = { fg = c.delete, bg = blend(c.delete, c.bg, 0.20) }
  hl.DiffText = { bg = blend(c.change, c.bg, 0.30) }

  -- Vim syntax groups (:h group-name) ---------------------------------------
  hl.Comment = { fg = c.comment, italic = it.comments }
  hl.Constant = { fg = c.constant }
  hl.String = { fg = c.string, italic = it.strings }
  hl.Character = { fg = c.character }
  hl.Number = { fg = c.number }
  hl.Boolean = { fg = c.number }
  hl.Float = { link = "Number" }
  hl.Identifier = { fg = c.identifier }
  hl.Function = { fg = c.func, italic = it.functions }
  hl.Statement = { fg = c.keyword }
  hl.Conditional = { fg = c.conditional, italic = it.keywords }
  hl.Repeat = { fg = c.keyword, italic = it.keywords }
  hl.Label = { fg = c.label }
  hl.Operator = { fg = c.operator }
  hl.Keyword = { fg = c.keyword, italic = it.keywords }
  hl.Exception = { fg = c.conditional }
  hl.PreProc = { fg = c.preproc }
  hl.Include = { fg = c.include }
  hl.Define = { fg = c.macro }
  hl.Macro = { fg = c.macro }
  hl.PreCondit = { fg = c.macro }
  hl.Type = { fg = c.type }
  hl.StorageClass = { fg = c.storage }
  hl.Structure = { fg = c.structure }
  hl.Typedef = { fg = c.type }
  hl.Special = { fg = c.special }
  hl.SpecialChar = { fg = c.escape }
  hl.Tag = { fg = c.tag }
  hl.Delimiter = { fg = c.punct }
  hl.SpecialComment = { fg = c.comment, bold = true }
  hl.Debug = { fg = c.special }
  hl.Underlined = { underline = true }
  hl.Ignore = { fg = c.nontext }
  hl.Error = { fg = c.error }
  hl.Todo = { fg = c.todo, bold = true }

  -- Treesitter captures (Neovim 0.10+ names).
  local ts = {
    ["@comment"] = { link = "Comment" },
    ["@comment.todo"] = { link = "Todo" },
    ["@comment.note"] = { fg = c.info, bold = true },
    ["@comment.warning"] = { fg = c.warn, bold = true },
    ["@comment.error"] = { fg = c.error, bold = true },

    ["@keyword"] = { link = "Keyword" },
    ["@keyword.function"] = { link = "Keyword" },
    ["@keyword.return"] = { link = "Keyword" },
    ["@keyword.operator"] = { link = "Keyword" },
    ["@keyword.conditional"] = { link = "Conditional" },
    ["@keyword.repeat"] = { link = "Repeat" },
    ["@keyword.import"] = { link = "Include" },
    ["@keyword.exception"] = { link = "Exception" },
    ["@keyword.modifier"] = { link = "StorageClass" },
    ["@type.qualifier"] = { link = "StorageClass" },
    ["@keyword.directive"] = { link = "PreProc" },
    ["@keyword.directive.define"] = { link = "Define" },

    ["@function"] = { link = "Function" },
    ["@function.call"] = { link = "Function" },
    ["@function.builtin"] = { link = "Function" },
    ["@function.macro"] = { link = "Macro" },
    ["@function.method"] = { link = "Function" },
    ["@function.method.call"] = { link = "Function" },
    ["@constructor"] = { fg = c.type },

    ["@type"] = { link = "Type" },
    ["@type.builtin"] = { link = "Type" },
    ["@type.definition"] = { link = "Typedef" },

    ["@constant"] = { link = "Constant" },
    ["@constant.builtin"] = { link = "Constant" },
    ["@constant.macro"] = { link = "Macro" },
    ["@number"] = { link = "Number" },
    ["@number.float"] = { link = "Float" },
    ["@boolean"] = { link = "Boolean" },

    ["@string"] = { link = "String" },
    ["@string.escape"] = { link = "SpecialChar" },
    ["@string.special"] = { link = "SpecialChar" },
    ["@string.regex"] = { fg = c.regex },
    ["@string.regexp"] = { fg = c.regex },
    ["@character"] = { link = "Character" },
    ["@character.special"] = { link = "SpecialChar" },
    ["@symbol"] = { fg = c.symbol },
    ["@string.special.symbol"] = { fg = c.symbol },

    ["@variable"] = { fg = c.variable, italic = it.variables },
    ["@variable.builtin"] = { fg = c.variable_builtin },
    ["@parameter"] = { fg = c.parameter },
    ["@variable.parameter"] = { fg = c.parameter },
    ["@variable.member"] = { fg = c.property },
    ["@property"] = { fg = c.property },
    ["@module"] = { fg = c.namespace },
    ["@label"] = { link = "Label" },
    ["@attribute"] = { fg = c.attribute },
    ["@operator"] = { link = "Operator" },

    ["@punctuation.delimiter"] = { link = "Delimiter" },
    ["@punctuation.bracket"] = { fg = c.punct },
    ["@punctuation.special"] = { fg = c.punct },

    ["@tag"] = { fg = c.tag },
    ["@tag.attribute"] = { fg = c.tag_attr },
    ["@tag.delimiter"] = { fg = c.tag_delim },

    ["@markup.heading"] = { fg = c.title, bold = true },
    ["@markup.italic"] = { italic = true },
    ["@markup.strong"] = { bold = true },
    ["@markup.underline"] = { underline = true },
    ["@markup.strikethrough"] = { strikethrough = true },
    ["@markup.raw"] = { fg = c.string },
    ["@markup.link"] = { fg = c.link },
    ["@markup.link.label"] = { fg = c.link },
    ["@markup.link.url"] = { fg = c.url, underline = true },
    ["@string.special.url"] = { fg = c.url, underline = true },
    ["@markup.list"] = { fg = c.list },
    ["@markup.quote"] = { fg = c.comment, italic = true },

    ["@diff.plus"] = { fg = c.add },
    ["@diff.minus"] = { fg = c.delete },
    ["@diff.delta"] = { fg = c.change },
  }
  for k, v in pairs(ts) do
    hl[k] = v
  end

  -- Diagnostics and LSP -----------------------------------------------------
  local diag = { Error = c.error, Warn = c.warn, Info = c.info, Hint = c.hint, Ok = c.ok }
  for kind, color in pairs(diag) do
    hl["Diagnostic" .. kind] = { fg = color }
    hl["DiagnosticUnderline" .. kind] = { undercurl = true, sp = color }
    hl["DiagnosticVirtualText" .. kind] = { fg = color, bg = blend(color, c.bg, 0.10) }
    hl["DiagnosticSign" .. kind] = { fg = color, bg = bg }
    hl["DiagnosticFloating" .. kind] = { fg = color, bg = c.bg_float }
  end
  hl.DiagnosticUnnecessary = { fg = c.comment }
  hl.DiagnosticDeprecated = { strikethrough = true, sp = c.comment }
  hl.LspReferenceText = { bg = c.bg_visual }
  hl.LspReferenceRead = { bg = c.bg_visual }
  hl.LspReferenceWrite = { bg = c.bg_visual, underline = true }
  hl.LspInlayHint = { fg = c.comment, italic = true }
  hl.LspCodeLens = { link = "Comment" }
  hl.LspSignatureActiveParameter = { bold = true, underline = true }

  -- Git ---------------------------------------------------------------------
  hl.GitSignsAdd = { fg = c.add, bg = bg }
  hl.GitSignsChange = { fg = c.change, bg = bg }
  hl.GitSignsDelete = { fg = c.delete, bg = bg }
  hl.GitGutterAdd = { link = "GitSignsAdd" }
  hl.GitGutterChange = { link = "GitSignsChange" }
  hl.GitGutterDelete = { link = "GitSignsDelete" }
  hl.GitGutterChangeDelete = { link = "GitSignsDelete" }
  hl.diffAdded = { fg = c.add }
  hl.diffRemoved = { fg = c.delete }
  hl.diffChanged = { fg = c.change }
  hl.diffFile = { fg = c.title, bold = true }
  hl.diffLine = { fg = c.comment }

  -- Theme-specific groups (legacy Vim syntax files etc.) ---------------------
  for k, v in pairs(theme.extra or {}) do
    hl[k] = v
  end

  return hl
end

return M
