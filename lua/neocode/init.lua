-- KEYMAP
-- supports vim/vscode
-- vim aims to be purist keybinds
-- vscode aims to be a hybrid to make a bridge between good vim keybinds and vscode's

-- THEME
-- supports tokyonight, gruvbox, rose-pine, defaults to habamax if theme doesnt have a config file

-- LSPS, TREESITTER, FORMATTERS
-- installed by default

local M = {
    config = {
        keymap = "vscode",
        theme = "rose-pine",
        default_theme = "habamax",
        transparent = true,
        format_on_save = true,
        lsps = {
            "lua_ls",
            "ts_ls",
            "pyright",
            "intelephense",
            "html",
            "cssls",
            "csharp_ls",
        },
        treesitter = {
            "lua",
            "vim",
            "vimdoc",
            "javascript",
            "typescript",
            "python",
            "php",
            "html",
            "css",
            "json",
            "c_sharp",
        },
        formatters = {
            lua = { "stylua" },
            javascript = { "prettier" },
            typescript = { "prettier" },
            html = { "prettier" },
            css = { "prettier" },
            json = { "prettier" },
            python = { "black" },
            php = { "pint" },
            cs = { "csharpier" },
        },
    },
}

package.loaded["neocode"] = M

require("neocode.settings")
require("neocode.bootstrap")
require("neocode.keybinds")
require("neocode.themes").apply()

return M