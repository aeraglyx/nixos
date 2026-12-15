vim.pack.add({
    "https://github.com/nvim-tree/nvim-web-devicons",
    "https://github.com/nvim-lualine/lualine.nvim",
})

local lualine = require("lualine")
local colors = require("onyx.colors")

local theme = {
    normal = {
        a = { fg = colors.dim },
        b = { fg = colors.dim },
        c = { fg = colors.dim },
    },
}

local function location()
    return string.format("%d:%d", vim.fn.line("."), vim.fn.col("."))
end

local function progress()
    local cur = vim.fn.line(".")
    local tot = vim.fn.line("$")
    if tot == 1 then return "100%%" end
    local x = (cur - 1) / (tot - 1) * 100
    return string.format("%d%%%%", x)
end

local function modified_color()
    return vim.bo.modified and { fg = colors.blue } or nil
end

lualine.setup({
    options = {
        theme = theme,
        component_separators = " / ",
        padding = 0,
    },
    sections = {
        lualine_a = { },
        lualine_b = { },
        lualine_c = {
            { "mode" },
            { "branch", icon = "" },
            {
                "filename",
                path = 4,
                color = modified_color,
                symbols = {
                    modified = "",
                    readonly = "",
                    unnamed  = "-",
                    newfile  = "-",
                }
            },
            {
                "diagnostics",
                diagnostics_color = {
                    hint = { fg = colors.dim },
                    info = { fg = colors.dim },
                }
            },
        },
        lualine_x = {
            { "selectioncount" },
            { "encoding" },
            { "fileformat" },
            { "filetype", icons_enabled = false },
            { location },
            { progress },
        },
        lualine_y = { },
        lualine_z = { },
    },
})
