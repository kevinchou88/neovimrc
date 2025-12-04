require("vim-options")
require("config.lazy")

vim.opt.number = true
vim.wo.relativenumber = true
vim.opt.signcolumn = "number"
vim.opt.cursorline = true
vim.api.nvim_set_hl(0, 'CursorLineNr', { bold = true })

