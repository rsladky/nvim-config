return {
	"nvim-mini/mini.nvim",
	config = function()
		-- Better Around/Inside textobjects
		--
		-- Examples:
		--  - va)  - [V]isually select [A]round [)]paren
		--  - yinq - [Y]ank [I]nside [N]ext [Q]uote
		--  - ci'  - [C]hange [I]nside [']quote
		require("mini.ai").setup({ n_lines = 500 })

		-- Add/delete/replace surroundings (brackets, quotes, etc.)
		--
		-- - saiw) - [S]urround [A]dd [I]nner [W]ord [)]Paren
		-- - sd'   - [S]urround [D]elete [']quotes
		-- - sr)'  - [S]urround [R]eplace [)] [']
		require("mini.surround").setup()

		-- Simple and easy statusline.
		--  You could remove this setup call if you don't like it,
		--  and try some other statusline plugin
		local statusline = require("mini.statusline")
		-- set use_icons to true if you have a Nerd Font
		statusline.setup({ use_icons = vim.g.have_nerd_font })

		-- Mode highlight overrides: colored background instead of colored text.
		-- Colors are derived from the active colorscheme so swapping themes
		-- updates the statusline without further edits.
		local function hl_color(group, attr)
			local ok, hl = pcall(vim.api.nvim_get_hl, 0, { name = group, link = false })
			if not ok or not hl[attr] then
				return nil
			end
			return string.format("#%06x", hl[attr])
		end

		local function apply_mini_hl()
			local scheme = vim.g.colors_name or ""
			if scheme:match("^monoglow") then
				-- Fixed palette matching the reference monoglow statusline screenshot
				-- (mint-green INSERT badge), rather than the derived-from-syntax-groups
				-- logic below (monoglow's syntax colors are all grey).
				local dark = "#0d0d0d"
				local badge = {
					Normal  = { bg = "#2a2a2a", fg = "#cccccc" },
					Insert  = { bg = "#1bfd9c", fg = dark },
					Visual  = { bg = "#d8d8d8", fg = dark },
					Replace = { bg = "#aaaaaa", fg = dark },
					Command = { bg = "#8a8a8a", fg = dark },
					Other   = { bg = "#4a4a4a", fg = "#cccccc" },
				}
				for mode, col in pairs(badge) do
					vim.api.nvim_set_hl(0, "MiniStatuslineMode" .. mode, { bg = col.bg, fg = col.fg, bold = true })
				end
				for _, g in ipairs({
					"MiniStatuslineFilename",
					"MiniStatuslineDevinfo",
					"MiniStatuslineFileinfo",
					"MiniStatuslineInactive",
				}) do
					vim.api.nvim_set_hl(0, g, { bg = "NONE", fg = "#7a7a7a" })
				end
				return
			end

			local bar_bg   = hl_color("StatusLine", "bg") or hl_color("Normal", "bg") or "NONE"
			local bar_fg   = hl_color("StatusLine", "fg") or hl_color("Normal", "fg") or "NONE"
			local muted    = hl_color("Comment", "fg") or bar_fg
			local inactive = hl_color("NonText", "fg") or muted
			-- Dark text on the bright mode badge
			local mode_fg  = hl_color("Normal", "bg") or "#000000"
			-- Theme's light grey-white (#cccccc)
			local white    = hl_color("Constant", "fg") or "#cccccc"

			local function hl_fg(group)
				return hl_color(group, "fg")
			end

			local modes = {
				Normal  = white,                          -- theme white #FEFEFE
				Insert  = hl_fg("Function")  or bar_fg,   -- theme purple #AA9AAC
				Visual  = hl_fg("String")    or bar_fg,   -- theme green  #A2A970
				Replace = hl_fg("Constant")  or bar_fg,
				Command = hl_fg("Type")      or bar_fg,
				Other   = hl_fg("Identifier") or bar_fg,
			}
			for mode, color in pairs(modes) do
				vim.api.nvim_set_hl(0, "MiniStatuslineMode" .. mode, { bg = color, fg = mode_fg, bold = true })
			end

			local rest = "#555555" -- dark grey for non-path text
			vim.api.nvim_set_hl(0, "MiniStatuslineFilename", { bg = bar_bg, fg = white })
			vim.api.nvim_set_hl(0, "MiniStatuslineDevinfo",  { bg = bar_bg, fg = rest })
			vim.api.nvim_set_hl(0, "MiniStatuslineFileinfo", { bg = bar_bg, fg = rest })
			vim.api.nvim_set_hl(0, "MiniStatuslineInactive", { bg = bar_bg, fg = rest })
		end

		apply_mini_hl()
		vim.api.nvim_create_autocmd("ColorScheme", { callback = apply_mini_hl })

		-- You can configure sections in the statusline by overriding their
		-- default behavior. For example, here we set the section for
		-- cursor location to LINE:COLUMN
		---@diagnostic disable-next-line: duplicate-set-field
		statusline.section_location = function()
			return "%2l:%-2v"
		end

		---@diagnostic disable-next-line: duplicate-set-field
		statusline.section_filename = function()
			local path = vim.fn.expand("%:~:.") -- relative to ~ or cwd
			if path == "" then
				return "[No Name]"
			end
			if vim.bo.modified then
				path = path .. " [+]"
			end
			return path
		end

		-- ... and there is more!
		--  Check out: https://github.com/nvim-mini/mini.nvim
	end,
}
