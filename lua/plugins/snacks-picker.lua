return {
	"folke/snacks.nvim",
	opts = {
		-- Fuzzy finder (replaces telescope.nvim)
		picker = {
			enabled = true,
			sources = {
				explorer = {
					layout = {
						layout = { width = 25, min_width = 25 },
					},
				},
				files = {
					hidden = true,
					ignored = false,
					exclude = { "node_modules", ".git", ".venv" },
				},
				grep = {
					hidden = true,
					exclude = { "node_modules", ".git", ".venv" },
				},
			},
			win = {
				input = {
					keys = {
						["<leader>p"] = { "close", mode = { "i", "n" } },
					},
				},
			},
		},

		-- File explorer (replaces neo-tree.nvim)
		explorer = {
			enabled = false,
		},
	},

	keys = {
		-- Picker (telescope replacements)
		{
			"<leader>p",
			function()
				Snacks.picker.files()
			end,
			desc = "[S]earch [F]iles",
		},
		{
			"<leader>sf",
			function()
				Snacks.picker.files()
			end,
			desc = "[S]earch [F]iles",
		},
		{
			"<leader>sg",
			function()
				Snacks.picker.grep()
			end,
			desc = "[S]earch by [G]rep",
		},
		{
			"<leader>sh",
			function()
				Snacks.picker.help()
			end,
			desc = "[S]earch [H]elp",
		},
		{
			"<leader>sk",
			function()
				Snacks.picker.keymaps()
			end,
			desc = "[S]earch [K]eymaps",
		},
		{
			"<leader>ss",
			function()
				Snacks.picker.pickers()
			end,
			desc = "[S]earch [S]elect Picker",
		},
		{
			"<leader>sw",
			function()
				Snacks.picker.grep_word()
			end,
			desc = "[S]earch current [W]ord",
		},
		{
			"<leader>sd",
			function()
				Snacks.picker.diagnostics()
			end,
			desc = "[S]earch [D]iagnostics",
		},
		{
			"<leader>sr",
			function()
				Snacks.picker.resume()
			end,
			desc = "[S]earch [R]esume",
		},
		{
			"<leader>s.",
			function()
				Snacks.picker.recent()
			end,
			desc = '[S]earch Recent Files ("." for repeat)',
		},
		{
			"<leader>sc",
			function()
				local builtin = {
					blue = true,
					darkblue = true,
					default = true,
					delek = true,
					desert = true,
					elflord = true,
					evening = true,
					habamax = true,
					industry = true,
					koehler = true,
					lunaperche = true,
					morning = true,
					murphy = true,
					pablo = true,
					peachpuff = true,
					quiet = true,
					retrobox = true,
					ron = true,
					shine = true,
					slate = true,
					sorbet = true,
					torte = true,
					unokai = true,
					vim = true,
					wildcharm = true,
					zaibatsu = true,
					zellner = true,
				}
				Snacks.picker.colorschemes({
					transform = function(item)
						if builtin[item.text] then
							return false
						end
					end,
				})
			end,
			desc = "[S]earch [C]olorschemes",
		},
		{
			"<leader><leader>",
			function()
				Snacks.picker.buffers()
			end,
			desc = "[ ] Find existing buffers",
		},
		{
			"<leader>/",
			function()
				Snacks.picker.lines()
			end,
			desc = "[/] Fuzzily search in current buffer",
		},
		{
			"<leader>s/",
			function()
				Snacks.picker.grep_buffers()
			end,
			desc = "[S]earch [/] in Open Files",
		},

		-- LSP pickers (set here so they're available before LspAttach via snacks)
		{
			"gd",
			function()
				Snacks.picker.lsp_definitions()
			end,
			desc = "LSP: [G]oto [D]efinition",
		},
		{
			"gr",
			function()
				Snacks.picker.lsp_references()
			end,
			desc = "LSP: [G]oto [R]eferences",
			nowait = true,
		},
		{
			"gI",
			function()
				Snacks.picker.lsp_implementations()
			end,
			desc = "LSP: [G]oto [I]mplementation",
		},
		{
			"<leader>D",
			function()
				Snacks.picker.lsp_type_definitions()
			end,
			desc = "LSP: Type [D]efinition",
		},
		{
			"<leader>ds",
			function()
				Snacks.picker.lsp_symbols()
			end,
			desc = "LSP: [D]ocument [S]ymbols",
		},
		{
			"<leader>ws",
			function()
				Snacks.picker.lsp_workspace_symbols()
			end,
			desc = "LSP: [W]orkspace [S]ymbols",
		},

		-- Git picker
		{
			"<leader>ngs",
			function()
				Snacks.picker.git_status()
			end,
			desc = "[N]eo-tree [G]it [S]tatus",
		},
	},
}
