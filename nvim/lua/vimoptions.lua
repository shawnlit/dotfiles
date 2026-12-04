vim.cmd("set expandtab")
vim.cmd("set tabstop=2")
vim.cmd("set softtabstop=2")
vim.cmd("set shiftwidth=2")
vim.keymap.set("n", "<leader>h", "<C-w>h", { desc = "Move to left window" })
vim.keymap.set("n", "<leader>j", "<C-w>j", { desc = "Move to below window" })
vim.keymap.set("n", "<leader>k", "<C-w>k", { desc = "Move to above window" })
vim.keymap.set("n", "<leader>l", "<C-w>l", { desc = "Move to right window" })   
vim.opt.clipboard = "unnamedplus"
vim.opt.number = true


