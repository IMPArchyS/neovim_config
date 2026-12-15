return {
    "folke/tokyonight.nvim",
    name = "tokyonight",
    lazy = true,
    opts = function()
        local transparent = require("neocode.themes").transparent
        return {
            style = "storm",
            transparent = transparent,
            styles = {
                sidebars = transparent and "transparent" or "dark",
                floats = transparent and "transparent" or "dark",
            },
        }
    end,
}