local map = vim.keymap.set

-- Clear search highlights
map("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Clear search highlight" })

-- Save file (Ctrl+S)
map("n", "<C-s>", "<cmd>w<CR>", { desc = "Save file" })
map("i", "<C-s>", "<C-o><cmd>w<CR>", { desc = "Save file" })
map("v", "<C-s>", "<Esc><cmd>w<CR>gv", { desc = "Save file" })

-- Undo & Redo (Ctrl+Z / Ctrl+Y)
map("n", "<C-z>", "<cmd>undo<CR>", { desc = "Undo" })
map("i", "<C-z>", "<C-o>u", { desc = "Undo" })
map("n", "<C-y>", "<cmd>redo<CR>", { desc = "Redo" })
map("i", "<C-y>", "<C-o><C-r>", { desc = "Redo" })

-- System clipboard (Normal-mode <C-v> stays Visual Block)
map("v", "<C-c>", '"+y', { desc = "Copy selection to clipboard" })
map("i", "<C-v>", "<C-r>+", { desc = "Paste from clipboard" })

-- Select all (Ctrl+A)
map("n", "<C-a>", "ggVG", { desc = "Select all" })

-- Move lines up/down (uses Ctrl+Shift+Arrows unbound in Windows Terminal)
map("n", "<C-S-Down>", "<cmd>m .+1<CR>==", { desc = "Move line down" })
map("n", "<C-S-Up>", "<cmd>m .-2<CR>==", { desc = "Move line up" })
map("v", "<C-S-Down>", ":m '>+1<CR>gv=gv", { desc = "Move selection down" })
map("v", "<C-S-Up>", ":m '<-2<CR>gv=gv", { desc = "Move selection up" })

-- Duplicate line or selection (Ctrl+Shift+D, unbound in Windows Terminal)
map("n", "<C-S-d>", "<cmd>t.<CR>", { desc = "Duplicate line down" })
map("v", "<C-S-d>", ":t'><CR>gv", { desc = "Duplicate selection down" })

-- Toggle line comment (Ctrl+/ sends <C-_> or <C-/> depending on terminal)
map("n", "<C-/>", "gcc", { remap = true, desc = "Toggle line comment" })
map("n", "<C-_>", "gcc", { remap = true, desc = "Toggle line comment" })
map("v", "<C-/>", "gc", { remap = true, desc = "Toggle selection comment" })
map("v", "<C-_>", "gc", { remap = true, desc = "Toggle selection comment" })

-- Format document (Shift+Alt+F)
map({ "n", "v" }, "<S-A-f>", function()
    require("conform").format({ async = true, lsp_format = "fallback" })
end, { desc = "Format document or selection" })