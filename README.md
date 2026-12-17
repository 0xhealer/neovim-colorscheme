# neovim-colorscheme

Three dark Neovim colorschemes in one plugin, written in Lua.

| Theme | Style |
| --- | --- |
| `aura` | Purple and mint on near-black |
| `justblack` | High-contrast black |
| `wryan` | Muted blues and teals |

Requires **Neovim 0.11+** (tested on 0.13) and `termguicolors`.

## Install

lazy.nvim:

```lua
{
  "0xhealer/neovim-colorscheme",
  lazy = false,
  priority = 1000,
  config = function()
    vim.cmd.colorscheme("aura") -- or "justblack", "wryan"
  end,
}
```

Built-in `vim.pack` (requires Neovim 0.12+):

```lua
vim.pack.add({ "https://github.com/0xhealer/neovim-colorscheme" })
vim.cmd.colorscheme("aura") -- or "justblack", "wryan"
```

## Configure

Optional. Call `setup` for the theme you use, before `:colorscheme`. Every theme takes the same options (defaults shown):

```lua
require("aura").setup({ -- or "justblack", "wryan"
  transparent = false,     -- leave the background unset so the terminal shows through
  terminal_colors = true,  -- set terminal_color_0..15 for :terminal
  italic = { comments = true, keywords = false, functions = false, strings = false, variables = false }, -- or true/false for all
  on_highlights = function(hl, palette, name, roles)
    -- edit `hl` in place. `roles` has the same names in every theme:
    -- hl.Comment = { fg = roles.comment, italic = false }
  end,
})
```

## lualine

```lua
require("lualine").setup({ options = { theme = "aura" } }) -- or "justblack", "wryan"
```

## Credits

The palettes and designs belong to their original authors. These are ports to Neovim.

- **aura**: [Aura Theme](https://github.com/daltonmenezes/aura-theme) by [Dalton Menezes](https://github.com/daltonmenezes).
- **justblack**: [Just Black](https://marketplace.visualstudio.com/items?itemName=nur.just-black) by Nur.
- **wryan**: the Wryan theme by [baskerville](https://github.com/baskerville).

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md).

## License

[MIT](LICENSE)
