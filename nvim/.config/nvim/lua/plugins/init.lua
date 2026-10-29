local hooks = function(ev)
  -- Use available |event-data|
  local name, kind = ev.data.spec.name, ev.data.kind

  -- Only run on install or update events
  if kind ~= "install" and kind ~= "update" then
    return
  end

  -- Run build script after plugin's code has changed
  if name == "LuaSnip" then
    vim.system({ "make", "install_jsregexp" }, { cwd = ev.data.path }):wait()
  end

  if name == "telescope-fzf-native" then
    vim.system({ "make" }, { cwd = ev.data.path }):wait()
  end
end

-- If hooks need to run on install, run this before `vim.pack.add()`
-- To act on install from lockfile, run before very first `vim.pack.add()`
vim.api.nvim_create_autocmd("PackChanged", { callback = hooks })

vim.pack.add({
  -- Alpha Start Screen
  { src = "https://github.com/goolord/alpha-nvim", name = "alpha" },

  -- Markdown Preview
  { src = "https://github.com/selimacerbas/kitehost.nvim", name = "kitehost" },
  { src = "https://github.com/selimacerbas/mdkite.nvim", name = "mdkite" },

  { src = "https://github.com/catppuccin/nvim", name = "catppuccin" },

  { src = "https://github.com/numToStr/Comment.nvim", name = "Comment" },

  { src = "https://github.com/tpope/vim-fugitive", name = "fugitive" },

  { src = "https://github.com/lewis6991/gitsigns.nvim", name = "gitsigns" },

  { src = "https://github.com/nvim-tree/nvim-web-devicons", name = "nvim-web-devicons" },
  { src = "https://github.com/nvim-lualine/lualine.nvim", name = "lualine" },

  {
    src = "https://github.com/L3MON4D3/LuaSnip",
    name = "LuaSnip",
    version = "v2.4.1",
  },
  { src = "https://github.com/saadparwaiz1/cmp_luasnip", name = "cmp_luasnip" },
  { src = "https://github.com/hrsh7th/cmp-buffer", name = "cmp-buffer" },
  { src = "https://github.com/hrsh7th/cmp-path", name = "cmp-path" },
  { src = "https://github.com/hrsh7th/cmp-nvim-lsp", name = "cmp-nvim-lsp" },
  { src = "https://github.com/hrsh7th/nvim-cmp", name = "nvim-cmp" },

  { src = "https://github.com/nvim-lua/plenary.nvim", name = "plenary" },

  -- Fuzzy Finder Algorithm which requires local dependencies to be built.
  -- Only load if `make` is available. Make sure you have the system
  -- requirements installed.
  { src = "https://github.com/nvim-telescope/telescope-fzf-native.nvim", name = "telescope-fzf-native" },
  { src = "https://github.com/nvim-telescope/telescope-ui-select.nvim", name = "telescope-ui-select" },
  {
    src = "https://github.com/nvim-telescope/telescope.nvim",
    name = "telescope",
    version = "v0.2.2",
  },

  { src = "https://github.com/folke/todo-comments.nvim", name = "todo-comments" },

  { src = "https://github.com/nvim-treesitter/nvim-treesitter-context", name = "treesitter-context" },
  { src = "https://github.com/windwp/nvim-ts-autotag", name = "nvim-ts-autotag" },
  { src = "https://github.com/nvim-treesitter/nvim-treesitter-textobjects", name = "treesitter-textobjects" },
  { src = "https://github.com/nvim-treesitter/nvim-treesitter", name = "nvim-treesitter" },

  { src = "https://github.com/marilari88/twoslash-queries.nvim", name = "twoslash-queries" },

  { src = "https://github.com/vim-test/vim-test", name = "vim-test" },

  { src = "https://github.com/folke/which-key.nvim", name = "which-key" },
})

require("plugins.alpha")
require("plugins.markdown-preview")
require("plugins.catppuccin")
require("plugins.comment")
require("plugins.gitsigns")
require("plugins.lualine")
require("plugins.nvim-cmp")
require("plugins.nvim-treesitter")
require("plugins.nvim-ts-autotag")
require("plugins.telescope")
require("plugins.todo-comments")
require("plugins.twoslash-queries")
require("plugins.vim-test")
require("plugins.which-key")
