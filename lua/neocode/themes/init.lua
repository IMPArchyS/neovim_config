local M = {}

function M.apply()
    local cfg = require("neocode").config
    if pcall(vim.cmd.colorscheme, cfg.theme) then
        return
    end

    vim.notify(
        "colorscheme '" .. cfg.theme .. "' not found, falling back to '" .. cfg.default_theme .. "'",
        vim.log.levels.WARN
    )
    pcall(vim.cmd.colorscheme, cfg.default_theme)
end

return M