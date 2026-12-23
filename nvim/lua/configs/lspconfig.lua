local util = require "lspconfig.util"
require("nvchad.configs.lspconfig").defaults()

local servers = { "html", "cssls", "basedpyright", "gopls", "bashls" }

vim.lsp.config("basedpyright", {
  root_dir = function(bufnr, on_dir)
    local fname = vim.api.nvim_buf_get_name(bufnr)
    local root =
      util.root_pattern(".git", "pyproject.toml", "setup.py", "setup.cfg", "requirements.txt", ".venv", "Pipfile")(
        fname
      )
    on_dir(root or vim.fn.fnamemodify(fname, ":h"))
  end,

  settings = {
    basedpyright = {
      analysis = {
        autoSearchPaths = true,
        useLibraryCodeForTypes = true,
        diagnosticMode = "openFilesOnly",
        extraPaths = { vim.fn.getcwd() },
        inlayHints = {
          variableTypes = true,
          functionReturnTypes = true,
          callArgumentNames = true,
          genericTypes = true,
        },
      },
    },
    python = {
      venvPath = ".",
      venv = ".venv",
    },
  },
})

vim.lsp.enable(servers)

vim.lsp.config.bashls = {
  cmd = { "bash-language-server", "start" },
}

-- read :h vim.lsp.config for changing options of lsp servers
