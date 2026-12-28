local root = vim.fs.dirname(vim.fs.dirname(vim.fs.dirname(vim.fs.abspath(debug.getinfo(1, 'S').source:sub(2)))))
local said = false

---Highlights the current buffer, or says once per session why it cannot and how to rebuild the parsers.
---@param language string
return function(language)
  local ok, problem = pcall(function()
    vim.treesitter.query.get(language, 'highlights')
    vim.treesitter.start(0, language)
  end)
  if ok or said then
    return
  end
  said = true
  local reason = tostring(problem):match('[^\n]*'):gsub('^.*%.lua:%d+: ', ''):gsub(':$', '')
  vim.notify(
    ('ViewSpec highlighting is off: %s\nRun this, then restart Neovim: nvim -l %s'):format(
      reason,
      vim.fn.shellescape(root .. '/build.lua')
    ),
    vim.log.levels.WARN
  )
end
