local map = vim.keymap.set

-- File explorer (Neo-tree)
map("n", "<C-b>", "<cmd>Neotree toggle<CR>", { desc = "Toggle sidebar explorer" })
map("n", "<C-S-e>", "<cmd>Neotree focus<CR>", { desc = "Focus file explorer" })

-- Fuzzy finder & search (Telescope)
map("n", "<C-p>", function()
    require("telescope.builtin").find_files()
end, { desc = "Quick open file" })

map("n", "<C-S-f>", function()
    require("telescope.builtin").live_grep()
end, { desc = "Search across workspace" })

map("n", "<C-f>", function()
    require("telescope.builtin").current_buffer_fuzzy_find()
end, { desc = "Find in current file" })

map("n", "<C-S-o>", function()
    require("telescope.builtin").lsp_document_symbols()
end, { desc = "Go to symbol in file" })

map("n", "<F1>", function()
    require("telescope.builtin").builtin()
end, { desc = "Command palette (Telescope)" })

-- Git changes (Gitsigns)
map("n", "<A-F5>", function()
    if vim.wo.diff then
        vim.cmd.normal({ "]c", bang = true })
    else
        require("gitsigns").nav_hunk("next")
    end
end, { desc = "Next git change" })

map("n", "<S-A-F5>", function()
    if vim.wo.diff then
        vim.cmd.normal({ "[c", bang = true })
    else
        require("gitsigns").nav_hunk("prev")
    end
end, { desc = "Previous git change" })

map("n", "<leader>hs", function()
    require("gitsigns").stage_hunk()
end, { desc = "Stage change" })

map("n", "<leader>hr", function()
    require("gitsigns").reset_hunk()
end, { desc = "Revert change" })

map("n", "<leader>hp", function()
    require("gitsigns").preview_hunk()
end, { desc = "Preview change" })

map("n", "<leader>hb", function()
    require("gitsigns").blame_line({ full = true })
end, { desc = "Blame line" })