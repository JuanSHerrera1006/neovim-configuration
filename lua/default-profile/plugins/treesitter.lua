---@diagnostic disable: missing-fields
return {
	"nvim-treesitter/nvim-treesitter",
	branch = "main",
	event = { "BufReadPre", "BufNewFile" },
	build = ":TSUpdateSync",
	lazy = false,

	dependencies = {
		{
			"windwp/nvim-ts-autotag",
			opts = {},
		},
	},

	config = function()
		require("nvim-treesitter.config").setup({
			highlight = {
				enable = true,
			},

			indent = {
				enable = true,
			},

			ensure_installed = {
				"json",
				"javascript",
				"typescript",
				"tsx",
				"yaml",
				"html",
				"css",
				"markdown",
				"markdown_inline",
				"bash",
				"lua",
				"vim",
				"gitignore",
				"query",
				"vimdoc",
				"c",
			},

			incremental_selection = {
				enable = true,
				keymaps = {
					init_selection = "<C-y>",
					node_incremental = "<C-y>",
					node_decremental = "<bs>",
				},
			},
		})
	end,
}
