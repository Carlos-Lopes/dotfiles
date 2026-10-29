vim.lsp.config("yaml-language-server", {
  cmd = { "yaml-language-server", "--stdio" },
  filetypes = { "yaml", "yaml.docker-compose", "yaml.gitlab", "yaml.helm-values" },
  root_markers = { ".git" },
  settings = {
    -- Opt out of Red Hat telemetry.
    redhat = { telemetry = { enabled = false } },
    yaml = {
      format = { enable = true },
      validate = true,
      hover = true,
      completion = true,
      -- Don't flag maps whose keys aren't sorted alphabetically.
      keyOrdering = false,
      -- Pull schemas automatically from SchemaStore based on file name
      -- (GitHub workflows, docker-compose, k8s, etc.).
      schemaStore = {
        enable = true,
        url = "https://www.schemastore.org/api/json/catalog.json",
      },
    },
  },
})

vim.lsp.enable("yaml-language-server")
