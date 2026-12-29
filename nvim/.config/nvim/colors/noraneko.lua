vim.cmd.highlight("clear")
vim.o.background = "light"
vim.g.colors_name = "noraneko"

local c = {
	bg = "#ebe0cc",
	sel = "#ddd0ba",
	muted = "#bfb29e",

	strong = "#4d382e",
	fg = "#6b4f41",
	weak = "#948175",

	accent = "#5f8a64",
}

local groups = {
	Comment = { fg = c.weak, italic = true },
	Constant = { fg = c.accent },
	Delimiter = { fg = c.weak },
	Function = { fg = c.strong, bold = true },
	Identifier = { fg = c.fg },
	Operator = { fg = c.weak },
	PreProc = { fg = c.strong, bold = true },
	Special = { fg = c.accent },
	Statement = { fg = c.strong, bold = true },
	String = { fg = c.accent },
	Title = { fg = c.strong, bold = true },
	Todo = { fg = c.accent },
	Type = { fg = c.strong, bold = true },

	ColorColumn = { bg = c.sel },
	Conceal = { fg = c.weak },
	Cursor = { bg = c.fg, fg = c.bg },
	CursorColumn = { bg = c.sel },
	CursorLine = { bg = c.sel },
	CursorLineNr = { fg = c.accent },
	Directory = { fg = c.accent },
	Folded = { bg = c.sel, fg = c.weak },
	Ignore = { fg = c.weak },
	LineNr = { fg = c.weak },
	MatchParen = { bg = c.fg, fg = c.bg },
	NonText = { fg = c.muted },
	Normal = { bg = c.bg, fg = c.fg },
	SignColumn = { bg = c.bg },
	TermCursor = { bg = c.fg, fg = c.bg },

	CurSearch = { bg = c.muted },
	NormalFloat = { bg = c.bg, fg = c.fg },
	Pmenu = { bg = c.bg, fg = c.fg },
	PmenuMatch = { fg = c.accent },
	PmenuMatchSel = { bg = c.sel, fg = c.accent },
	PmenuSel = { bg = c.sel },
	PmenuThumb = { bg = c.weak },
	QuickFixLine = { bg = c.sel },
	Search = { bg = c.sel },
	StatusLine = { reverse = true },
	StatusLineNC = { bg = c.sel, fg = c.weak },
	TabLineSel = { bg = c.fg, fg = c.bg },
	Visual = { bg = c.sel },
	WinBar = { reverse = true },
	WinBarNC = { bg = c.sel, fg = c.weak },

	Error = { fg = c.strong, bold = true },
	ErrorMsg = { fg = c.strong, bold = true },
	ModeMsg = { fg = c.accent },
	MoreMsg = { fg = c.accent },
	OkMsg = { fg = c.accent },
	Question = { fg = c.accent },
	SpellBad = { undercurl = true },
	SpellCap = { undercurl = true },
	SpellLocal = { undercurl = true },
	SpellRare = { undercurl = true },
	WarningMsg = { fg = c.strong, bold = true },

	DiagnosticDeprecated = { fg = c.weak, strikethrough = true },
	DiagnosticError = { fg = c.strong, bold = true },
	DiagnosticHint = { fg = c.accent },
	DiagnosticInfo = { fg = c.weak },
	DiagnosticOk = { fg = c.accent },
	DiagnosticWarn = { fg = c.strong, bold = true },

	DiagnosticUnderlineError = { undercurl = true },
	DiagnosticUnderlineHint = { undercurl = true },
	DiagnosticUnderlineInfo = { undercurl = true },
	DiagnosticUnderlineOk = { undercurl = true },
	DiagnosticUnderlineWarn = { undercurl = true },

	Added = { fg = c.accent },
	Changed = { fg = c.strong, bold = true },
	DiffAdd = { bg = c.sel },
	DiffChange = { bg = c.sel },
	DiffDelete = { fg = c.weak },
	DiffText = { bg = c.muted },
	Removed = { fg = c.weak },

	["@variable"] = { fg = c.fg },
}

for group, spec in pairs(groups) do
	vim.api.nvim_set_hl(0, group, spec)
end
