return {
	"folke/snacks.nvim",
	opts = {
		-- Dashboard (replaces alpha-nvim)
		dashboard = {
			enabled = true,
			sections = {
				{
					section = "header",
					padding = 1,
				},
				{ section = "keys", gap = 1 },
				{ section = "recent_files", padding = 1 },
				{ section = "startup" },
			},
			preset = {
				header = [[

███╗   ██╗███████╗ ██████╗ ██╗   ██╗██╗███╗   ███╗
████╗  ██║██╔════╝██╔═══██╗██║   ██║██║████╗ ████║
██╔██╗ ██║█████╗  ██║   ██║██║   ██║██║██╔████╔██║
██║╚██╗██║██╔══╝  ██║   ██║╚██╗ ██╔╝██║██║╚██╔╝██║
██║ ╚████║███████╗╚██████╔╝ ╚████╔╝ ██║██║ ╚═╝ ██║
╚═╝  ╚═══╝╚══════╝ ╚═════╝   ╚═══╝  ╚═╝╚═╝     ╚═╝
]],
			},
		},

		-- Indent guides (replaces indent-blankline.nvim)
		indent = {
			enabled = true,
			indent = {
				char = "▏",
			},
			scope = {
				enabled = true,
				char = "▏",
				underline = false,
			},
			filter = function(buf)
				if vim.bo[buf].buftype == "terminal" then
					return false
				end
				if vim.bo[buf].buftype == "nofile" then
					return false
				end
				local ft = vim.bo[buf].filetype
				local excluded =
					{ help = true, dashboard = true, packer = true, NvimTree = true, Trouble = true, mason = true }
				return not excluded[ft]
			end,
		},

		-- Scope detection (used by indent module)
		scope = { enabled = true },

		-- Notifications (replaces fidget.nvim)
		notifier = {
			enabled = true,
			style = "minimal",
		},
	},

	keys = {
		{
			"<leader>un",
			function()
				Snacks.notifier.hide()
			end,
			desc = "Dismiss Notifications",
		},
		{
			"<leader>nh",
			function()
				Snacks.notifier.show_history()
			end,
			desc = "[N]otification [H]istory",
		},
	},
}
