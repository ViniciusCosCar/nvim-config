return {
	{
		"stevearc/conform.nvim",
		opts = {},
		config = function()
			require("conform").setup({
				formatters_by_ft = {
					-- Conform will run multiple formatters sequentially
					-- You can customize some of the format options for the filetype (:help conform.format)
					-- Conform will run the first available formatter
					c = { "clang-format" },
					cpp = { "clang-format" },
					lua = { "stylua" },
					python = { "isort" },
					javascript = { "prettierd", stop_after_first = true },
				},
				format_on_save = {
					-- These options will be passed to conform.format()
					timeout_ms = 500,
					lsp_format = "fallback",
				},
			})
		end,
	},
}
