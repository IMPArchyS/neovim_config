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

-- Buffer tabs
map("n", "[b", "<cmd>bprevious<CR>", { desc = "Previous buffer" })
map("n", "]b", "<cmd>bnext<CR>", { desc = "Next buffer" })
map("n", "<leader>bd", close_buffer, { desc = "Close buffer" })

-- Diagnostics list (Trouble)
map("n", "<leader>tt", "<cmd>Trouble diagnostics toggle<CR>", { desc = "Toggle diagnostics" })