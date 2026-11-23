vim.o.tabstop = 4
vim.o.shiftwidth = 4
vim.o.showtabline = 4

vim.o.winborder = "rounded"
vim.o.signcolumn = "yes"
vim.o.smartindent = true
vim.o.number = true
vim.o.relativenumber = true
vim.g.mapleader = " "

vim.api.nvim_create_autocmd("TextYankPost", {
	callback = function()
		vim.highlight.on_yank({ higroup = "IncSearch" })
	end,
})

-- Normal Mode Binds
vim.keymap.set("n", "<leader>so", ":update<CR> :source<CR>", { desc = "[S]hout [O]ut" })
vim.keymap.set("n", "<C-h>", "<C-w><C-h>", { desc = "Move focus to the left window" })
vim.keymap.set("n", "<C-l>", "<C-w><C-l>", { desc = "Move focus to the right window" })
vim.keymap.set("n", "<C-j>", "<C-w><C-j>", { desc = "Move focus to the lower window" })
vim.keymap.set("n", "<C-k>", "<C-w><C-k>", { desc = "Move focus to the upper window" })
--

-- Terminal Mode Binds
vim.keymap.set("t", "<C-x>", "<C-\\><C-n>", { desc = "Exit terminal mode" })

-- Insert Mode Binds
vim.keymap.set("i", "jk", "<Esc>", { desc = "Exit insert mode" })

-- Visual Mode Binds
vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv", { desc = "Move line down" })
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv", { desc = "Move line up" })

-- This should be fairly reliable ¯\_(ツ)_/¯
local is_nixos = vim.fn.filereadable("/etc/NIXOS") == 1

-- My Plugins
if vim.fn.executable("lazygit") == 1 then
	require("plugins.lazygit")
end

-- External plugins setup and binds
local plugins = {
	{ src = "https://github.com/neovim/nvim-lspconfig" },
	{ src = "https://github.com/vague-theme/vague.nvim" },
	{ src = "https://github.com/stevearc/oil.nvim" },
	{ src = "https://github.com/nvim-mini/mini.nvim" },
	{ src = "https://github.com/folke/flash.nvim" },
	{ src = "https://github.com/lewis6991/gitsigns.nvim" },
	{ src = "https://github.com/sphamba/smear-cursor.nvim" },
}

vim.pack.add(plugins)

require("lsp").setup(is_nixos)
vim.keymap.set("n", "<leader>lf", vim.lsp.buf.format, { desc = "[L]anguage [F]ormat" })
vim.keymap.set("v", "<leader>lf", vim.lsp.buf.format, { desc = "[L]anguage [F]ormat" })

vim.cmd("colorscheme vague")
-- Tmux in Windows Terminal does not work with colors well unless this is set.
-- Need more info on how this plays in other terminal applications
vim.cmd("set termguicolors")

require("smear_cursor").setup({})
require("smear_cursor").enabled = true

-- Janky way of fixing cursor flying all over the place in insert mode
-- when combined with how autosuggestions are configured.
-- Should figure out how to better fix eventually
vim.api.nvim_create_autocmd("InsertEnter", {
	callback = function()
		require("smear_cursor").enabled = false
	end,
})

vim.api.nvim_create_autocmd("InsertLeave", {
	callback = function()
		require("smear_cursor").enabled = true
	end,
})

vim.api.nvim_create_autocmd({ "BufRead", "BufNewFile" }, {
  pattern = "*.log",
  callback = function()
    vim.bo.filetype = "log"
  end,
})

require("mini.statusline").setup()

require("mini.completion").setup({})

require("mini.pairs").setup()

require("mini.pick").setup({
	source = {
		command = vim.fn.executable("rg") == 1 and { "rg", "--files", "--hidden", "--no-ignore" }
			or { "find", ".", "-type", "f" },
	},
})
vim.keymap.set("n", "<leader>sh", ":Pick help<CR>", { desc = "[S]earch [H]elp" })
vim.keymap.set("n", "<leader>sf", ":Pick files<CR>", { desc = "[S]earch [F]iles" })
vim.keymap.set("n", "<leader>sg", ":Pick grep_live<CR>", { desc = "[S]earch [G]rep" })
vim.keymap.set("n", "<leader>sb", ":Pick buffers<CR>", { desc = "[S]earch [B]uffers" })

local miniclue = require("mini.clue")
miniclue.setup({
	triggers = {
		-- Leader triggers
		{ mode = "n", keys = "<Leader>" },
		{ mode = "x", keys = "<Leader>" },

		-- `[` and `]` keys
		{ mode = "n", keys = "[" },
		{ mode = "n", keys = "]" },

		-- Built-in completion
		{ mode = "i", keys = "<C-x>" },

		-- `g` key
		{ mode = "n", keys = "g" },
		{ mode = "x", keys = "g" },

		-- Marks
		{ mode = "n", keys = "'" },
		{ mode = "n", keys = "`" },
		{ mode = "x", keys = "'" },
		{ mode = "x", keys = "`" },

		-- Registers
		{ mode = "n", keys = '"' },
		{ mode = "x", keys = '"' },
		{ mode = "i", keys = "<C-r>" },
		{ mode = "c", keys = "<C-r>" },

		-- Window commands
		{ mode = "n", keys = "<C-w>" },

		-- `z` key
		{ mode = "n", keys = "z" },
		{ mode = "x", keys = "z" },
	},

	clues = {
		-- Enhance this by adding descriptions for <Leader> mapping groups
		miniclue.gen_clues.builtin_completion(),
		miniclue.gen_clues.g(),
		miniclue.gen_clues.marks(),
		miniclue.gen_clues.registers(),
		miniclue.gen_clues.windows(),
		miniclue.gen_clues.z(),
	},
})

require("flash").setup()
-- These binds are pretty much default (from flash setup)
vim.keymap.set({ "n", "x", "o" }, "s", function()
	require("flash").jump()
end, { desc = "Flash" })
vim.keymap.set({ "n", "x", "o" }, "S", function()
	require("flash").treesitter()
end, { desc = "Flash Treesitter" })
vim.keymap.set("o", "r", function()
	require("flash").remote()
end, { desc = "Remote Flash" })
vim.keymap.set({ "o", "x" }, "R", function()
	require("flash").treesitter_search()
end, { desc = "Treesitter Search" })
vim.keymap.set("c", "<c-s>", function()
	require("flash").toggle()
end, { desc = "Toggle Flash Search" })

local gs = require("gitsigns")
gs.setup({
	signs = {
		add = { text = "┃" },
		change = { text = "┃" },
		delete = { text = "_" },
		topdelete = { text = "‾" },
		changedelete = { text = "~" },
		untracked = { text = "┆" },
	},
	signs_staged = {
		add = { text = "┃" },
		change = { text = "┃" },
		delete = { text = "_" },
		topdelete = { text = "‾" },
		changedelete = { text = "~" },
		untracked = { text = "┆" },
	},
	signs_staged_enable = true,
	signcolumn = true, -- Toggle with `:Gitsigns toggle_signs`
	numhl = false, -- Toggle with `:Gitsigns toggle_numhl`
	linehl = false, -- Toggle with `:Gitsigns toggle_linehl`
	word_diff = false, -- Toggle with `:Gitsigns toggle_word_diff`
	watch_gitdir = {
		follow_files = true,
	},
	auto_attach = true,
	attach_to_untracked = false,
	current_line_blame = false, -- Toggle with `:Gitsigns toggle_current_line_blame`
	current_line_blame_opts = {
		virt_text = true,
		virt_text_pos = "eol", -- 'eol' | 'overlay' | 'right_align'
		delay = 1000,
		ignore_whitespace = false,
		virt_text_priority = 100,
		use_focus = true,
	},
	current_line_blame_formatter = "<author>, <author_time:%R> - <summary>",
	sign_priority = 10,
	update_debounce = 100,
	status_formatter = nil, -- Use default
	max_file_length = 40000, -- Disable if file is longer than this (in lines)
	preview_config = {
		-- Options passed to nvim_open_win
		style = "minimal",
		relative = "cursor",
		row = 0,
		col = 1,
	},
})

gs.setup({
	on_attach = function(bufnr)
		local gitsigns = require("gitsigns")

		local function map(mode, l, r, opts)
			opts = opts or {}
			opts.buffer = bufnr
			vim.keymap.set(mode, l, r, opts)
		end

		-- Navigation
		map("n", "]c", function()
			if vim.wo.diff then
				vim.cmd.normal({ "]c", bang = true }, { desc = "Git Hunk Next" })
			else
				gitsigns.nav_hunk("next")
			end
		end)

		map("n", "[c", function()
			if vim.wo.diff then
				vim.cmd.normal({ "[c", bang = true }, { desc = "Git Hunk Prev." })
			else
				gitsigns.nav_hunk("prev")
			end
		end)

		-- Actions
		map("n", "<leader>hs", gitsigns.stage_hunk, { desc = "Git [H]unk [S]tage" })
		map("n", "<leader>hr", gitsigns.reset_hunk, { desc = "Git [H]unk [R]eset" })

		map("v", "<leader>hs", function()
			gitsigns.stage_hunk({ vim.fn.line("."), vim.fn.line("v") })
		end, { desc = "Git [H]unk [S]tage" })

		map("v", "<leader>hr", function()
			gitsigns.reset_hunk({ vim.fn.line("."), vim.fn.line("v") })
		end, { desc = "Git [H]unk [R]eset" })

		map("n", "<leader>hS", gitsigns.stage_buffer, { desc = "Git [H]unk [S]tage Buffer" })
		map("n", "<leader>hR", gitsigns.reset_buffer, { desc = "Git [H]unk [R]eset Buffer" })
		map("n", "<leader>hp", gitsigns.preview_hunk, { desc = "Git [H]unk [P]review" })
		map("n", "<leader>hi", gitsigns.preview_hunk_inline, { desc = "Git [H]unk Preview [I]nline" })

		map("n", "<leader>hb", function()
			gitsigns.blame_line({ full = true })
		end, { desc = "Git Blame" })

		map("n", "<leader>hd", gitsigns.diffthis, { desc = "Git Diff" })

		map("n", "<leader>hD", function()
			gitsigns.diffthis("~")
		end, { desc = "Git Diff (Prev. Commit)" })

		map("n", "<leader>hQ", function()
			gitsigns.setqflist("all")
		end, { desc = "Git Set QF List (All)" })
		map("n", "<leader>hq", gitsigns.setqflist, { desc = "Git Set QF List (Buffer)" })

		-- Toggles
		map("n", "<leader>tb", gitsigns.toggle_current_line_blame, { desc = "Git [T]oggle Line [B]lame" })
		map("n", "<leader>ts", gitsigns.toggle_signs, { desc = "Git [T]oggle [S]igns" })
		map("n", "<leader>tw", gitsigns.toggle_word_diff, { desc = "Git [T]oggle Word [D]iff" })

		-- Text object
		map({ "o", "x" }, "ih", gitsigns.select_hunk, { desc = "Git [I]nside [H]unk" })
	end,
})

require("oil").setup({
	view_options = {
		show_hidden = true,
	},
})

vim.keymap.set("n", "<leader>-", ":Oil<CR>", { desc = "Open parent[-] directory" })
