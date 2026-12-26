---@type vim.lsp.Config
return {
  cmd = { 'viewspec', 'lsp' },
  filetypes = { 'viewlayout', 'viewspec' },
  root_markers = { 'package.json', '.git' },
}
