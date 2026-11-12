-- Used when the project has no yamllint config of its own. Relaxes the rules
-- that clash with yaml-language-server's (Prettier) formatting.
local yamllint_default_config = [[
extends: default
rules:
  document-start: disable
  line-length: disable
  comments: { min-spaces-from-content: 1 }
  indentation: { spaces: consistent, indent-sequences: consistent }
  truthy: { check-keys: false }
]]

local yamllint_severities = {
  error = vim.diagnostic.severity.ERROR,
  warning = vim.diagnostic.severity.WARN,
}

-- Lints the buffer contents with yamllint and publishes the results as diagnostics.
local function yamllint(bufnr)
  if vim.fn.executable("yamllint") == 0 then
    return vim.notify("yamllint not found (brew install yamllint)", vim.log.levels.WARN)
  end

  -- yamllint looks up the project config from its working directory.
  local project_root = vim.fs.root(bufnr, { ".yamllint", ".yamllint.yaml", ".yamllint.yml" })
  local cmd = { "yamllint", "-f", "parsable" }
  if not project_root then
    vim.list_extend(cmd, { "-d", yamllint_default_config })
  end
  table.insert(cmd, "-")

  local lines = vim.api.nvim_buf_get_lines(bufnr, 0, -1, false)
  vim.system(cmd, { stdin = lines, cwd = project_root, text = true }, function(result)
    local diagnostics = {}
    for line in vim.gsplit(result.stdout or "", "\n", { trimempty = true }) do
      local lnum, col, severity, message, rule = line:match("^stdin:(%d+):(%d+): %[(%a+)%] (.-) %((.+)%)$")
      if lnum then
        table.insert(diagnostics, {
          lnum = tonumber(lnum) - 1,
          col = tonumber(col) - 1,
          severity = yamllint_severities[severity],
          message = message,
          code = rule,
          source = "yamllint",
        })
      end
    end

    vim.schedule(function()
      if vim.api.nvim_buf_is_valid(bufnr) then
        vim.diagnostic.set(vim.api.nvim_create_namespace("yamllint"), bufnr, diagnostics)
      end
    end)
  end)
end

vim.lsp.config("yaml-language-server", {
  cmd = { "yaml-language-server", "--stdio" },
  filetypes = { "yaml", "yaml.docker-compose", "yaml.gitlab", "yaml.helm-values" },
  root_markers = { ".git" },
  on_attach = function(_, bufnr)
    -- Overrides the generic `:Format` from lsp/init.lua (LspAttach runs before on_attach):
    -- format synchronously so yamllint sees the formatted buffer.
    vim.api.nvim_buf_create_user_command(bufnr, "Format", function()
      vim.lsp.buf.format({ bufnr = bufnr, async = false })
      yamllint(bufnr)
    end, { desc = "LSP: Format current buffer and lint with yamllint" })
  end,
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
