local modes = {
    n = "NORMAL",
    i = "INSERT",
    v = "VISUAL",
    V = "V-LINE",
    R = "REPLACE",
    c = "COMMAND",
    t = "TERMINAL",
}

_G.ConstructMode = function()
    local mode = vim.api.nvim_get_mode().mode
    return modes[mode] or mode:upper()
end

vim.opt.statusline = table.concat({
    "%#ConstructMode#",
    " %{v:lua.ConstructMode()} ",
    "%#StatusLine#",
    "  %f %m",
    "%=",
    " %y ",
    " / %{&fileencoding} ",
    " / %l:%c ",
    " / %p%% ",
})
