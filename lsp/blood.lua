--- https://github.com/anomalyco/blood (built-in language server: `blood lsp`)
local blood_bin = vim.fn.exepath("blood")
if blood_bin == "" then
  local default_bin = vim.fn.expand("~/.blood/bin/blood")
  if vim.fn.executable(default_bin) == 1 then
    blood_bin = default_bin
  else
    blood_bin = "blood"
  end
end

---@type vim.lsp.Config
return {
  cmd = { blood_bin, "lsp" },
  filetypes = { "blood" },
  root_markers = { "workspace.blood", "package.blood", ".git" },
}
