return {
	"kyza0d/gbc.nvim",
	build = "make",
	config = function()
		require("gbc").setup({
			renderer = "kitty", -- "auto" -> renderer backend ("auto", "kitty", "cell")
			audio = true, -- enable audio playback
			target_fps = 60, -- target frames per second
			kitty_present_delay_ms = 750, -- delay for kitty graphics
			tmux_passthrough = false, -- auto-detected (true if $TMUX is set)
			controls = {
				enabled = true, -- capture keyboard input in the game screen
				key_hold_ms = 75, -- key hold duration before auto-release
				mapping = { -- key -> button
					h = "LEFT",
					l = "RIGHT",
					k = "UP",
					j = "DOWN",
					z = "B",
					x = "A",
					["<Space>"] = "SELECT",
					["<CR>"] = "START",
				},
			},
		})
	end,
}
