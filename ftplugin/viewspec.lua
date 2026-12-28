vim.bo.expandtab = true
vim.bo.shiftwidth = 2
vim.bo.softtabstop = 2
vim.bo.smartindent = true
vim.bo.cinwords = 'form,field,validation,action,success,state,shared,when,input,output,exception'
vim.b.undo_ftplugin = 'setlocal expandtab< shiftwidth< softtabstop< smartindent< cinwords< | call v:lua.vim.treesitter.stop()'

require('viewspec.highlight')('viewspec')
