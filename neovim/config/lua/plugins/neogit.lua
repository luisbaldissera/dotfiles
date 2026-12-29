return {
	"NeogitOrg/neogit",
	lazy = false,
	dependencies = {
		"nvim-lua/plenary.nvim", -- required
		"sindrets/diffview.nvim", -- optional - Diff integration
	},
	opts = {
		integrations = {
			diffview = true,
		},
	},
	config = function(_, opts)
		require("neogit").setup(opts)

		vim.api.nvim_create_autocmd("FileType", {
			pattern = "NeogitLogView",
			callback = function(args)
				vim.keymap.set("n", "<cr>", function()
					local log_view = require("neogit.buffers.log_view")
					local commit = log_view.instance.buffer.ui:get_commit_under_cursor()

					if commit then
						require("neogit.integrations.diff").open("log", commit)
					end
				end, { buffer = args.buf, desc = "Open commit in Diffview" })
			end,
		})
	end,
	keys = {
		{
			"<leader>gg",
			function()
				require("neogit").open()
			end,
			desc = "Git status",
			mode = { "n" },
		},
	},
}
