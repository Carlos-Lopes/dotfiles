require("todo-comments").setup({})

vim.keymap.set("n", "<C-t>", ":TodoTelescope<CR>", { desc = "Open Todo Window" })
