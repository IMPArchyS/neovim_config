vim.g.mapleader = " "

for _, provider in ipairs({ "perl", "ruby", "node", "python3" }) do
    vim.g["loaded_" .. provider .. "_provider"] = 0
end

local opt = vim.opt

opt.number = true
opt.relativenumber = true
opt.signcolumn = "yes"
opt.scrolloff = 8
opt.wrap = false
-- opt.termguicolors = true

opt.tabstop = 4
-- opt.softtabstop = 4
opt.shiftwidth = 4
opt.expandtab = true
-- opt.smartindent = true

opt.ignorecase = true
opt.smartcase = true
-- opt.hlsearch = false

opt.splitright = true
opt.splitbelow = true

opt.swapfile = false
opt.backup = false
opt.undofile = true
opt.updatetime = 250

opt.clipboard = "unnamedplus"
opt.fileformats = { "unix", "dos" }

opt.showmode = false
opt.cmdheight = 0
opt.laststatus = 3
opt.fillchars:append({ eob = " " })

if vim.fn.has("win32") == 1 then
    opt.shelltemp = false
    vim.o.shell = "powershell.exe"
    vim.o.shellcmdflag = "-NoLogo -NoProfile -ExecutionPolicy RemoteSigned -Command "
        .. "[Console]::InputEncoding=[Console]::OutputEncoding=[System.Text.UTF8Encoding]::new();"
        .. "$PSDefaultParameterValues['Out-File:Encoding']='utf8';"
    vim.o.shellpipe = "> %s 2>&1"
    vim.o.shellredir = "> %s 2>&1"
    vim.o.shellquote = ""
    vim.o.shellxquote = ""
end

vim.api.nvim_create_autocmd("TextYankPost", {
    group = vim.api.nvim_create_augroup("neocode_yank", { clear = true }),
    callback = function()
        vim.hl.on_yank()
    end,
})

-- vim.api.nvim_create_autocmd("FileType", {
--     group = vim.api.nvim_create_augroup("neocode_treesitter", { clear = true }),
--     callback = function(args)
--         pcall(vim.treesitter.start, args.buf)
--     end,
-- })