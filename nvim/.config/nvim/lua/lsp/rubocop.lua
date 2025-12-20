---@brief
---
--- https://github.com/rubocop/rubocop

---@type vim.lsp.Config
vim.lsp.config("rubocop-language-server", {
  cmd = {
    "bundle",
    "exec",
    "rubocop",
    "--lsp",
  },
  filetypes = { "ruby" },
  root_markers = { "Gemfile", ".git" },
})

vim.lsp.enable("rubocop-language-server")
