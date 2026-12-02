return {
	"folke/snacks.nvim",
	priority = 1000,
	lazy = false,
	dependencies = { "nvim-tree/nvim-web-devicons" },
	opts = {
		-- Performance: render files before plugins load
		quickfile = { enabled = true },

		-- Performance: disable heavy features on large files
		bigfile = { enabled = true },

		-- Better vim.ui.input
		input = { enabled = true },

		-- Buffer deletion without layout disruption
		bufdelete = { enabled = true },

		-- Enhanced status column
		statuscolumn = { enabled = true },

		-- Toggle keymaps
		toggle = { enabled = true },
	},

	keys = {
		{
			"<leader>bd",
			function()
				Snacks.bufdelete.delete()
			end,
			desc = "[B]uffer [D]elete",
		},
	},

	init = function()
		-- Match picker/explorer float background to the normal editor background
		vim.api.nvim_create_autocmd("ColorScheme", {
			callback = function()
				local bg = vim.api.nvim_get_hl(0, { name = "Normal" }).bg
				if bg then
					local hex = string.format("#%06x", bg)
					vim.api.nvim_set_hl(0, "SnacksPickerList", { bg = hex })
					vim.api.nvim_set_hl(0, "SnacksPickerInput", { bg = hex })
					vim.api.nvim_set_hl(0, "SnacksPickerPreview", { bg = hex })
					vim.api.nvim_set_hl(0, "SnacksExplorerNormal", { bg = hex })
					vim.api.nvim_set_hl(0, "SnacksPickerBorder", { bg = hex })
					vim.api.nvim_set_hl(0, "SnacksExplorerWinBar", { bg = hex })
					vim.api.nvim_set_hl(0, "NormalFloat", { bg = hex })
					vim.api.nvim_set_hl(0, "FloatBorder", { bg = hex })
				end
			end,
		})

		vim.api.nvim_create_autocmd("User", {
			pattern = "VeryLazy",
			callback = function()
				-- Apply bg overrides once after all plugins (including colorscheme) have loaded
				vim.api.nvim_exec_autocmds("ColorScheme", {})

				-- Toggle keymaps (integrates with which-key)
				Snacks.toggle.option("spell", { name = "Spelling" }):map("<leader>us")
				Snacks.toggle.option("wrap", { name = "Wrap" }):map("<leader>uw")
				Snacks.toggle.diagnostics():map("<leader>ud")
				Snacks.toggle.inlay_hints():map("<leader>uh")
			end,
		})
	end,
}
