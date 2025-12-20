vim.lsp.config("groovy-language-server", {
  cmd = { "java", "-jar", "groovy-language-server-all.jar" },
  filetypes = { "groovy" },
  root_markers = { "Jenkinsfile", ".git" },
})

-- vim.lsp.enable("groovy-language-server")
