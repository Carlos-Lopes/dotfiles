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

-- Show diagnostic messages in a floating window
-- <leader>de opens a floating window showing the error/warning at the current cursor position.
-- Useful when working with LSP (Language Server Protocol) to quickly see detailed diagnostics.
vim.keymap.set("n", "<leader>de", vim.diagnostic.open_float, { desc = "Show Diagnostic Error" })

-- Open the command-line window (Ex mode)
-- <leader>ex opens Vim's Ex command-line window, which allows you to see and execute recent commands.
-- Handy for editing complex commands or reviewing command history.
vim.keymap.set("n", "<leader>ex", vim.cmd.Ex, { desc = "Open Command Line Window" })
