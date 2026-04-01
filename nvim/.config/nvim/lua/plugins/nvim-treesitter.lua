-- [[ Configure Treesitter ]] See `:help nvim-treesitter`
local treesitter = require("nvim-treesitter")

treesitter.install({
  "bash",
  "c",
  "cmake",
  "cpp",
  "dart",
  "diff",
  "gitignore",
  "go",
  "html",
  "javascript",
  "jq",
  "jsdoc",
  "json",
  "kotlin",
  "lua",
  "luadoc",
  "luap",
  "make",
  "markdown",
  "markdown_inline",
  "query",
  "regex",
  "ruby",
  "rust",
  "scheme",
  "sql",
  "swift",
  "toml",
  "tsx",
  "typescript",
  "vim",
  "vimdoc",
  "xml",
  "yaml",
})

require("treesitter-context").setup({
  enable = true,
  multiwindow = false,
  max_lines = 0,
  min_window_height = 0,
  line_numbers = true,
  multiline_threshold = 20,
  trim_scope = "outer",
  mode = "cursor",
  separator = nil,
  zindex = 20,
  on_attach = nil,
})

-- use bash parser for zsh files
vim.treesitter.language.register("bash", "zsh")
