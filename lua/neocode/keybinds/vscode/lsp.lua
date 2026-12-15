local map = vim.keymap.set

-- Note: K (hover) and Insert-mode <C-s> (signature help) use Neovim 0.11+ built-in defaults
vim.api.nvim_create_autocmd("LspAttach", {
    group = vim.api.nvim_create_augroup("neocode_lsp_keybinds", { clear = true }),
    callback = function(event)
        local function lsp_map(mode, lhs, rhs, desc)
            map(mode, lhs, rhs, { buf = event.buf, desc = desc })
        end

        lsp_map("n", "<F12>", vim.lsp.buf.definition, "Go to definition")
        lsp_map("n", "gd", vim.lsp.buf.definition, "Go to definition")
        lsp_map("n", "<S-F12>", vim.lsp.buf.references, "Go to references")
        lsp_map("n", "<C-F12>", vim.lsp.buf.implementation, "Go to implementation")
        lsp_map("n", "<F2>", vim.lsp.buf.rename, "Rename symbol")
        lsp_map({ "n", "v" }, "<C-.>", vim.lsp.buf.code_action, "Quick fix / code action")
        lsp_map("n", "<C-t>", vim.lsp.buf.workspace_symbol, "Go to symbol in workspace")
        lsp_map("n", "<leader>vd", vim.diagnostic.open_float, "Show problem details")
    end,
})