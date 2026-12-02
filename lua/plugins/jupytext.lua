return {
	"GCBallesteros/jupytext.nvim",
	lazy = false, -- must register its BufReadCmd before an .ipynb is opened
	opts = {
		style = "hydrogen", -- percent format: cells delimited by `# %%`, pairs with Molten
		output_extension = "auto",
		force_ff = nil,
	},
	config = function(_, opts)
		require("jupytext").setup(opts)

		local function next_cell()
			vim.fn.search("^# %%", "W")
		end
		local function prev_cell()
			vim.fn.search("^# %%", "bW")
		end
		local function cell_range()
			local s = vim.fn.search("^# %%", "bcnW") -- marker at/above cursor
			if s == 0 then
				s = 1
			end
			local nxt = vim.fn.search("^# %%", "nW") -- next marker (no move)
			local e = (nxt == 0) and vim.fn.line("$") or (nxt - 1)
			return s, e
		end
		local function run_cell()
			local s, e = cell_range()
			vim.fn.MoltenEvaluateRange(s, e) -- molten fn; needs a live kernel (:MoltenInit)
		end
		local function run_cell_advance()
			run_cell()
			next_cell()
		end

		vim.api.nvim_create_autocmd("FileType", {
			pattern = "python",
			callback = function(ev)
				local function map(lhs, rhs, desc)
					vim.keymap.set("n", lhs, rhs, { buffer = ev.buf, silent = true, desc = desc })
				end
				map("]h", next_cell, "Next cell")
				map("[h", prev_cell, "Prev cell")
				map("<leader>X", run_cell, "Molten: run cell")
				map("<leader>x", run_cell_advance, "Molten: run cell + advance")
			end,
		})
	end,
}
