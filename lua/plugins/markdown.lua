return {
	"WKDSteve/markdown.nvim",
	dependencies = {
		"WKDSteve/lib.nvim",
		"WKDSteve/hover.nvim",
	},
	ft = { "markdown", "mdx", "md" },
	config = function()
		require("markdown").setup()
	end,
}
