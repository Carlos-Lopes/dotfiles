---@brief
---
--- https://shopify.github.io/ruby-lsp/
---
--- This gem is an implementation of the language server protocol specification for
--- Ruby, used to improve editor features.
---
--- Install the gem. There's no need to require it, since the server is used as a
--- standalone executable.
---
--- ```sh
--- gem install ruby-lsp
--- ```

---@type vim.lsp.Config
vim.lsp.config("ruby-language-server", {
  cmd = { "bundle", "exec", "ruby-lsp" },
  filetypes = { "ruby", "eruby", "Fastfile" },
  root_markers = { "Gemfile", ".git" },
  init_options = {
    formatter = "standard",
    linters = { "standard" },
    addonSettings = {
      ["Ruby LSP Rails"] = {
        enablePendingMigrationsPrompt = false,
      },
    },
  },
  reuse_client = function(client, config)
    config.cmd_cwd = config.root_dir
    return client.config.cmd_cwd == config.cmd_cwd
  end,
})

vim.filetype.add({
  filename = {
    ["Fastfile"] = "ruby",
    ["Podfile"] = "ruby",
  },
})

vim.lsp.enable("ruby-language-server")
