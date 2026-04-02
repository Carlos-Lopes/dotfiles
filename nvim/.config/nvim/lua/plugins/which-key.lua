local wk = require("which-key")

wk.setup({
  plugins = {
    marks = true,
    registers = true,
  },
  win = {
    border = "rounded",
  },
  layout = {
    spacing = 4,
  },
})

wk.add({
  {
    "<leader>?",
    function()
      require("which-key").show({ global = false })
    end,
    desc = "Buffer Local Keymaps (which-key)",
  },
})
