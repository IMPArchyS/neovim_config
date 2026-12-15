return {
    {
        "mason-org/mason.nvim",
        cmd = "Mason",
        opts = {
            registries = {
                "github:mason-org/mason-registry",
                "github:Crashdummyy/mason-registry",
            },
        },
    },
    {
        "WhoIsSethDaniel/mason-tool-installer.nvim",
        event = "VeryLazy",
        dependencies = { "mason-org/mason.nvim" },
        config = function()
            local cfg = require("neocode").config
            local seen = {}
            local tools = {}

            for _, list in pairs(cfg.formatters or {}) do
                for _, name in ipairs(list) do
                    if not seen[name] then
                        seen[name] = true
                        table.insert(tools, name)
                    end
                end
            end

            require("mason-tool-installer").setup({
                ensure_installed = tools,
            })
        end,
    },
    {
        "neovim/nvim-lspconfig",
        event = { "BufReadPre", "BufNewFile" },
        dependencies = {
            "mason-org/mason.nvim",
            "mason-org/mason-lspconfig.nvim",
            "hrsh7th/cmp-nvim-lsp",
            { "j-hui/fidget.nvim", opts = {} },
        },
        config = function()
            local cfg = require("neocode").config

            vim.diagnostic.config({
                virtual_text = true,
                severity_sort = true,
                float = { border = "rounded", source = true },
            })

            vim.lsp.config("*", {
                capabilities = require("cmp_nvim_lsp").default_capabilities(),
            })

            vim.lsp.config("lua_ls", {
                settings = {
                    Lua = {
                        diagnostics = { globals = { "vim" } },
                        workspace = { checkThirdParty = false },
                    },
                },
            })

            require("mason-lspconfig").setup({
                ensure_installed = cfg.lsps,
                automatic_enable = true,
            })
        end,
    },
    {
        "seblyng/roslyn.nvim",
        ft = "cs",
        opts = {},
    },
    {
        "stevearc/conform.nvim",
        event = "BufWritePre",
        cmd = "ConformInfo",
        opts = function()
            local cfg = require("neocode").config
            return {
                formatters_by_ft = cfg.formatters,
                format_on_save = function()
                    if not cfg.format_on_save then
                        return nil
                    end
                    return {
                        timeout_ms = 1000,
                        lsp_format = "fallback",
                    }
                end,
            }
        end,
    },
    {
        "folke/trouble.nvim",
        cmd = "Trouble",
        dependencies = { "nvim-tree/nvim-web-devicons" },
        opts = {},
    },
}