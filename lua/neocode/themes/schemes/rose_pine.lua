return {
    "rose-pine/neovim",
    name = "rose-pine",
    lazy = true,
    opts = function()
        return {
            styles = {
                transparency = require("neocode.themes").transparent,
            },
        }
    end,
}