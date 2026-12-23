return {
	"nvim-treesitter/nvim-treesitter",
	branch = "main",
	lazy = false,
	build = ":TSUpdate",

	config = function()
		require("nvim-treesitter").setup({
			install_dir = vim.fn.stdpath("data") .. "/site",
		})

		require("nvim-treesitter").install({
			"vimdoc",
			"javascript",
			"typescript",
			"c",
			"lua",
			"rust",
			"jsdoc",
			"bash",
			"markdown",
			"markdown_inline",
		})

		-- Custom Templ parser
		vim.api.nvim_create_autocmd("User", {
			pattern = "TSUpdate",
			callback = function()
				require("nvim-treesitter.parsers").templ = {
					install_info = {
						url = "https://github.com/vrischmann/tree-sitter-templ.git",
						files = {
							"src/parser.c",
							"src/scanner.c",
						},
						branch = "master",
					},
				}
			end,
		})

		vim.treesitter.language.register("templ", "templ")

		local treesitter_filetypes = {
			"c",
			"cpp",
			"lua",
			"javascript",
			"typescript",
			"rust",
			"bash",
			"vim",
			"vimdoc",
			"markdown",
			"markdown_inline",
		}

		vim.api.nvim_create_autocmd("FileType", {
			pattern = treesitter_filetypes,
			callback = function(args)
				local ft = vim.bo[args.buf].filetype
				local lang = vim.treesitter.language.get_lang(ft)

				if not lang then
					return
				end

				local filename = vim.api.nvim_buf_get_name(args.buf)
				local stats = vim.uv.fs_stat(filename)

				if stats and stats.size > 100 * 1024 then
					return
				end

				local ok = pcall(vim.treesitter.language.add, lang)
				if not ok then
					return
				end

				vim.treesitter.start(args.buf, lang)
			end,
		})
	end,
}
