-- Colorscheme generated from the kitty theme (~/.config/kitty/themes/noctalia.conf),
-- so nvim always matches the terminal. Background stays transparent.
local M = {}

local function read_theme()
	local c = {}
	local f = io.open(vim.fn.expand("~/.config/kitty/themes/noctalia.conf"), "r")
	if not f then
		return c
	end
	for line in f:lines() do
		local k, v = line:match("^%s*(%S+)%s+(#%x%x%x%x%x%x)")
		if k then
			c[k] = v
		end
	end
	f:close()
	return c
end

function M.load()
	local t = read_theme()
	local fg = t.foreground or "#e4e1e9"
	local bg = t.background or "#131318"
	local muted = t.color8 or "#91909a"
	local surface = t.color0 or "#46464f"
	local accent = t.color2 or "#bdc2ff"
	local red = t.color1 or "#ffb4ab"
	local pink = t.color4 or "#e7b9d5"
	local soft = t.color3 or "#c5c4dd"
	-- extra pastel hues (not in the kitty theme), tuned to the same lightness
	local green = "#a8d5a2"
	local teal = "#9fd8d4"
	local peach = "#ffb98c"
	local yellow = "#e8d58f"
	local on_accent = t.active_tab_foreground or "#262b61"

	vim.cmd("highlight clear")
	if vim.fn.exists("syntax_on") == 1 then
		vim.cmd("syntax reset")
	end
	vim.o.termguicolors = true
	vim.o.background = "dark"
	vim.g.colors_name = "noctalia"

	local function hl(group, spec)
		vim.api.nvim_set_hl(0, group, spec)
	end

	-- editor
	hl("Normal", { fg = fg })
	hl("NormalNC", { fg = fg })
	hl("NormalFloat", { fg = fg })
	hl("FloatBorder", { fg = accent })
	hl("FloatTitle", { fg = accent, bold = true })
	hl("CursorLine", { bg = surface, blend = 40 })
	hl("CursorLineNr", { fg = accent, bold = true })
	hl("LineNr", { fg = muted })
	hl("SignColumn", {})
	hl("ColorColumn", { bg = surface })
	hl("Visual", { bg = t.selection_background or surface })
	hl("Search", { fg = on_accent, bg = accent })
	hl("IncSearch", { fg = on_accent, bg = pink })
	hl("CurSearch", { fg = on_accent, bg = pink })
	hl("MatchParen", { fg = pink, bold = true, underline = true })
	hl("NonText", { fg = surface })
	hl("Whitespace", { fg = surface })
	hl("EndOfBuffer", { fg = bg })
	hl("VertSplit", { fg = surface })
	hl("WinSeparator", { fg = surface })
	hl("Folded", { fg = muted, bg = surface })
	hl("Directory", { fg = accent })
	hl("Title", { fg = accent, bold = true })
	hl("ErrorMsg", { fg = red })
	hl("WarningMsg", { fg = yellow })
	hl("MoreMsg", { fg = accent })
	hl("Question", { fg = accent })
	hl("StatusLine", { fg = fg, bg = surface })
	hl("StatusLineNC", { fg = muted })
	hl("TabLine", { fg = muted, bg = surface })
	hl("TabLineSel", { fg = on_accent, bg = accent })
	hl("TabLineFill", {})
	hl("Pmenu", { fg = fg, bg = surface })
	hl("PmenuSel", { fg = on_accent, bg = accent })
	hl("PmenuSbar", { bg = surface })
	hl("PmenuThumb", { bg = muted })

	-- syntax
	hl("Comment", { fg = muted, italic = true })
	hl("Constant", { fg = peach })
	hl("String", { fg = green })
	hl("Character", { fg = green })
	hl("Number", { fg = peach })
	hl("Boolean", { fg = peach, bold = true })
	hl("Identifier", { fg = fg })
	hl("Function", { fg = accent })
	hl("Statement", { fg = pink, bold = true })
	hl("Keyword", { fg = pink, italic = true })
	hl("Operator", { fg = muted })
	hl("PreProc", { fg = pink })
	hl("Type", { fg = yellow, bold = true })
	hl("Special", { fg = teal })
	hl("Delimiter", { fg = muted })
	hl("Todo", { fg = on_accent, bg = accent, bold = true })
	hl("Error", { fg = red })

	-- diagnostics
	hl("DiagnosticError", { fg = red })
	hl("DiagnosticWarn", { fg = yellow })
	hl("DiagnosticInfo", { fg = accent })
	hl("DiagnosticHint", { fg = teal })
	hl("DiagnosticUnderlineError", { undercurl = true, sp = red })
	hl("DiagnosticUnderlineWarn", { undercurl = true, sp = yellow })
	hl("DiagnosticUnderlineInfo", { undercurl = true, sp = accent })
	hl("DiagnosticUnderlineHint", { undercurl = true, sp = teal })

	-- diff / git
	hl("DiffAdd", { fg = green })
	hl("DiffChange", { fg = yellow })
	hl("DiffDelete", { fg = red })
	hl("DiffText", { fg = pink, bold = true })
	hl("Added", { fg = green })
	hl("Changed", { fg = yellow })
	hl("Removed", { fg = red })

	-- terminal colors
	for i = 0, 15 do
		vim.g["terminal_color_" .. i] = t["color" .. i]
	end
end

return M
