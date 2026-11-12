local kitehost = require("kitehost")
local mdkite = require("mdkite")
local wk = require("which-key")

kitehost.setup({
  default_port = 8000,
  live_reload = {
    enabled = true,
    inject_script = true,
    debounce = 120,
    css_inject = true,
  },
  directory_listing = {
    enabled = true,
    show_hidden = false,
  },
})

mdkite.setup({
  -- all optional; sane defaults shown
  instance_mode = "multi", -- "takeover" (one tab) or "multi" (tab per instance)
  port = 0, -- 0 = auto (8421 for takeover, OS-assigned for multi)
  open_browser = true,
  default_theme = "dark", -- "dark" or "light"; initial preview theme
  debounce_ms = 300,
})

wk.add({
  { "<leader>lA", "<cmd>KiteHost stop-all<cr>", desc = "Stop all" },
  { "<leader>lS", "<cmd>KiteHost stop<cr>", desc = "Stop one (pick port)" },
  { "<leader>li", "<cmd>KiteHost status<cr>", desc = "Show server status" },
  { "<leader>lo", "<cmd>KiteHost open<cr>", desc = "Open existing port in browser" },
  { "<leader>lr", "<cmd>KiteHost reload<cr>", desc = "Force reload (pick port)" },
  { "<leader>ls", "<cmd>KiteHost start<cr>", desc = "Start (pick path & port)" },
  { "<leader>lt", "<cmd>KiteHost toggle-live<cr>", desc = "Toggle live-reload (pick port)" },
  ---
  { "<leader>m", group = "Markdown" },
  { "<leader>mp", "<cmd>MdKite start<cr>", desc = "Start preview" },
  { "<leader>mr", "<cmd>MdKite refresh<cr>", desc = "Refresh preview" },
  { "<leader>ms", "<cmd>MdKite stop<cr>", desc = "Stop preview" },
  { "<leader>mt", "<cmd>MdKite toggle<cr>", desc = "Toggle preview" },
})
