require("catppuccin").setup({
  flavour = "mocha",
  dim_inactive = {
    enabled = true,
    shade = "dark",
    percentage = 0.15,
  },
  default_integrations = false,
  auto_integrations = true,
})

vim.cmd.colorscheme("catppuccin-mocha")
