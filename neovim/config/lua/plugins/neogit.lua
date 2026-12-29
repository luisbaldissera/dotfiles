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
			pattern = { "NeogitStatus", "NeogitLogView" },
			callback = function(args)
				local names = {
					NeogitStatus = "git-status",
					NeogitLogView = "git-log",
				}
				pcall(vim.api.nvim_buf_set_name, args.buf, names[vim.bo[args.buf].filetype])

				if vim.bo[args.buf].filetype == "NeogitLogView" then
					vim.keymap.set("n", "<cr>", function()
						local log_view = require("neogit.buffers.log_view")
						local commit = log_view.instance.buffer.ui:get_commit_under_cursor()

						if commit then
							require("neogit.integrations.diff").open("log", commit)
						end
					end, { buffer = args.buf, desc = "Open commit in Diffview" })
				end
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
