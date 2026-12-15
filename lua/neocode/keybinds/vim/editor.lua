local map = vim.keymap.set

-- File explorer (Neo-tree)
map("n", "<leader>e", "<cmd>Neotree toggle<CR>", { desc = "Toggle file explorer" })

-- Fuzzy finder (Telescope)
map("n", "<leader>pf", function()
    require("telescope.builtin").find_files()
end, { desc = "Find files" })

map("n", "<C-p>", function()
    require("telescope.builtin").git_files()
end, { desc = "Git files" })

map("n", "<leader>ps", function()
    require("telescope.builtin").live_grep()
end, { desc = "Live grep" })

map({ "n", "v" }, "<leader>pw", function()
    require("telescope.builtin").grep_string()
end, { desc = "Grep word or selection" })

map("n", "<leader>vh", function()
    require("telescope.builtin").help_tags()
end, { desc = "Help tags" })

-- Git hunks (Gitsigns)
map("n", "]c", function()
    if vim.wo.diff then
        vim.cmd.normal({ "]c", bang = true })
    else
        require("gitsigns").nav_hunk("next")
    end
end, { desc = "Next git hunk" })

map("n", "[c", function()
    if vim.wo.diff then
        vim.cmd.normal({ "[c", bang = true })
    else
        require("gitsigns").nav_hunk("prev")
    end
end, { desc = "Previous git hunk" })

map("n", "<leader>hs", function()
    require("gitsigns").stage_hunk()
end, { desc = "Stage hunk" })

map("n", "<leader>hr", function()
    require("gitsigns").reset_hunk()
end, { desc = "Reset hunk" })

map("n", "<leader>hp", function()
    require("gitsigns").preview_hunk()
end, { desc = "Preview hunk" })

map("n", "<leader>hb", function()
    require("gitsigns").blame_line({ full = true })
end, { desc = "Blame line" })