return {
    {
        "akinsho/bufferline.nvim",
        version = "*",
        event = "VeryLazy",
        dependencies = { "nvim-tree/nvim-web-devicons" },
        opts = {
            options = {
                mode = "buffers",
                diagnostics = "nvim_lsp",
                offsets = {
                    {
                        filetype = "neo-tree",
                        text = "File Explorer",
                        highlight = "Directory",
                        text_align = "left",
                    },
                },
                show_close_icon = false,
                show_buffer_close_icons = true,
            },
        },
    },
    {
        "folke/noice.nvim",
        event = "VeryLazy",
        dependencies = { "MunifTanjim/nui.nvim" },
        opts = {
            cmdline = { enabled = true, view = "cmdline_popup" },
            messages = { enabled = true },
            popupmenu = { enabled = true },
            presets = {
                bottom_search = true,
                command_palette = true,
                long_message_to_split = true,
            },
        },
    },
    {
        "nvim-lualine/lualine.nvim",
        event = "VeryLazy",
        dependencies = {
            "nvim-tree/nvim-web-devicons",
            "folke/noice.nvim",
        },
        config = function()
            local function macro_recording()
                local register = vim.fn.reg_recording()
                return register == "" and "" or ("\u{f044b} @" .. register)
            end

            local function refresh()
                require("lualine").refresh({ place = { "statusline" } })
            end

            local group = vim.api.nvim_create_augroup("neocode_lualine_macro", { clear = true })
            vim.api.nvim_create_autocmd("RecordingEnter", { group = group, callback = refresh })
            vim.api.nvim_create_autocmd("RecordingLeave", {
                group = group,
                callback = function()
                    vim.defer_fn(refresh, 50)
                end,
            })

            require("lualine").setup({
                options = {
                    theme = "auto",
                    icons_enabled = true,
                    component_separators = { left = "", right = "" },
                    section_separators = { left = "", right = "" },
                    globalstatus = true,
                },
                sections = {
                    lualine_a = { "mode" },
                    lualine_b = { "branch", "diff" },
                    lualine_c = { { "filename", path = 1 } },
                    lualine_x = {
                        {
                            function()
                                return require("noice").api.status.command.get()
                            end,
                            cond = function()
                                return package.loaded["noice"]
                                    and require("noice").api.status.command.has()
                            end,
                            color = { fg = "#ff9e64" },
                        },
                        { macro_recording, color = { fg = "#ff5555", gui = "bold" } },
                        { "searchcount", maxcount = 999, timeout = 500 },
                        "diagnostics",
                        "filetype",
                    },
                    lualine_y = { "progress" },
                    lualine_z = { "location" },
                },
            })
        end,
    },
}