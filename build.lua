local root = vim.fs.dirname(vim.fs.abspath(debug.getinfo(1, 'S').source:sub(2)))
local bundled = root .. '/grammars'
local grammars = vim.uv.fs_stat(bundled) and bundled or root .. '/../../grammars'
local compiler = vim.env.CC or 'cc'

vim.fn.mkdir(root .. '/parser', 'p')
for _, name in ipairs({ 'viewlayout', 'viewspec' }) do
  local source = ('%s/tree-sitter-%s/src'):format(grammars, name)
  local output = ('%s/parser/%s.so'):format(root, name)
  local temporary = ('%s.%d'):format(output, vim.uv.os_getpid())
  local result = vim
    .system({
      compiler,
      '-O2',
      '-shared',
      '-fPIC',
      '-I' .. source,
      source .. '/parser.c',
      source .. '/scanner.c',
      '-o',
      temporary,
    })
    :wait()
  if result.code ~= 0 then
    error(('Cannot build the %s parser: %s'):format(name, result.stderr))
  end
  assert(vim.uv.fs_rename(temporary, output))
end
