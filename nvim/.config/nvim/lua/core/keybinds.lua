-- Clear Search Highlighting
-- Pressing <Esc> in normal mode will clear the search highlight after a search.
-- <leader><Esc> provides an alternative shortcut using your leader key for convenience.
vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Clear Search Highlight" })
vim.keymap.set("n", "<leader><Esc>", "<cmd>nohlsearch<CR>", { desc = "Clear Search Highlight" })

-- Increment and decrement numbers under the cursor
-- <leader>+ will increase the number under the cursor (same as Ctrl+a)
-- <leader>- will decrease the number under the cursor (same as Ctrl+x)
vim.keymap.set("n", "<leader>+", "<C-a>", { desc = "Increment Number" })
vim.keymap.set("n", "<leader>-", "<C-x>", { desc = "Decrement Number" })

-- Open the command-line window (Ex mode)
-- <leader>ex opens Vim's Ex command-line window, which allows you to see and execute recent commands.
-- Handy for editing complex commands or reviewing command history.
vim.keymap.set("n", "<leader>ex", vim.cmd.Ex, { desc = "Open Command Line Window" })

-- Multicursor: select all occurrences (like VSCode Ctrl+D / Ctrl+Shift+L)
-- Uses Neovim 0.13's native multicursor (:h multicursor). Replaces the default <C-d> half-page scroll.
-- Normal mode: places a cursor on every whole-word match of the word under the cursor and selects each one.
-- Visual mode: places a cursor on every literal match of the selected text and selects each one.
-- Then type c/d/y/I/A/etc. to act at every cursor; <C-l> clears the cursors (see below).
vim.keymap.set("n", "<C-d>", "zq*gv", { desc = "Select All Occurrences of Word" })
vim.keymap.set("x", "<C-d>", function()
  local lines = vim.fn.getregion(vim.fn.getpos("v"), vim.fn.getpos("."), { type = vim.fn.mode() })
  local pattern = vim.fn.escape(table.concat(lines, "\n"), [[\/]]):gsub("\n", [[\n]])
  vim.fn.setreg("/", [[\V]] .. pattern)
  vim.o.hlsearch = true
  return "<Esc>zqngv"
end, { expr = true, desc = "Select All Occurrences of Selection" })
-- <C-l> in visual mode (e.g. right after <C-d>): leave visual mode and clear the cursors in one press.
-- In normal mode the built-in <C-l> already clears cursors (:h mcursor-clear).
vim.keymap.set("x", "<C-l>", function()
  vim.api.nvim_buf_clear_namespace(0, vim.api.nvim_create_namespace("nvim.multicursor"), 0, -1)
  vim.cmd("normal! \27")
  vim.cmd.nohlsearch()
end, { desc = "Exit Visual Mode and Clear Multicursors" })
