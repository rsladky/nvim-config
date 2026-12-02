return {
	{
		dir = vim.fn.stdpath("config"),
		name = "local-colors",
		lazy = false,
		priority = 1000,
		config = function()
			vim.cmd.colorscheme("custom")
		end,
	},
	{
		"ellisonleao/gruvbox.nvim",
		lazy = true,
	},
	{
		"wnkz/monoglow.nvim",
		lazy = true,
		config = function()
			require("monoglow").setup({
				style = "z",
				transparent = true, -- editor bg -> NONE, lets ghostty's background-opacity show through
				on_highlights = function(hl, c)
					-- transparent=true doesn't cover floats (base.lua sets NormalFloat
					-- unconditionally to bg_popup) — force them transparent too
					hl.NormalFloat = { bg = c.none }
					hl.FloatBorder = { bg = c.none }
				end,
			})
		end,
	},
	{
		"VyomJain6904/charcoal.nvim",
		lazy = false,
	},
	{
		"kdheepak/monochrome.nvim",
		lazy = false,
	},
	-- {
	-- 	"loctvl842/monokai-pro.nvim",
	-- 	lazy = true,
	-- },
	-- {
	-- 	"owickstrom/vim-colors-paramount",
	-- 	lazy = true,
	-- },
	{
		"oskarnurm/koda.nvim",
		lazy = true,
	},
	-- {
	-- 	"jacoborus/tender.vim",
	-- 	lazy = true,
	-- },
	-- {
	-- 	"nyoom-engineering/oxocarbon.nvim",
	-- 	lazy = true,
	-- },
	-- {
	-- 	"thorstenrhau/token",
	-- 	lazy = true,
	-- },
	{
		"metalelf0/kintsugi-nvim",
		lazy = true,
	},
	-- {
	-- 	"rebelot/kanagawa.nvim",
	-- 	lazy = true,
	-- },
	-- {
	-- 	"sainnhe/gruvbox-material",
	-- 	lazy = true,
	-- },
	-- {
	-- 	"rose-pine/neovim",
	-- 	lazy = true,
	-- },
}
