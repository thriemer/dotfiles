vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Set to true if you have a Nerd Font installed
vim.g.have_nerd_font = true

-- [[ Setting options ]]
-- See `:help vim.opt`
-- NOTE: You can change these options as you wish!
--  For more options, you can see `:help option-list`

-- Make line numbers default
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.winborder = "rounded"

-- Enable mouse mode, can be useful for resizing splits for example!
vim.opt.mouse = "a"

-- Don't show the mode, since it's already in status line
vim.opt.showmode = false

--  See `:help 'clipboard'`
vim.opt.clipboard = "unnamedplus"

-- Enable break indent
vim.opt.breakindent = true

-- Save undo history
vim.opt.undofile = true

-- Case-insensitive searching UNLESS \C or capital in search
vim.opt.ignorecase = true
vim.opt.smartcase = true

-- Keep signcolumn on by default
vim.opt.signcolumn = "yes"

-- Decrease update time
vim.opt.updatetime = 250

-- Decrease mapped sequence wait time
-- Displays which-key popup sooner
vim.opt.timeoutlen = 300

-- Configure how new splits should be opened
vim.opt.splitright = true
vim.opt.splitbelow = true

-- Sets how neovim will display certain whitespace in the editor.
--  See `:help 'list'`
--  and `:help 'listchars'`
vim.opt.list = true
vim.opt.listchars = { tab = "» ", trail = "·", nbsp = "␣" }

-- Preview substitutions live, as you type!
vim.opt.inccommand = "split"

-- Show which line your cursor is on
vim.opt.cursorline = true

-- Minimal number of screen lines to keep above and below the cursor.
vim.opt.scrolloff = 15

-- [[ Basic Keymaps ]]
--  See `:help vim.keymap.set()`

-- Set highlight on search, but clear on pressing <Esc> in normal mode
vim.opt.hlsearch = true
vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>")

-- Move lines up/down
vim.keymap.set("n", "<A-j>", ":m .+1<CR>==", { desc = "Move line down" })
vim.keymap.set("n", "<A-k>", ":m .-2<CR>==", { desc = "Move line up" })
vim.keymap.set("v", "<A-j>", ":m '>+1<CR>gv=gv", { desc = "Move selection down" })
vim.keymap.set("v", "<A-k>", ":m '<-2<CR>gv=gv", { desc = "Move selection up" })

-- Open the hover when jumping to diagnostics
vim.diagnostic.config({
	jump = {
		on_jump = function(diagnostic, bufnr)
			if diagnostic then
				vim.diagnostic.open_float({ bufnr = bufnr, scope = "cursor", focus = false })
			end
		end,
	},
})

-- Exit terminal mode in the builtin terminal with a shortcut that is a bit easier
-- for people to discover. Otherwise, you normally need to press <C-\><C-n>, which
-- is not what someone will guess without a bit more experience.
--
-- NOTE: This won't work in all terminal emulators/tmux/etc. Try your own mapping
-- or just use <C-\><C-n> to exit terminal mode
vim.keymap.set("t", "<Esc><Esc>", "<C-\\><C-n>", { desc = "Exit terminal mode" })

-- TIP: Disable arrow keys in normal mode
-- Keybinds to make split navigation easier.
--  Use CTRL+<hjkl> to switch between windows
vim.keymap.set("n", "<left>", '<cmd>echo "Use h to move!!"<CR>')
vim.keymap.set("n", "<right>", '<cmd>echo "Use l to move!!"<CR>')
vim.keymap.set("n", "<up>", '<cmd>echo "Use k to move!!"<CR>')
vim.keymap.set("n", "<down>", '<cmd>echo "Use j to move!!"<CR>')

--
--  See `:help wincmd` for a list of all window commands
vim.keymap.set("n", "<C-h>", "<C-w><C-h>", { desc = "Move focus to the left window" })
vim.keymap.set("n", "<C-l>", "<C-w><C-l>", { desc = "Move focus to the right window" })
vim.keymap.set("n", "<C-j>", "<C-w><C-j>", { desc = "Move focus to the lower window" })
vim.keymap.set("n", "<C-k>", "<C-w><C-k>", { desc = "Move focus to the upper window" })

-- [[ Basic Autocommands ]]
--  See `:help lua-guide-autocommands`

-- Highlight when yanking (copying) text
--  Try it with `yap` in normal mode
--  See `:help vim.highlight.on_yank()`
vim.api.nvim_create_autocmd("TextYankPost", {
	desc = "Highlight when yanking (copying) text",
	group = vim.api.nvim_create_augroup("kickstart-highlight-yank", { clear = true }),
	callback = function()
		vim.hl.on_yank()
	end,
})

vim.pack.add({
	-- Eye Candy
	{ src = "https://github.com/sphamba/smear-cursor.nvim" }, -- Nice animations
	{ src = "https://github.com/catppuccin/nvim" }, -- color theme
	{ src = "https://github.com/nvim-tree/nvim-web-devicons" }, -- nice icons
	{ src = "https://github.com/nvim-lualine/lualine.nvim" }, -- nicer status line
	{ src = "https://github.com/folke/which-key.nvim" }, -- Key help
	{ src = "https://github.com/lewis6991/gitsigns.nvim" }, -- Git line status
	-- misc until now
	{ src = "https://github.com/stevearc/oil.nvim" }, -- File explorer
	{ src = "https://github.com/neovim/nvim-lspconfig" }, -- LSP
	{ src = "https://github.com/echasnovski/mini.nvim", name = "mini" },
	{ src = "https://github.com/stevearc/conform.nvim" }, -- formatting
	{ src = "https://github.com/Saecki/crates.nvim" }, -- rust cargo toml support
	{ src = "https://github.com/folke/flash.nvim" },
	-- writing academical
	{ src = "https://github.com/chomosuke/typst-preview.nvim" }, -- typst file editing
	-- completion
	{ src = "https://github.com/hrsh7th/nvim-cmp" }, -- The completion engine
	{ src = "https://github.com/hrsh7th/cmp-nvim-lsp" }, -- LSP as a completion source
	{ src = "https://github.com/hrsh7th/cmp-path" }, -- Suggests file system paths
	{ src = "https://github.com/L3MON4D3/LuaSnip", name = "luasnip" }, -- Snippet engine, needed to expand LSP snippets
	{ src = "https://github.com/jake-stewart/multicursor.nvim" },
})

vim.lsp.config("rust_analyzer", {
	settings = {
		["rust-analyzer"] = {
			cargo = { allFeatures = true },
			-- clippy explains idiomatic alternatives, a good learning source
			check = { command = "clippy" },
			completion = {
				-- suggest items that are not imported yet and add the `use`
				autoimport = { enable = true },
				-- no `.if`, `.match` and similar postfix snippets
				postfix = { enable = false },
			},
		},
	},
})

-- Solid uses classList for conditional classes
vim.lsp.config("tailwindcss", {
	settings = {
		tailwindCSS = {
			classAttributes = { "class", "className", "classList" },
		},
	},
})

-- snippet support etc. from cmp, needed for cssls/jsonls/html completion
vim.lsp.config("*", {
	capabilities = require("cmp_nvim_lsp").default_capabilities(),
})

vim.lsp.enable({
	"rust_analyzer",
	"lua_ls",
	"nil_ls",
	"tinymist",
	"basedpyright",
	"harper_ls",
	"vtsls",
	"tailwindcss",
	"cssls",
	"html",
	"jsonls",
	"eslint",
})

vim.api.nvim_create_autocmd("LspAttach", {
	callback = function(ev)
		local client = vim.lsp.get_client_by_id(ev.data.client_id)
		-- Inlay hints: inferred types and parameter names
		if client.server_capabilities.inlayHintProvider then
			vim.lsp.inlay_hint.enable(true, { bufnr = ev.buf })
		end
		-- LSP keymaps
		local opts = { buffer = ev.buf }
		vim.keymap.set("n", "<leader>ih", function()
			vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled({ bufnr = ev.buf }), { bufnr = ev.buf })
		end, vim.tbl_extend("force", opts, { desc = "Toggle [i]nlay [h]ints" }))
		vim.keymap.set(
			{ "i", "s" },
			"<C-s>",
			vim.lsp.buf.signature_help,
			vim.tbl_extend("force", opts, { desc = "Signature help" })
		)
		vim.keymap.set(
			"n",
			"gy",
			vim.lsp.buf.type_definition,
			vim.tbl_extend("force", opts, { desc = "Go to t[y]pe definition" })
		)
		vim.keymap.set(
			"n",
			"gd",
			vim.lsp.buf.definition,
			vim.tbl_extend("force", opts, { desc = "[G]oto [D]efinition" })
		)

		vim.keymap.set(
			"n",
			"gD",
			vim.lsp.buf.declaration,
			vim.tbl_extend("force", opts, { desc = "Go to [D]eclaration" })
		)

		vim.keymap.set(
			"n",
			"gi",
			vim.lsp.buf.implementation,
			vim.tbl_extend("force", opts, { desc = "Go to [I]mplementation" })
		)

		vim.keymap.set("n", "gr", vim.lsp.buf.references, vim.tbl_extend("force", opts, { desc = "Show [R]eferences" }))

		vim.keymap.set("n", "K", vim.lsp.buf.hover, vim.tbl_extend("force", opts, { desc = "Hover documentation" }))

		vim.keymap.set(
			"n",
			"<leader>rn",
			vim.lsp.buf.rename,
			vim.tbl_extend("force", opts, { desc = "[R]e[n]ame symbol" })
		)

		vim.keymap.set(
			"n",
			"<leader>ca",
			vim.lsp.buf.code_action,
			vim.tbl_extend("force", opts, { desc = "[C]ode [A]ction" })
		)

		vim.keymap.set(
			"n",
			"<leader>dp",
			function()
				vim.diagnostic.jump({ count = -1 })
			end,
			vim.tbl_extend("force", opts, { desc = "Previous diagnostic" })
		)

		vim.keymap.set(
			"n",
			"<leader>dn",
			function()
				vim.diagnostic.jump({ count = 1 })
			end,
			vim.tbl_extend("force", opts, { desc = "Next diagnostic" })
		)
	end,
})

vim.cmd("set completeopt+=noselect")

require("oil").setup()
require("crates").setup()
require("smear_cursor").setup()
require("mini.pick").setup()
require("mini.extra").setup()
require("which-key").add({
	{ "<leader>s", group = "Search" },
	{ "<leader>c", group = "Code" },
	{ "<leader>d", group = "Diagnostic" },
	{ "<leader>h", group = "Hunk (Git)" },
	--	{">leader>
})
require("gitsigns").setup({
	on_attach = function(bufnr)
		local gitsigns = require("gitsigns")
		local function map(mode, l, r, opts)
			opts = opts or {}
			opts.buffer = bufnr
			vim.keymap.set(mode, l, r, opts)
		end
		map("n", "<leader>hs", gitsigns.preview_hunk, { desc = "[h]unk [s]how" })
		map("n", "<leader>hi", gitsigns.preview_hunk_inline, { desc = "[h]unk peview [i]nline" })
		map("n", "<leader>hn", function()
			gitsigns.nav_hunk("next")
		end, { desc = "[h]unk [n]ext" })
		map("n", "<leader>hp", function()
			gitsigns.nav_hunk("prev")
		end, { desc = "[h]unk [p]rev" })

		map("n", "<leader>hb", function()
			gitsigns.blame_line({ full = true })
		end, { desc = "[h]unk [b]lame" })
	end,
})
require("conform").setup({
	formatters_by_ft = {
		lua = { "stylua" },
		javascript = { "prettierd" },
		javascriptreact = { "prettierd" },
		typescript = { "prettierd" },
		typescriptreact = { "prettierd" },
		css = { "prettierd" },
		markdown = { "prettierd" },
		nix = { "alejandra" },
		xml = { "xmlformat" },
		html = { "prettierd" },
		json = { "prettierd" },
		jsonc = { "prettierd" },
		yaml = { "prettierd" },
		rust = { "rustfmt", lsp_format = "fallback" },
		sh = { "shfmt" },
		python = { "ruff" },
		typst = { "typstyle" },
	},
	-- Customize formatters
	formatters = {
		shfmt = {
			prepend_args = { "-i", "2" },
		},
		typstyle = {
			append_args = { "--wrap-text" },
		},
	},
})
require("lualine").setup()

local cmp = require("cmp")
local luasnip = require("luasnip")

cmp.setup({
	snippet = {
		expand = function(args)
			luasnip.lsp_expand(args.body)
		end,
	},
	window = {
		completion = cmp.config.window.bordered(),
		documentation = cmp.config.window.bordered(),
	},
	mapping = cmp.mapping.preset.insert({
		["<C-n>"] = cmp.mapping.select_next_item(),
		["<C-p>"] = cmp.mapping.select_prev_item(),
		["<C-b>"] = cmp.mapping.scroll_docs(-4),
		["<C-f>"] = cmp.mapping.scroll_docs(4),
		["<C-Space>"] = cmp.mapping.complete(),
		["<C-e>"] = cmp.mapping.abort(),
		["<CR>"] = cmp.mapping.confirm({ select = false }), -- Set to `true` to auto-select first item
	}),
	-- rust-analyzer ranks its suggestions by context (expected type, receiver);
	-- sort_text makes cmp respect that order.
	sorting = {
		comparators = {
			cmp.config.compare.exact,
			cmp.config.compare.score,
			cmp.config.compare.sort_text,
			cmp.config.compare.recently_used,
			cmp.config.compare.locality,
			cmp.config.compare.length,
			cmp.config.compare.order,
		},
	},
	sources = cmp.config.sources({
		{
			name = "nvim_lsp",
			-- hide snippet entries (scaffolds like `fn`, `impl`); function calls still expand
			entry_filter = function(entry)
				return entry:get_kind() ~= require("cmp.types").lsp.CompletionItemKind.Snippet
			end,
		},
		{ name = "path" },
	}),
})

vim.keymap.set("n", "<leader>f", function()
	require("conform").format({ async = true, lsp_fallback = true })
end, { desc = "Format the buffer" })
vim.keymap.set("n", "<leader>e", ":Oil<CR>", { desc = "Open File [E]xplorer" })

vim.keymap.set("n", "<leader>sf", ":Pick files<CR>", { desc = "[S]earch [f]iles" })
vim.keymap.set("n", "<leader>sg", ":Pick grep_live<CR>", { desc = "[S]earch [G]rep" })
vim.keymap.set("n", "<leader>sb", ":Pick buffers<CR>", { desc = "[S]earch [b]uffer" })
vim.keymap.set("n", "<leader>sh", ":Pick help<CR>", { desc = "[S]earch [h]elp" })
vim.keymap.set("n", "<leader>sd", function()
	require("mini.extra").pickers.diagnostic()
end, { desc = "[S]earch [d]iagnostics" })
vim.keymap.set("n", "<leader>ss", function()
	require("mini.extra").pickers.lsp({ scope = "document_symbol" })
end, { desc = "[S]earch document [s]ymbols" })
-- Workspace symbols. rust-analyzer understands query modifiers:
--   `#` only types, `*` include dependencies and std, e.g. `*#HashMap` or `*retain`
vim.keymap.set("n", "<leader>sS", function()
	local pickers = require("mini.extra").pickers
	local ok = pcall(pickers.lsp, { scope = "workspace_symbol_live" })
	if not ok then
		pickers.lsp({ scope = "workspace_symbol" })
	end
end, { desc = "[S]earch workspace [S]ymbols" })

-- Cargo.toml: dependency versions, features and docs from crates.nvim
vim.api.nvim_create_autocmd("BufRead", {
	pattern = "Cargo.toml",
	callback = function(ev)
		local crates = require("crates")
		local o = function(desc)
			return { buffer = ev.buf, desc = desc }
		end
		vim.keymap.set("n", "<leader>cv", crates.show_versions_popup, o("Crate [v]ersions"))
		vim.keymap.set("n", "<leader>cf", crates.show_features_popup, o("Crate [f]eatures"))
		vim.keymap.set("n", "<leader>cd", crates.show_dependencies_popup, o("Crate [d]ependencies"))
		vim.keymap.set("n", "<leader>cu", crates.upgrade_crate, o("Crate [u]pgrade"))
	end,
})

require("flash").setup({
	-- ENABLING WHOLE-DOCUMENT SEARCH (across windows)
	search = {
		multi_window = true, -- This allows searching across ALL windows, not just forward/backward in one.
		wrap = true, -- Wraps around the end/beginning of the document
	},
	-- (Optional) ENABLING JUMP LABELS FOR F/T MOTIONS
	-- This adds flash labels to standard f, F, t, T character motions.
	modes = { char = { jump_labels = true } },
})

require("typst-preview").setup({
	dependencies_bin = {
		tinymist = "/run/current-system/sw/bin/tinymist",
	},
})

local mc = require("multicursor-nvim")
mc.setup()

local set = vim.keymap.set

-- Add or skip cursor above/below the main cursor.
set({ "n", "x" }, "<up>", function()
	mc.lineAddCursor(-1)
end)
set({ "n", "x" }, "<down>", function()
	mc.lineAddCursor(1)
end)
-- Add and remove cursors with control + left click.
set("n", "<c-leftmouse>", mc.handleMouse)
set("n", "<c-leftdrag>", mc.handleMouseDrag)
set("n", "<c-leftrelease>", mc.handleMouseRelease)

-- Disable and enable cursors.
set({ "n", "x" }, "<c-q>", mc.toggleCursor)

-- Mappings defined in a keymap layer only apply when there are
-- multiple cursors. This lets you have overlapping mappings.
mc.addKeymapLayer(function(layerSet)
	-- Select a different cursor as the main one.
	layerSet({ "n", "x" }, "<left>", mc.prevCursor)
	layerSet({ "n", "x" }, "<right>", mc.nextCursor)

	-- Delete the main cursor.
	layerSet({ "n", "x" }, "<leader>x", mc.deleteCursor)

	-- Enable and clear cursors using escape.
	layerSet("n", "<esc>", function()
		if not mc.cursorsEnabled() then
			mc.enableCursors()
		else
			mc.clearCursors()
		end
	end)
end)

-- Customize how cursors look.
local hl = vim.api.nvim_set_hl
hl(0, "MultiCursorCursor", { reverse = true })
hl(0, "MultiCursorVisual", { link = "Visual" })
hl(0, "MultiCursorSign", { link = "SignColumn" })
hl(0, "MultiCursorMatchPreview", { link = "Search" })
hl(0, "MultiCursorDisabledCursor", { reverse = true })
hl(0, "MultiCursorDisabledVisual", { link = "Visual" })
hl(0, "MultiCursorDisabledSign", { link = "SignColumn" })

-- Set up keybindings for flash.nvim
vim.keymap.set({ "n", "x", "o" }, "s", function()
	require("flash").jump()
end, { desc = "Flash jump (search across windows)" })

vim.keymap.set({ "n", "x", "o" }, "S", function()
	require("flash").treesitter()
end, { desc = "Flash Treesitter" })

-- REMOTE ACTION (highly useful for operating on text elsewhere)
-- This lets you yank/delete/change text in a different part of the file and return.
vim.keymap.set("o", "r", function()
	require("flash").remote()
end, { desc = "Remote Flash (operate at a distance)" })

vim.cmd("colorscheme catppuccin")
