-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
	local lazyrepo = "https://github.com/folke/lazy.nvim.git"
	local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
	if vim.v.shell_error ~= 0 then
		vim.api.nvim_echo({
			{ "Failed to clone lazy.nvim:\n", "ErrorMsg" },
			{ out, "WarningMsg" },
			{ "\nPress any key to exit..." },
		}, true, {})
		vim.fn.getchar()
		os.exit(1)
	end
end
vim.opt.rtp:prepend(lazypath)

-- Setup lazy.nvim
require("lazy").setup({
	spec = {
		--- essential ---
		require("config.plugins.treesitter"),
		require("config.plugins.lspconfig"),

		--- editing utilities ---
		-- code formatting
		require("plugins.conform"),
		-- suggestions
		require("plugins.blink-cmp"),

		--- preview ---
		-- markdown
		require("plugins.markdown"),
		require("plugins.render-markdown"),
		require("plugins.mdkite"),
		-- html and more (can also preview .md, but mdkite is better)
		require("plugins.live-preview"),

		--- in-file navegation ---
		require("plugins.flash"),

		--- inter-file navegation ---
		require("plugins.oil"),
		require("plugins.harpoon"),
		require("plugins.yazi"), -- birds eye view
		require("plugins.tabby"), -- tabs as they should be
		-- + snacks picker

		--- pretty and notifications ---
		require("plugins.noice"),
		require("plugins.lualine"),
		require("plugins.trouble"),

		--- GAMES!!! ---
		require("plugins.tetris"),
		require("plugins.killersheep"),
		require("plugins.gbc"),

		--- picker, gh, images, and much more ---
		require("plugins.snacks"),

		require("plugins.overseer"),
	},
	install = {
		-- Set the colorscheme for the `:Lazy` UI
		colorscheme = { get_colorscheme("default") },
	},
})
