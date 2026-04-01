require("bigfile").setup({
  filesize = 2,
  pattern = { "*.log" },
  -- features to disable
  features = {
    "indent_blankline",
    "illuminate",
    "lsp",
    "treesitter",
    "syntax",
    "matchparen",
    "vimopts",
    "filetype",
  },
})
