-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
local function map(mode, lhs, rhs, opts)
	local keys = require("lazy.core.handler").handlers.keys
	---@cast keys LazyKeysHandler
	-- do not create the keymap if a lazy keys handler exists
	if not keys.active[keys.parse({ lhs, mode = mode }).id] then
		opts = opts or {}
		opts.silent = opts.silent ~= false
		vim.keymap.set(mode, lhs, rhs, opts)
	end
end

-- Save, undo
map("n", "<C-s>", ":w!<cr>", { desc = "Save" })
map("i", "<C-s>", "<ESC>:w!<cr>l", { desc = "Save file" })
map("n", "<C-z>", ":u<cr>", { desc = "Undo" })

map("n", "0", "^", { desc = "First non-blank" })
map("n", "$", "g_", { desc = "Last non-blank" })
map("v", "0", "^", { desc = "First non-blank" })
map("v", "$", "g_", { desc = "Last non-blank" })

-- Copy paste
map("n", "<leader><leader>y", '"+y', { desc = "Copy to system clipboard" })
map("n", "<leader><leader>Y", '"+Y', { desc = "Copy to system clipboard" })
map("n", "<leader><leader>p", [["+p]], { desc = "Paste from system clipboard" })
map("n", "<leader><leader>P", [["+P]], { desc = "Paste from system clipboard" })
map("x", "<leader><leader>r", [["_dP]], { desc = "Replace" })
map("v", "<leader><leader>y", '"+y', { desc = "Copy to system clipboard" })
map("v", "<leader><leader>Y", '"+Y', { desc = "Copy to system clipboard" })
map("v", "<leader><leader>p", [["+p]], { desc = "Paste from system clipboard" })
map("v", "<leader><leader>P", [["+P]], { desc = "Paste from system clipboard" })

-- Move lines
map("n", "<M-k>", ":m .-2<CR>==", { desc = "Move line up" })
map("n", "<M-j>", ":m .+1<CR>==", { desc = "Move line down" })
map("i", "<M-j>", "<ESC>:m .+1<CR>==gi", { desc = "Move line down" })
map("i", "<M-k>", "<ESC>:m .-2<CR>==gi", { desc = "Move line up" })
map("v", "<M-j>", ":m '>+1<CR>gv=gv", { desc = "Move line down" })
map("v", "<M-k>", ":m '<-2<CR>gv=gv", { desc = "Move line up" })
