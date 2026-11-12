local function get_cwd_name()
  return vim.fn.fnamemodify(vim.fn.getcwd(), ":t")
end

require("lualine").setup({
  options = {
    icons_enabled = vim.g.have_nerd_font or false,
    theme = "catppuccin-mocha",
    component_separators = { left = "", right = "" },
    section_separators = { left = "", right = "" },
    globalstatus = true,
  },
  sections = {
    lualine_a = { "mode" },
    lualine_b = {
      { get_cwd_name },
      "branch",
      {
        "diagnostics",
        sources = { "nvim_diagnostic" },
        sections = { "error", "warn" },
        symbols = {
          error = " ",
          warn = " ",
        },
        colored = true,
        update_in_insert = false,
        always_visible = false,
      },
      "diff",
    },
    lualine_c = {
      { "filename", path = 0, symbols = { modified = "●", readonly = "" } },
    },
    lualine_x = {
      "encoding",
      { "fileformat", symbols = { unix = "", dos = "", mac = "" } },
      "filetype",
    },
    lualine_y = { "progress" },
    lualine_z = { "location" },
  },
  inactive_sections = {
    lualine_c = { "filename" },
    lualine_x = { "location" },
  },
})
