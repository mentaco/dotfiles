return {
	"OXY2DEV/markview.nvim",
	lazy = false,

	config = function()
		require("markview").setup({
			preview = {
				enable = false,
				splitview_winopts = { split = "right" },

                -- Hybrid mode
                enable_hybrid_mode = true,
                modes = { "n", "i", "no", "c", "V"},
                hybrid_modes = { "i" },
                linewise_hybrid_mode = true,
                edit_range = { 0, 0 },
			},
		})

        -- Fix hybrid mode redraw
		vim.api.nvim_create_autocmd("ModeChanged", {
			group = vim.api.nvim_create_augroup("MarkviewHybridFix", {
				clear = true,
			}),
			pattern = { "n:i", "i:n" },
			callback = function(args)
				local state = require("markview.state")
				local buf_state = state.get_buffer_state(args.buf, false)

				if state.enabled()
					and buf_state
					and buf_state.enable
					and buf_state.hybrid_mode
				then
					require("markview").render(args.buf)
				end
			end,
		})

		vim.api.nvim_set_keymap(
			"n",
			"<leader>m",
			"<CMD>Markview splitToggle<CR>",
			{ desc = "Toggles `splitview` for current buffer." }
		)
		vim.api.nvim_set_keymap(
			"n",
			"<leader>M",
			"<CMD>Markview toggle<CR>",
			{ desc = "Toggles for current buffer." }
		)
	end,
}
