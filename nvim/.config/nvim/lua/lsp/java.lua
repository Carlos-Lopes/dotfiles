vim.lsp.config("jdtls", {
  -- Give each project its own jdtls workspace (index/cache), keyed by its root path.
  cmd = function(dispatchers, config)
    local root = config.root_dir or vim.fn.getcwd()
    local data_dir = vim.fn.stdpath("cache") .. "/jdtls/" .. vim.fn.sha256(root):sub(1, 16)

    return vim.lsp.rpc.start({ "jdtls", "-data", data_dir }, dispatchers, {
      cwd = config.cmd_cwd,
      env = config.cmd_env,
      detached = config.detached,
    })
  end,
  filetypes = { "java" },
  root_markers = {
    "settings.gradle",
    "settings.gradle.kts",
    "build.gradle",
    "build.gradle.kts",
    "pom.xml",
    "mvnw",
    "gradlew",
    ".git",
  },
  settings = {
    java = {},
  },
})

vim.lsp.enable("jdtls")
