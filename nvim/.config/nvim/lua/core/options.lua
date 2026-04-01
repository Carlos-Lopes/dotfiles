-- Use Nerd Font icons in plugins
-- Many plugins can display fancy icons if Nerd Fonts are available
vim.g.have_nerd_font = true

-- Leader Keys
-- <Space> is set as the global leader key
-- '\' is set as the local leader key (for buffer-specific mappings)
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- Disable unused language providers
-- Speeds up startup by preventing Vim from loading support for languages you don't use
vim.g.loaded_node_provider = 0
vim.g.loaded_perl_provider = 0
vim.g.loaded_python3_provider = 0
vim.g.loaded_ruby_provider = 0

-- Ignore these directories or files in netrw file explorer
-- Prevent clutter when browsing files
vim.g.netrw_list_hide = [[.bundle,.expo,.git,.idea,.vscode,node_modules,vendor]]

-- UI Settings
-- Show absolute and relative line numbers
vim.opt.number = true
vim.opt.relativenumber = true
-- Customize the status column (line numbers + signs)
vim.opt.statuscolumn = "%s %3{v:lnum} %2{v:relnum} "

-- Highlight the current line to improve cursor tracking
vim.opt.cursorline = true

-- Always show the sign column to prevent text shifting
vim.opt.signcolumn = "yes"

-- Show rulers at specific columns (helpful for line length guidelines)
vim.opt.colorcolumn = "120,240"

-- Show invisible characters like tabs, trailing spaces, and non-breaking spaces
vim.opt.list = true
vim.opt.listchars = {
  tab = "» ",
  trail = "·",
  nbsp = "␣",
}

-- Don’t show Vim’s mode in command line (statusline will show it instead)
vim.opt.showmode = false

-- Indentation & Tabs
vim.opt.autoindent = true       -- Copy indent from previous line
vim.opt.smartindent = true      -- Smart indentation for programming languages
vim.opt.breakindent = true      -- Indent wrapped lines to match original line

-- Convert tabs to spaces
vim.opt.expandtab = true
-- Set indentation width
vim.opt.shiftwidth = 2
vim.opt.softtabstop = 2
vim.opt.tabstop = 2

-- Searching
vim.opt.ignorecase = true       -- Case-insensitive search
vim.opt.smartcase = true        -- But becomes case-sensitive if uppercase letters are used

-- Editing Behavior
vim.opt.inccommand = "split"    -- Show live preview for substitution commands
vim.opt.scrolloff = 8           -- Keep 8 lines visible above/below cursor
vim.opt.splitbelow = true       -- Horizontal splits appear below current window
vim.opt.splitright = true       -- Vertical splits appear to the right
vim.opt.mouse = "a"             -- Enable mouse support in all modes

-- Faster response for mapped keys and CursorHold events
vim.opt.timeoutlen = 300
vim.opt.updatetime = 250

-- Persistent undo history
vim.opt.undofile = true

-- Performance & Misc
vim.opt.termguicolors = true    -- Enable 24-bit RGB color support
vim.opt.lazyredraw = true       -- Don’t redraw while executing macros for speed
vim.opt.clipboard = "unnamedplus" -- Use system clipboard for all yank/paste operations

-- Remove background color from Normal highlight group
-- Useful when using a transparent terminal background
vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
