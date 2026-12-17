# neovim-colorscheme

Three dark Neovim colorschemes, written in Lua. Pick one and install it from its own repo.

| Theme | Repo | Style |
| --- | --- | --- |
| **aura** | [`0xhealer/aura.nvim`](https://github.com/0xhealer/aura.nvim) | Purple and mint on near-black, after [Aura](https://github.com/daltonmenezes/aura-theme) |
| **justblack** | [`0xhealer/justblack.nvim`](https://github.com/0xhealer/justblack.nvim) | High-contrast black, after [Just Black](https://marketplace.visualstudio.com/items?itemName=nur.just-black) |
| **wryan** | [`0xhealer/wryan.nvim`](https://github.com/0xhealer/wryan.nvim) | Muted blues and teals |

All three need **Neovim 0.11+** (tested on 0.13) and `termguicolors`.

## Install

lazy.nvim (replace `aura` with `justblack` or `wryan`):

```lua
{
  "0xhealer/aura.nvim",
  lazy = false,
  priority = 1000,
  config = function()
    vim.cmd.colorscheme("aura")
  end,
}
```

vim-plug:

```vim
Plug '0xhealer/aura.nvim'
colorscheme aura
```

## Configure

Optional. Call `setup` before `:colorscheme`. Every theme takes the same options (shown with defaults):

```lua
require("aura").setup({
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

Each theme ships a matching [lualine.nvim](https://github.com/nvim-lualine/lualine.nvim) theme:

```lua
require("lualine").setup({ options = { theme = "aura" } })
```

## Contributing

Source for all three themes lives here and is mirrored to the repos above. See [CONTRIBUTING.md](CONTRIBUTING.md) once the monorepo layout lands.

## License

[MIT](LICENSE)
