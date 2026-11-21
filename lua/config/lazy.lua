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
		-- config
		require("config.plugins.treesitter"),
		require("config.plugins.lspconfig"),

		require("plugins.conform"),
		require("plugins.blink-cmp"),

		-- orgmode
		require("plugins.orgmode"),

		-- text naavegation
		require("plugins.flash"),

		-- file navegation
		require("plugins.oil"),
		require("plugins.mini-files"),
		require("plugins.harpoon"),

		-- Pretty
		require("plugins.themify"),
		require("plugins.noice"),
		require("plugins.trouble"),

		-- GAMES!!!
		require("plugins.tetris"),

		-- Collection
		require("plugins.snacks"),
	},
	install = {
		-- Set the colorscheme for the `:Lazy` UI
		colorscheme = { get_colorscheme("default") },
	},
	performance = { rtp = { reset = false } }, -- turn off runtime path reset
})
