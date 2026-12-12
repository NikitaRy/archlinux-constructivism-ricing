vim.cmd("highlight clear")
vim.o.background = "dark"

if vim.fn.exists("syntax_on") == 1 then
    vim.cmd("syntax reset")
end

vim.g.colors_name = "construkt"

local c = {
    bg      = "#171717",
    surface = "#242424",
    fg      = "#d9d2bc",
    white   = "#eee7d6",
    red     = "#b52b25",
    bright  = "#e34a40",
    gray    = "#757267",
    green   = "#89966c",
    yellow  = "#c6a15b",
    blue    = "#9bafbf",
    cyan    = "#72958e",
    purple  = "#a47b89",
}

local function hl(group, opts)
    vim.api.nvim_set_hl(0, group, opts)
end

-- Interface
hl("Normal", { fg = c.fg, bg = c.bg })
hl("NormalFloat", { fg = c.fg, bg = c.surface })
hl("FloatBorder", { fg = c.red, bg = c.surface })
hl("CursorLine", { bg = c.surface })
hl("LineNr", { fg = c.gray })
hl("CursorLineNr", { fg = c.bright, bold = true })
hl("SignColumn", { bg = c.bg })
hl("ColorColumn", { bg = c.surface })
hl("VertSplit", { fg = c.gray })
hl("WinSeparator", { fg = c.gray })
hl("Visual", { bg = "#59302c" })
hl("Search", { fg = c.bg, bg = c.yellow })
hl("IncSearch", { fg = c.white, bg = c.red })
hl("MatchParen", { fg = c.bright, bold = true })
hl("Pmenu", { fg = c.fg, bg = c.surface })
hl("PmenuSel", { fg = c.white, bg = c.red })

-- Syntax
hl("Comment", { fg = c.gray, italic = true })
hl("String", { fg = c.green })
hl("Number", { fg = c.purple })
hl("Boolean", { fg = c.purple })
hl("Constant", { fg = c.purple })
hl("Keyword", { fg = c.bright, bold = true })
hl("Statement", { fg = c.bright })
hl("Function", { fg = c.yellow })
hl("Identifier", { fg = c.fg })
hl("Type", { fg = c.blue })
hl("PreProc", { fg = c.cyan })
hl("Operator", { fg = c.fg })
hl("Special", { fg = c.cyan })

-- Diagnostics
hl("DiagnosticError", { fg = c.bright })
hl("DiagnosticWarn", { fg = c.yellow })
hl("DiagnosticInfo", { fg = c.blue })
hl("DiagnosticHint", { fg = c.cyan })

-- Statusline
hl("StatusLine", { fg = c.bg, bg = c.fg })
hl("StatusLineNC", { fg = c.gray, bg = c.surface })

hl("KonstruktMode", {
    fg = c.white,
    bg = c.red,
    bold = true
})

-- Treesitter
hl("@keyword", { link = "Keyword" })
hl("@function", { link = "Function" })
hl("@string", { link = "String" })
hl("@type", { link = "Type" })
hl("@comment", { link = "Comment" })
hl("@number", { link = "Number" })
hl("@variable", { fg = c.fg })
hl("@property", { fg = c.cyan })
