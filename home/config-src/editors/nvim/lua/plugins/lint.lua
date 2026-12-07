-- Prompt editors use temporary Markdown files that should open without lint diagnostics.
local function is_temp(path)
  local tmp = vim.uv.os_tmpdir() or "/tmp"
  for _, dir in ipairs({ tmp, vim.fn.resolve(tmp), "/tmp/", "/private/tmp/", "/var/folders/", "/private/var/folders/" }) do
    if vim.startswith(path, dir) then
      return true
    end
  end
  return false
end

return {
  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    opts = { ensure_installed = { "markdownlint-cli2" } },
  },
  {
    "nvimtools/none-ls.nvim",
    opts = function(_, opts)
      opts.sources = opts.sources or {}
      table.insert(opts.sources, require("null-ls").builtins.diagnostics.markdownlint_cli2.with({
        runtime_condition = function(params)
          return not is_temp(params.bufname)
        end,
      }))
    end,
  },
}
