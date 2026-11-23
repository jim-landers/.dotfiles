local M = {}

local plugins = {
	{ src = "https://github.com/mason-org/mason.nvim" },
	{ src = "https://github.com/mason-org/mason-lspconfig.nvim" },
	{ src = "https://github.com/WhoIsSethDaniel/mason-tool-installer.nvim" },
}

vim.pack.add(plugins)

function M.setup(is_nixos)
	-- LSPs provided by the system (e.g. via Nix) — not installed by Mason
	local system_lsps = {
		"nixd",
	}

	local mason_lsps = {
		-- Go
		"gopls",
		-- Lua
		"lua_ls",
		"stylua",
		-- Python
		"basedpyright",
		-- TypeScript
		"vtsls",
		-- C / C++
		"clangd",
	}

	if not is_nixos then
		require("mason").setup()
		require("mason-lspconfig").setup()
		require("mason-tool-installer").setup({
			ensure_installed = mason_lsps,
		})
	end

	local all_lsps = {}
	vim.list_extend(all_lsps, mason_lsps)
	vim.list_extend(all_lsps, system_lsps)
	vim.lsp.enable(all_lsps)

	vim.lsp.config("nixd", {
		cmd = { "nixd" },
		filetypes = { "nix" },
		settings = {
			nixd = {
				nixpkgs = {
					expr = "import <nixpkgs> { }",
				},
				formatting = {
					command = { "nixfmt" },
				},
			},
		},
	})

	-- All this does is fix vim config lua errors/warnings
	-- See: https://github.com/neovim/neovim/issues/21686
	vim.lsp.config("lua_ls", {
		settings = {
			Lua = {
				runtime = { version = "LuaJIT" },
				diagnostics = { globals = { "vim", "require" } },
				workspace = { library = vim.api.nvim_get_runtime_file("", true) },
				telemetry = { enable = false },
			},
		},
	})
end

vim.diagnostic.config({
	signs = {
		text = {
			[vim.diagnostic.severity.ERROR] = "",
			[vim.diagnostic.severity.WARN] = "",
			[vim.diagnostic.severity.INFO] = "",
			[vim.diagnostic.severity.HINT] = "",
		},
		numhl = {
			[vim.diagnostic.severity.ERROR] = "ErrorMsg",
			[vim.diagnostic.severity.WARN] = "WarningMsg",
			[vim.diagnostic.severity.INFO] = "DiagnosticInfo",
			[vim.diagnostic.severity.HINT] = "DiagnosticHint",
		},
	},
})

return M
