return {
	"williamboman/mason.nvim",
	dependencies = {
		"williamboman/mason-lspconfig.nvim",
		"WhoIsSethDaniel/mason-tool-installer.nvim",
	},
	config = function()
		local mason = require("mason")
		local mason_lspconfig = require("mason-lspconfig")
		local mason_tool_installer = require("mason-tool-installer")

		-- Mason setup
		mason.setup({
			ui = {
				icons = {
					package_installed = "✓",
					package_pending = "➜",
					package_uninstalled = "✗",
				},
			},
		})

		-- Mason LSP config
		mason_lspconfig.setup({
			ensure_installed = {
				"html",
				"jsonls",
				"lua_ls",
        "emmet_ls",
        "cssls"
			},
		})

		-- Mason tool installer config
		mason_tool_installer.setup({
			ensure_installed = {
				"prettier",
			},
		})
	end,
}
