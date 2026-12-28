vim.bo.expandtab = true
vim.bo.shiftwidth = 2
vim.bo.softtabstop = 2
vim.bo.smartindent = true
vim.bo.cinwords = 'View,Stack,Grid,Layer,Scroll,Form,Card,List,Section,Tabs,Tab,Table,Row,Overlay,Select,Radio'
vim.b.undo_ftplugin = 'setlocal expandtab< shiftwidth< softtabstop< smartindent< cinwords< | call v:lua.vim.treesitter.stop()'

require('viewspec.highlight')('viewlayout')
