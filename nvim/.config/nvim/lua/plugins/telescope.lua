local builtin = require("telescope.builtin")
local telescope = require("telescope")

telescope.setup({
  defaults = {
    dynamic_preview_title = true,
    file_ignore_patterns = {
      ".git",
      "node_modules",
      "vendor",
    },
    path_display = {
      "smart",
    },
  },
  extensions = {
    ["ui-select"] = require("telescope.themes").get_dropdown(),
  },
})

-- Enable telescope fzf native, if installed
telescope.load_extension("fzf")
telescope.load_extension("ui-select")

local function current_buffer_fuzzy_find()
  builtin.current_buffer_fuzzy_find(require("telescope.themes").get_dropdown({
    winblend = 10,
    previewer = false,
  }))
end

-- See `:help telescope.builtin`
vim.keymap.set("n", "<leader>/", current_buffer_fuzzy_find, { desc = "[/] Fuzzily search in current buffer" })
vim.keymap.set("n", "<leader><leader>", builtin.buffers, { desc = "[ ] Find existing buffers" })
vim.keymap.set("n", "<leader><space>", builtin.buffers, { desc = "[ ] Find existing buffers" })
vim.keymap.set("n", "<leader>sd", builtin.diagnostics, { desc = "[S]earch [D]iagnostics" })
vim.keymap.set("n", "<leader>sf", builtin.find_files, { desc = "[S]earch [F]iles" })
vim.keymap.set("n", "<leader>sg", builtin.live_grep, { desc = "[S]earch by [G]rep" })
vim.keymap.set("n", "<leader>sw", builtin.grep_string, { desc = "[S]earch Current [W]ord" })
