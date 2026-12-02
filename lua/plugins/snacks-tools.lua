return {
	"folke/snacks.nvim",
	opts = {
		-- Image viewer (replaces 3rd/image.nvim)
		image = { enabled = true },

		-- Git browse (replaces vim-rhubarb)
		gitbrowse = { enabled = true },

		-- LazyGit integration
		lazygit = {
			enabled = true,
			win = {
				keys = {
					["<leader>g"] = { "close", mode = { "i", "n", "t" } },
				},
			},
		},

		-- Floating terminal
		terminal = { enabled = true },

		-- Jump between LSP references
		words = { enabled = true },
	},

	keys = {
		{
			"<leader>lg",
			function()
				Snacks.lazygit.open()
			end,
			desc = "[L]azy[G]it",
		},
		{
			"<leader>g",
			function()
				Snacks.lazygit.open()
			end,
			desc = "[L]azy[G]it",
		},
		{
			"<leader>ft",
			function()
				Snacks.terminal.toggle()
			end,
			desc = "[F]loating [T]erminal",
		},
		{
			"<leader>gb",
			function()
				Snacks.gitbrowse.open()
			end,
			desc = "[G]it [B]rowse (GitHub)",
		},
		{
			"]]",
			function()
				Snacks.words.jump(1)
			end,
			desc = "Next LSP Reference",
		},
		{
			"[[",
			function()
				Snacks.words.jump(-1)
			end,
			desc = "Prev LSP Reference",
		},
	},
}
