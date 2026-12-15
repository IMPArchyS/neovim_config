return {
    "ellisonleao/gruvbox.nvim",
    name = "gruvbox",
    lazy = true,
    opts = function()
        return {
            contrast = "",
            transparent_mode = require("neocode.themes").transparent,
            italic = { comments = false },
        }
    end,
}