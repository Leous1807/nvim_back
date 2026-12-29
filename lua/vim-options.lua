local opt = vim.opt
local g = vim.g
local map = vim.keymap.set

g.mapleader = " "

-- Options
opt.number = true
opt.relativenumber = true
opt.mouse = "a"
opt.clipboard = "unnamedplus"
opt.guifont = "JetBrains Mono Nerd Font:h11"

opt.tabstop = 4
opt.softtabstop = 4
opt.shiftwidth = 4
opt.expandtab = true
opt.autoindent = true
opt.smartindent = true

opt.ignorecase = true
opt.smartcase = true
opt.hlsearch = true
opt.incsearch = true

opt.termguicolors = true
opt.splitbelow = true
opt.splitright = true
opt.updatetime = 300
opt.swapfile = false

-- General Mappings
map("n", "<leader>w", ":w<CR>", { desc = "Save file" })
map("n", "<leader>q", ":q<CR>", { desc = "Quit window" })
map("n", "<leader>Q", ":q!<CR>", { desc = "Force quit window" })
map("n", "<leader>qa", ":qa<CR>", { desc = "Quit all" })
map("n", "<leader>Qa", ":qa!<CR>", { desc = "Force quit all" })
map("n", "<leader>h", ":nohlsearch<CR>", { desc = "Clear search highlight" })

-- Terminal Shortcuts & Navigation
map("n", "<leader>tt", ":belowright terminal | resize 10<CR>", { desc = "Open terminal split" })
map("n", "<leader>tT", ":tabnew | terminal<CR>", { desc = "Open terminal tab" })
map("t", "<Esc>", [[<C-\><C-n>]], { desc = "Exit terminal insert mode" })
map("t", "<C-h>", [[<C-\><C-n><C-w>h]])
map("t", "<C-j>", [[<C-\><C-n><C-w>j]])
map("t", "<C-k>", [[<C-\><C-n><C-w>k]])
map("t", "<C-l>", [[<C-\><C-n><C-w>l]])

-- Single-Key Build & Run Shortcuts (<Leader>r)
local runner_group = vim.api.nvim_create_augroup("CodeRunner", { clear = true })

vim.api.nvim_create_autocmd("FileType", {
  group = runner_group,
  pattern = "c",
  callback = function()
    map("n", "<leader>r", ":w<CR>:belowright terminal gcc -O2 % -o %< && ./%<<CR>", { buffer = true })
  end,
})

vim.api.nvim_create_autocmd("FileType", {
  group = runner_group,
  pattern = "cpp",
  callback = function()
    -- Pass -DLOCAL so debug output only compiles on your machine
    map("n", "<leader>r", ":w<CR>:belowright terminal g++ -std=c++20 -O2 -DLOCAL % -o %< && ./%<<CR>", { buffer = true })
  end,
})

vim.api.nvim_create_autocmd("FileType", {
  group = runner_group,
  pattern = "python",
  callback = function()
    map("n", "<leader>r", ":w<CR>:belowright terminal python3 %<CR>", { buffer = true })
  end,
})

vim.api.nvim_create_autocmd("FileType", {
  group = runner_group,
  pattern = "rust",
  callback = function()
    map("n", "<leader>r", ":w<CR>:belowright terminal cargo run<CR>", { buffer = true })
  end,
})
