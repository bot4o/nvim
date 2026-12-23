if vim.tbl_islist == nil then
	vim.tbl_islist = vim.islist
end

require("bobbi.lazy_init")
require("bobbi.remap")
require("bobbi.set")

vim.opt.encoding = "utf-8"

-- LSP logging: avoid excessive debug output
vim.lsp.log.set_level("warn")
