<img src="https://raw.githubusercontent.com/viewspec/viewspec/main/docs/images/logo.png" alt="" width="72">

# ViewSpec for Neovim

Highlighting, completion, diagnostics, quick fixes, hover, and formatting for `.vl` and `.vsp` files.

Requires Neovim 0.11 or later, Node.js 22 or later, and a C compiler for the highlighting parsers.

## Install

### 1. The `viewspec` command

It contains the language server. The plugin does not install it, and without it only highlighting works.

```bash
npm install --global @viewspec/cli
```

### 2. The plugin

With [lazy.nvim](https://github.com/folke/lazy.nvim), which also builds the parsers:

```lua
{ 'viewspec/viewspec.nvim', lazy = false }
```

With [`vim.pack`](https://neovim.io/doc/user/pack.html), the plugin manager built into Neovim 0.12 and later, add this to `init.lua`. The autocommand builds the parsers after an install and after an update, so it has to come before `vim.pack.add`:

```lua
vim.api.nvim_create_autocmd('PackChanged', {
  callback = function(event)
    local data = event.data
    if data.spec.name == 'viewspec.nvim' and data.kind ~= 'delete' then
      local result = vim.system({ vim.v.progpath, '-l', data.path .. '/build.lua' }):wait()
      if result.code ~= 0 then
        vim.notify(result.stderr, vim.log.levels.ERROR)
      end
    end
  end,
})
vim.pack.add({ 'https://github.com/viewspec/viewspec.nvim' })
```

`:lua vim.pack.update()` shows what is new, and `:write` applies it. Restart Neovim after an update.

Without a plugin manager, clone the repository where Neovim looks for packages and build the parsers once:

```bash
git clone https://github.com/viewspec/viewspec.nvim ~/.local/share/nvim/site/pack/viewspec/start/viewspec.nvim
nvim -l ~/.local/share/nvim/site/pack/viewspec/start/viewspec.nvim/build.lua
```

Without the parsers everything works except highlighting, and Neovim says so once, with the command that builds them. After updating a clone, build the parsers again. If there are colors but no completion, run `:checkhealth vim.lsp`: it says when the `viewspec` command cannot be found.

## Completion

Completion plugins such as blink.cmp and nvim-cmp use the language server without further setup. To use the completion built into Neovim:

```lua
vim.opt.completeopt = { 'menuone', 'noselect', 'popup' }
vim.api.nvim_create_autocmd('LspAttach', {
  callback = function(event)
    local client = assert(vim.lsp.get_client_by_id(event.data.client_id))
    local provider = client.server_capabilities.completionProvider
    if client.name == 'viewspec' and provider then
      vim.list_extend(provider.triggerCharacters, vim.split('abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ-', ''))
    end
    vim.lsp.completion.enable(true, event.data.client_id, event.buf, { autotrigger = true })
  end,
})
```

Neovim opens the menu only after the characters a server names. The letters in this example make it open while you type a word as well.

In an empty file, completion offers whole documents: templates in `.vl`, and a draft from the layout with the same name in `.vsp`.

## Keys

These are the keys Neovim sets for every language server.

| Key | Action |
| --- | --- |
| `gra` | Fix the mistake on this line, or create the `.vsp` of a layout |
| `K` | Explain the word under the cursor |
| `CTRL-W d` | Show the mistake on this line |

`:lua vim.lsp.buf.format()` formats the file.

To use another server command, give its full path. Neovim runs it for every `.vl` and `.vsp` file, so choose a project you trust:

```lua
vim.lsp.config('viewspec', { cmd = { vim.fn.expand('~/my-project/node_modules/.bin/viewspec'), 'lsp' } })
```

## Development

`viewspec.nvim` is a copy that each release makes from [`editors/neovim`](https://github.com/viewspec/viewspec/tree/main/editors/neovim). Report problems and propose changes in [viewspec/viewspec](https://github.com/viewspec/viewspec).
