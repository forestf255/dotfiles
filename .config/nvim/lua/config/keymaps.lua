-- jk to exit insert mode.
vim.keymap.set("i", "jk", "<Esc>")

-- ctrl + hjkl for navigating windows handled by vim-tmux-navigator
-- (~/.config/nvim/lua/plugins/tmux.lua) — falls through to tmux panes at edges.

-- Center screen after moving vertically.
vim.keymap.set("n", "<C-d>", "<C-d>zz")
vim.keymap.set("n", "<C-u>", "<C-u>zz")
vim.keymap.set("n", "n", "nzzzv")
vim.keymap.set("n", "N", "Nzzzv")

-- Clear highlight.
vim.keymap.set("n", "<leader><space>", ":nohlsearch<CR>", { desc = "Clear search highlight" })

-- Replace last search pattern in current file.
vim.keymap.set("n", "<leader>rf", function()
	local search = vim.fn.getreg("/")
	vim.api.nvim_feedkeys(":%s/" .. search .. "//g" .. string.rep("\b", 2), "n", false)
end, { desc = "Replace in file" })

-- Replace last search pattern in quickfix list.
vim.keymap.set("n", "<leader>rq", function()
	local search = vim.fn.getreg("/")
	search = search:gsub("\\<", ""):gsub("\\>", "")
	local replace = vim.fn.input("Enter replacement pattern: ")
	if replace ~= "" then
		vim.cmd("cfdo %s/" .. search .. "/" .. replace .. "/gc | update")
	end
	vim.cmd("cclose")
end, { desc = "Replace in quickfix list" })

-- Toggle relative line numbers.
vim.keymap.set("n", "<leader>n", function()
	vim.opt.relativenumber = not vim.opt.relativenumber:get()
end, { desc = "Toggle relative line numbers" })

-- Yank an @file reference (for pasting into Claude/Codex/etc).
_G.yank_file_ref = function()
	local s = vim.fn.line("'[")
	local e = vim.fn.line("']")
	if s > e then
		s, e = e, s
	end
	local rel = vim.fn.fnamemodify(vim.fn.expand("%"), ":.")
	if s == e then
		vim.fn.setreg("+", string.format("@%s (line %d)", rel, s))
	else
		vim.fn.setreg("+", string.format("@%s (lines %d-%d)", rel, s, e))
	end
end
vim.keymap.set("n", "YH", function()
	local rel = vim.fn.fnamemodify(vim.fn.expand("%"), ":.")
	vim.fn.setreg("+", "@" .. rel)
end, { desc = "Yank @file ref (whole file) to clipboard" })
vim.keymap.set("n", "Y", function()
	vim.o.operatorfunc = "v:lua.yank_file_ref"
	return "g@"
end, { expr = true, desc = "Yank @file ref over motion" })
vim.keymap.set("n", "YY", function()
	vim.o.operatorfunc = "v:lua.yank_file_ref"
	return "g@_"
end, { expr = true, desc = "Yank @file ref (current line)" })
vim.keymap.set("v", "Y", function()
	local s = vim.fn.line("v")
	local e = vim.fn.line(".")
	if s > e then
		s, e = e, s
	end
	local rel = vim.fn.fnamemodify(vim.fn.expand("%"), ":.")
	vim.fn.setreg("+", string.format("@%s (lines %d-%d)", rel, s, e))
	vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes("<Esc>", true, false, true), "n", false)
end, { desc = "Yank @file ref (selection) to clipboard" })

