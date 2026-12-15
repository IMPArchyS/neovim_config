local map = vim.keymap.set

local function close_buffer()
    local current = vim.api.nvim_get_current_buf()
    local alternate = vim.fn.bufnr("#")

    if alternate ~= -1 and alternate ~= current and vim.fn.buflisted(alternate) == 1 then
        vim.cmd("buffer " .. alternate)
    else
        vim.cmd("bnext")
        if vim.api.nvim_get_current_buf() == current then
            vim.cmd("enew")
        end
    end

    if vim.api.nvim_buf_is_valid(current) then
        vim.cmd("bdelete " .. current)
    end
end

-- Editor tabs (Ctrl+Tab / Ctrl+Shift+Tab / Ctrl+F4)
map("n", "<C-Tab>", "<cmd>bnext<CR>", { desc = "Next editor tab" })
map("n", "<C-S-Tab>", "<cmd>bprevious<CR>", { desc = "Previous editor tab" })
map("n", "<C-F4>", close_buffer, { desc = "Close editor tab" })
map("n", "<leader>bd", close_buffer, { desc = "Close editor tab" })

-- Problems panel & diagnostic stepping (Ctrl+Shift+M / F8)
map("n", "<C-S-m>", "<cmd>Trouble diagnostics toggle<CR>", { desc = "Toggle problems panel" })
map("n", "<F8>", function()
    vim.diagnostic.jump({ count = 1 })
end, { desc = "Next problem" })
map("n", "<S-F8>", function()
    vim.diagnostic.jump({ count = -1 })
end, { desc = "Previous problem" })