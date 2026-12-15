vim.api.nvim_create_autocmd("FileType", {
    pattern = {
        "rust",
        "python",
        "c",
        "cpp",
        "lua",
        "tex",
        "sh",
        "json",
        "toml",
    },
    callback = function()
        vim.treesitter.start()
    end,
})
