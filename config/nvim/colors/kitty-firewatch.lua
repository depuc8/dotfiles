-- Firewatch-style scheme matching the kitty palette (1984 Orwellian)
vim.cmd("highlight clear")
if vim.fn.exists("syntax_on") == 1 then vim.cmd("syntax reset") end
vim.o.termguicolors = true
vim.o.background = "dark"
vim.g.colors_name = "kitty-firewatch"

local c = {
  fg = "#ecc9a0", bg = "#2a2320", bg_dark = "#231c19", bg_light = "#3a2e29",
  grey = "#7d6a5c", red = "#e8604c", green = "#a8b56b", yellow = "#f2b86a",
  blue = "#6f9fae", peach = "#f2a98a", cyan = "#7fbfb0", orange = "#f0a35e",
}
local none = "NONE"
local function hl(g, o) vim.api.nvim_set_hl(0, g, o) end

local groups = {
  Normal = { fg = c.fg, bg = none }, NormalNC = { fg = c.fg, bg = none },
  NormalFloat = { fg = c.fg, bg = c.bg_dark }, FloatBorder = { fg = c.orange, bg = c.bg_dark },
  SignColumn = { bg = none }, LineNr = { fg = c.grey }, CursorLineNr = { fg = c.orange, bold = true },
  CursorLine = { bg = c.bg_light }, ColorColumn = { bg = c.bg_light },
  Cursor = { fg = "#000000", bg = c.cyan }, Visual = { fg = "#000000", bg = c.cyan },
  Search = { fg = "#000000", bg = c.yellow }, IncSearch = { fg = "#000000", bg = c.orange },
  MatchParen = { fg = c.orange, bold = true, underline = true },
  NonText = { fg = c.grey }, EndOfBuffer = { fg = c.bg_light }, Whitespace = { fg = c.bg_light },
  Folded = { fg = c.grey, bg = c.bg_dark }, VertSplit = { fg = c.orange }, WinSeparator = { fg = c.orange },
  StatusLine = { fg = c.fg, bg = none }, StatusLineNC = { fg = c.grey, bg = none },
  Stl_N = { fg = "#000000", bg = c.cyan, bold = true }, Stl_I = { fg = "#000000", bg = c.green, bold = true },
  Stl_V = { fg = "#000000", bg = c.orange, bold = true }, Stl_R = { fg = "#000000", bg = c.red, bold = true },
  Stl_C = { fg = "#000000", bg = c.yellow, bold = true }, Stl_Info = { fg = c.fg, bg = c.bg_light },
  Stl_Mod = { fg = c.orange, bg = c.bg_light, bold = true },
  Pmenu = { fg = c.fg, bg = c.bg_dark }, PmenuSel = { fg = "#000000", bg = c.cyan },
  PmenuSbar = { bg = c.bg_light }, PmenuThumb = { bg = c.orange },
  TabLine = { fg = c.grey, bg = c.bg_dark }, TabLineSel = { fg = "#000000", bg = c.cyan },
  TabLineFill = { bg = c.bg_dark },
  Directory = { fg = c.cyan }, Title = { fg = c.orange, bold = true },
  ErrorMsg = { fg = c.red }, WarningMsg = { fg = c.yellow }, MoreMsg = { fg = c.green }, Question = { fg = c.cyan },
  ModeMsg = { fg = c.cyan }, SpecialKey = { fg = c.grey },

  Comment = { fg = c.grey, italic = true }, Constant = { fg = c.peach }, String = { fg = c.green },
  Character = { fg = c.green }, Number = { fg = c.peach }, Boolean = { fg = c.peach }, Float = { fg = c.peach },
  Identifier = { fg = c.fg }, Function = { fg = c.cyan }, Statement = { fg = c.orange },
  Conditional = { fg = c.orange }, Repeat = { fg = c.orange }, Keyword = { fg = c.orange },
  Operator = { fg = c.yellow }, PreProc = { fg = c.red }, Type = { fg = c.yellow },
  Special = { fg = c.cyan }, Delimiter = { fg = c.grey }, Todo = { fg = "#000000", bg = c.yellow },
  Underlined = { underline = true, fg = c.cyan }, Error = { fg = c.red }, 

  DiffAdd = { bg = "#2d3a1c" }, DiffChange = { bg = "#3a3420" }, DiffDelete = { bg = "#4a2523" }, DiffText = { bg = "#5a4a25" },
  DiagnosticError = { fg = c.red }, DiagnosticWarn = { fg = c.yellow },
  DiagnosticInfo = { fg = c.cyan }, DiagnosticHint = { fg = c.blue },
  SpellBad = { sp = c.red, undercurl = true }, SpellCap = { sp = c.yellow, undercurl = true },
}
for g, o in pairs(groups) do hl(g, o) end
for g, o in pairs({
  BlinkCmpMenu = { bg = c.bg_dark }, BlinkCmpMenuBorder = { fg = c.orange, bg = c.bg_dark },
  BlinkCmpMenuSelection = { fg = "#000000", bg = c.cyan }, BlinkCmpDoc = { bg = c.bg_dark },
  BlinkCmpDocBorder = { fg = c.orange, bg = c.bg_dark },
}) do hl(g, o) end
