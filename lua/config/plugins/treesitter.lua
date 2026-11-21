return {
	{
		"nvim-treesitter/nvim-treesitter",
		lazy = false,
		build = ":TSUpdate",

		config = function()
			local parsers = {
				"lua",
				"c",
				"cpp",
				"python",
				"css",
				"html",
				"javascript",
				"latex",
				"markdown",
				"mermaid",
				"org",
				"scss",
				"svelte",
				"tsx",
				"typst",
				"vue",
			}
			require("nvim-treesitter").setup({
				-- Directory to install parsers and queries to (prepended to `runtimepath` to have priority)
				install_dir = vim.fn.stdpath("data") .. "/site",
			})
			require("nvim-treesitter").install(parsers)

			-- Highlighting
			vim.api.nvim_create_autocmd("FileType", {
				callback = function(args)
					pcall(vim.treesitter.start, args.buf)
				end,
			})

			-- Folds
			vim.wo.foldmethod = "expr"
			vim.wo.foldexpr = "v:lua.vim.treesitter.foldexpr()"
			vim.wo.foldlevel = 99
			-- vim.wo.foldenable = false

			-- Indentation
			vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
		end,
	},
}
