# wryan.nvim

A dark, muted Neovim colorscheme in Lua.

## Requirements

- Neovim 0.11 or newer (developed and tested on 0.13)
- `termguicolors` enabled (Neovim 0.10+ enables it when your terminal supports it)

## Installation

[lazy.nvim](https://github.com/folke/lazy.nvim):

```lua
{
  "0xhealer/wryan.nvim",
  lazy = false,
  priority = 1000,
  config = function()
    vim.cmd.colorscheme("wryan")
  end,
}
```

[vim-plug](https://github.com/junegunn/vim-plug):

```vim
Plug '0xhealer/wryan.nvim'
colorscheme wryan
```

## Configuration

Optional. Call `setup` before `:colorscheme`. These are the defaults:

```lua
require("wryan").setup({
  transparent = false,     -- no background, let the terminal show through
  terminal_colors = true,  -- colors for :terminal
  italic = { comments = true, keywords = false, functions = false, strings = false, variables = false }, -- or true/false for all
  on_highlights = function(hl, palette, name, roles) end, -- override any highlight group; `roles` is the same in every theme
})
```

## lualine

A matching [lualine.nvim](https://github.com/nvim-lualine/lualine.nvim) theme is included:

```lua
require("lualine").setup({ options = { theme = "wryan" } })
```

## Credits

- Wryan theme: the original color palette.

## License

[MIT](./LICENSE)
